#!/usr/bin/env python3
"""Check actual child-resource arguments from a synthetic two-router mock plan.

Run from any directory with: python3 scripts/test_versa_lab1.py
Requires an initialized build/versa-lab1. Never runs a live plan or apply.
"""
import json
from pathlib import Path
import shutil
import subprocess
import unittest


class MultiDevicePlanTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        root = Path(__file__).resolve().parents[1] / 'build/versa-lab1'
        terraform = shutil.which('terraform')
        if not terraform:
            raise RuntimeError('Terraform must be installed and on PATH.')
        result = subprocess.run(
            [terraform, 'test', '-filter=tests/multiple_devices.tftest.hcl', '-json', '-verbose'],
            cwd=root, capture_output=True, text=True, timeout=120, check=False,
        )
        # Verbose plans contain the configured test resources, including secrets.
        # Keep the payload in memory and report only specific nonsensitive fields.
        events = [json.loads(line) for line in result.stdout.splitlines() if line.strip()]
        if result.returncode:
            raise RuntimeError('Terraform mock test failed; run terraform test in build/versa-lab1 for diagnostics.')
        plans = [event['test_plan'] for event in events if event.get('type') == 'test_plan']
        if len(plans) != 2:
            raise RuntimeError('Expected default-save and opt-out mock plans.')
        cls.save_triggers = [
            {r['address'] for r in plan['resource_changes']
             if r['type'] == 'terraform_data' and r['change'].get('after') is not None}
            for plan in plans
        ]
        cls.resources = {
            resource['address']: resource['change']['after']
            for resource in plans[0]['resource_changes']
            if resource.get('mode') == 'managed' and resource['type'].startswith('iosxe_') and resource['change'].get('after') is not None
        }
        cls.types = {resource['address']: resource['type'] for resource in plans[0]['resource_changes']}

    def test_required_resource_instances(self):
        expected = set()
        for device in ('d1', 'd2'):
            for module, resource in (
                ('cdp', 'iosxe_cdp.cdp'), ('service', 'iosxe_service.service'),
                ('system', 'iosxe_system.system'), ('user', 'iosxe_username.username["wder"]'),
                ('vrf', 'iosxe_vrf.vrf["1"]'),
            ):
                expected.add(f'module.stack.module.{module}["{device}"].{resource}')
            expected.update(
                f'module.stack.module.eth["{device}"].iosxe_interface_ethernet.eth["GigabitEthernet{port}"]'
                for port in (1, 2, 3)
            )
        self.assertTrue(expected.issubset(self.resources), "Required router resources are missing.")

    def test_every_resource_targets_its_own_device(self):
        for address, attributes in self.resources.items():
            with self.subTest(resource=address):
                device = address.split('["', 1)[1].split('"', 1)[0]
                self.assertEqual(attributes['device'], device)

    def test_hostnames(self):
        for number in (1, 2):
            address = f'module.stack.module.system["d{number}"].iosxe_system.system'
            self.assertEqual(self.resources[address]['hostname'], f'test-router-{number}')

    def test_interface_configuration(self):
        for router in (1, 2):
            for port in (1, 2, 3):
                address = f'module.stack.module.eth["d{router}"].iosxe_interface_ethernet.eth["GigabitEthernet{port}"]'
                with self.subTest(resource=address):
                    actual = self.resources[address]
                    self.assertEqual(actual['type'], 'GigabitEthernet')
                    self.assertEqual(actual['name'], str(port))
                    self.assertIs(actual['shutdown'], False)
                    self.assertEqual(actual['ipv4_address'], f'10.{router}.{port}.1')
                    mask = '255.255.255.128' if (router, port) == (2, 1) else '255.255.255.0'
                    self.assertEqual(actual['ipv4_address_mask'], mask)
                    self.assertEqual(actual['vrf_forwarding'], 'TEST-ULAY')
                    description = f'Test interface {port}' if router == 1 else f'Router 2 link {"ABC"[port - 1]}'
                    self.assertEqual(actual['description'], description)

    def test_interface_inventory_differs_per_router(self):
        for device, ports in (('d1', (1, 2, 3)), ('d2', (1, 2, 3, 5))):
            prefix = f'module.stack.module.eth["{device}"].iosxe_interface_ethernet.eth['
            actual = {address for address in self.resources if address.startswith(prefix)}
            expected = {f'{prefix}"GigabitEthernet{port}"]' for port in ports}
            self.assertEqual(actual, expected)
        extra = self.resources[
            'module.stack.module.eth["d2"].iosxe_interface_ethernet.eth["GigabitEthernet5"]'
        ]
        self.assertEqual(extra['device'], 'd2')
        self.assertEqual(extra['type'], 'GigabitEthernet')
        self.assertEqual(extra['name'], '5')
        self.assertEqual(extra['ipv4_address'], '10.2.5.1')
        self.assertEqual(extra['ipv4_address_mask'], '255.255.255.0')
        self.assertEqual(extra['description'], 'Router 2 extra link')
        self.assertEqual(extra['vrf_forwarding'], 'PROD')
        self.assertIs(extra['shutdown'], False)

    def test_vrf_configuration(self):
        for device in ('d1', 'd2'):
            actual = self.resources[f'module.stack.module.vrf["{device}"].iosxe_vrf.vrf["1"]']
            self.assertEqual(actual['name'], 'TEST-ULAY')
            self.assertEqual(actual['rd'], '1:1')
            self.assertIs(actual['address_family_ipv4'], True)
            self.assertIs(actual['address_family_ipv6'], True)

    def test_username_configuration(self):
        for device in ('d1', 'd2'):
            actual = self.resources[f'module.stack.module.user["{device}"].iosxe_username.username["wder"]']
            self.assertEqual(actual['name'], 'wder')
            self.assertEqual(actual['privilege'], 15)
            self.assertEqual(actual['secret_encryption'], '9')

    def test_optional_static_routes(self):
        routes = {a: v for a, v in self.resources.items()
                  if self.types[a] in ('iosxe_static_route', 'iosxe_static_routes_vrf')}
        prefix = 'module.stack.module.static_routes["d2"].iosxe_static_route.static'
        vrf_address = 'module.stack.module.static_routes_vrf["d2"].iosxe_static_routes_vrf.static["underlay"]'
        self.assertEqual(set(routes), {f'{prefix}["default"]', f'{prefix}["remote"]', vrf_address})
        default = routes[f'{prefix}["default"]']
        self.assertEqual((default['prefix'], default['mask']), ('0.0.0.0', '0.0.0.0'))
        self.assertEqual(default['next_hops'][0]['next_hop'], '192.0.2.254')
        self.assertEqual(default['next_hops'][0]['distance'], 5)
        remote = routes[f'{prefix}["remote"]']
        self.assertEqual(remote['prefix'], '198.51.100.0')
        self.assertEqual({h['next_hop'] for h in remote['next_hops']}, {'192.0.2.253'})
        self.assertEqual(remote['next_hops'][0]['distance'], 20)
        vrf = routes[vrf_address]
        self.assertEqual(vrf['vrf'], 'TEST-ULAY')
        self.assertEqual({r['prefix'] for r in vrf['routes']}, {'203.0.113.0', '0.0.0.0'})

    def test_automatic_save_and_opt_out(self):
        self.assertEqual(self.save_triggers[0], {
            'terraform_data.save_config["d1"]', 'terraform_data.save_config["d2"]',
        })
        self.assertEqual(self.save_triggers[1], set())

    def test_no_legacy_save_resource(self):
        self.assertNotIn('iosxe_save_config', self.types.values())
        self.assertNotIn('iosxe_commit', self.types.values())


if __name__ == '__main__':
    unittest.main(verbosity=2)
