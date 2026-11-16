#!/usr/bin/env python3
"""Validate feature modules offline using an initialized root's provider cache."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', default='build/versa-lab1', help='Initialized Terraform root')
    args = parser.parse_args()
    repo = Path(__file__).resolve().parents[1]
    initialized = (repo / args.root).resolve()
    for name in ('.terraform', '.terraform.lock.hcl'):
        if not (initialized / name).exists():
            parser.error(f'{initialized / name} missing; run terraform init in that root first')
    # Run version selection from the initialized root (supports tfenv).
    terraform = shutil.which('terraform')
    if not terraform:
        parser.error('terraform is not on PATH')
    failed = 0
    modules = sorted({p.parent for p in (repo / 'modules/features').rglob('*.tf')})
    with tempfile.TemporaryDirectory(prefix='iosxe-features-') as temp:
        for index, module in enumerate(modules):
            target = Path(temp) / str(index)
            target.mkdir()
            for source in module.glob('*.tf'):
                shutil.copy2(source, target / source.name)
            for name in ('.terraform', '.terraform.lock.hcl'):
                (target / name).symlink_to(initialized / name)
            process = subprocess.run(
                [terraform, f'-chdir={target}', 'validate', '-json'],
                cwd=initialized, capture_output=True, text=True, check=False,
            )
            try:
                report = json.loads(process.stdout)
            except json.JSONDecodeError:
                print(f'FAIL {module.relative_to(repo)}: {process.stderr}')
                failed += 1
                continue
            if not report.get('valid', False):
                failed += 1
                print(f'FAIL {module.relative_to(repo)}')
                for diagnostic in report.get('diagnostics', []):
                    print(f"  {diagnostic['severity']}: {diagnostic['summary']}: {diagnostic['detail']}")
    print(f'{len(modules)} modules checked; {failed} failed. No router connections or state changes.')
    return bool(failed)


if __name__ == '__main__':
    raise SystemExit(main())
