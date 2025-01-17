terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_snmp_server" "snmp_server" {
  delete_mode      = var.delete_mode
  system_shutdown  = var.system_shutdown
  chassis_id       = var.chassis_id
  contact          = var.contact
  contexts         = var.contexts
  location         = var.location
  packetsize       = var.packetsize
  queue_length     = var.queue_length
  snmp_communities = var.snmp_communities
  views            = var.views

  trap_source_hundred_gig_e             = var.trap_source_hundred_gig_e
  trap_source_forty_gigabit_ethernet    = var.trap_source_forty_gigabit_ethernet
  trap_source_ten_gigabit_ethernet      = var.trap_source_ten_gigabit_ethernet
  trap_source_gigabit_ethernet          = var.trap_source_gigabit_ethernet
  trap_source_port_channel              = var.trap_source_port_channel
  trap_source_port_channel_subinterface = var.trap_source_port_channel_subinterface
  trap_source_vlan                      = var.trap_source_vlan
  trap_source_loopback                  = var.trap_source_loopback


  source_interface_informs_hundred_gig_e             = var.source_interface_informs_hundred_gig_e
  source_interface_informs_forty_gigabit_ethernet    = var.source_interface_informs_forty_gigabit_ethernet
  source_interface_informs_ten_gigabit_ethernet      = var.source_interface_informs_ten_gigabit_ethernet
  source_interface_informs_gigabit_ethernet          = var.source_interface_informs_gigabit_ethernet
  source_interface_informs_port_channel              = var.source_interface_informs_port_channel
  source_interface_informs_port_channel_subinterface = var.source_interface_informs_port_channel_subinterface
  source_interface_informs_vlan                      = var.source_interface_informs_vlan
  source_interface_informs_loopback                  = var.source_interface_informs_loopback

  source_interface_traps_hundred_gig_e             = var.source_interface_traps_hundred_gig_e
  source_interface_traps_forty_gigabit_ethernet    = var.source_interface_traps_forty_gigabit_ethernet
  source_interface_traps_ten_gigabit_ethernet      = var.source_interface_traps_ten_gigabit_ethernet
  source_interface_traps_gigabit_ethernet          = var.source_interface_traps_gigabit_ethernet
  source_interface_traps_port_channel              = var.source_interface_traps_port_channel
  source_interface_traps_port_channel_subinterface = var.source_interface_traps_port_channel_subinterface
  source_interface_traps_vlan                      = var.source_interface_traps_vlan
  source_interface_traps_loopback                  = var.source_interface_traps_loopback

  ifindex_persist                              = var.ifindex_persist # not supported in 17.9, but works in 17.12
  enable_informs                               = var.enable_informs
  enable_logging_getop                         = var.enable_logging_getop
  enable_logging_setop                         = var.enable_logging_setop
  enable_traps                                 = var.enable_traps
  enable_traps_auth_framework_sec_violation    = var.enable_traps_auth_framework_sec_violation
  enable_traps_bfd                             = var.enable_traps_bfd
  enable_traps_bgp_cbgp2                       = var.enable_traps_bgp_cbgp2
  enable_traps_bridge_newroot                  = var.enable_traps_bridge_newroot
  enable_traps_bridge_topologychange           = var.enable_traps_bridge_topologychange
  enable_traps_bulkstat_collection             = var.enable_traps_bulkstat_collection
  enable_traps_bulkstat_transfer               = var.enable_traps_bulkstat_transfer
  enable_traps_call_home_message_send_fail     = var.enable_traps_call_home_message_send_fail
  enable_traps_call_home_server_fail           = var.enable_traps_call_home_server_fail
  enable_traps_cef_inconsistency               = var.enable_traps_cef_inconsistency
  enable_traps_cef_peer_fib_state_change       = var.enable_traps_cef_peer_fib_state_change
  enable_traps_cef_peer_state_change           = var.enable_traps_cef_peer_state_change
  enable_traps_cef_resource_failure            = var.enable_traps_cef_resource_failure
  enable_traps_config                          = var.enable_traps_config
  enable_traps_config_copy                     = var.enable_traps_config_copy
  enable_traps_config_ctid                     = var.enable_traps_config_ctid
  enable_traps_cpu_threshold                   = var.enable_traps_cpu_threshold
  enable_traps_dhcp                            = var.enable_traps_dhcp
  enable_traps_eigrp                           = var.enable_traps_eigrp
  enable_traps_energywise                      = var.enable_traps_energywise
  enable_traps_entity                          = var.enable_traps_entity
  enable_traps_entity_diag_boot_up_fail        = var.enable_traps_entity_diag_boot_up_fail
  enable_traps_entity_diag_hm_test_recover     = var.enable_traps_entity_diag_hm_test_recover
  enable_traps_entity_diag_hm_thresh_reached   = var.enable_traps_entity_diag_hm_thresh_reached
  enable_traps_entity_diag_scheduled_test_fail = var.enable_traps_entity_diag_scheduled_test_fail
  enable_traps_entity_perf_throughput_notif    = var.enable_traps_entity_perf_throughput_notif
  enable_traps_envmon                          = var.enable_traps_envmon
  enable_traps_errdisable                      = var.enable_traps_errdisable
  enable_traps_event_manager                   = var.enable_traps_event_manager
  enable_traps_fast_reroute_protected          = var.enable_traps_fast_reroute_protected
  enable_traps_flash_insertion                 = var.enable_traps_flash_insertion
  enable_traps_flash_lowspace                  = var.enable_traps_flash_lowspace
  enable_traps_flash_removal                   = var.enable_traps_flash_removal
  enable_traps_flowmon                         = var.enable_traps_flowmon
  enable_traps_fru_ctrl                        = var.enable_traps_fru_ctrl
  enable_traps_hsrp                            = var.enable_traps_hsrp
  enable_traps_ike_policy_add                  = var.enable_traps_ike_policy_add
  enable_traps_ike_policy_delete               = var.enable_traps_ike_policy_delete
  enable_traps_ike_tunnel_start                = var.enable_traps_ike_tunnel_start
  enable_traps_ike_tunnel_stop                 = var.enable_traps_ike_tunnel_stop
  enable_traps_ipmulticast                     = var.enable_traps_ipmulticast
  enable_traps_ipsec_cryptomap_add             = var.enable_traps_ipsec_cryptomap_add
  enable_traps_ipsec_cryptomap_attach          = var.enable_traps_ipsec_cryptomap_attach
  enable_traps_ipsec_cryptomap_delete          = var.enable_traps_ipsec_cryptomap_delete
  enable_traps_ipsec_cryptomap_detach          = var.enable_traps_ipsec_cryptomap_detach
  enable_traps_ipsec_too_many_sas              = var.enable_traps_ipsec_too_many_sas
  enable_traps_ipsec_tunnel_start              = var.enable_traps_ipsec_tunnel_start
  enable_traps_ipsec_tunnel_stop               = var.enable_traps_ipsec_tunnel_stop
  enable_traps_ipsla                           = var.enable_traps_ipsla
  enable_traps_isis                            = var.enable_traps_isis
  enable_traps_license                         = var.enable_traps_license # not supported in 17.12
  enable_traps_local_auth                      = var.enable_traps_local_auth
  enable_traps_mac_notification_change         = var.enable_traps_mac_notification_change
  enable_traps_mac_notification_move           = var.enable_traps_mac_notification_move
  enable_traps_mac_notification_threshold      = var.enable_traps_mac_notification_threshold
  enable_traps_memory_bufferpeak               = var.enable_traps_memory_bufferpeak
  enable_traps_mpls_ldp                        = var.enable_traps_mpls_ldp
  enable_traps_mpls_rfc_ldp                    = var.enable_traps_mpls_rfc_ldp
  enable_traps_mpls_traffic_eng                = var.enable_traps_mpls_traffic_eng
  enable_traps_mpls_vpn                        = var.enable_traps_mpls_vpn
  enable_traps_msdp                            = var.enable_traps_msdp
  enable_traps_nhrp_nhc                        = var.enable_traps_nhrp_nhc
  enable_traps_nhrp_nhp                        = var.enable_traps_nhrp_nhp
  enable_traps_nhrp_nhs                        = var.enable_traps_nhrp_nhs
  enable_traps_nhrp_quota_exceeded             = var.enable_traps_nhrp_quota_exceeded
  enable_traps_ospf_config_errors              = var.enable_traps_ospf_config_errors
  enable_traps_ospf_config_lsa                 = var.enable_traps_ospf_config_lsa
  enable_traps_ospf_config_retransmit          = var.enable_traps_ospf_config_retransmit
  enable_traps_ospf_config_state_change        = var.enable_traps_ospf_config_state_change
  enable_traps_ospf_errors_enable              = var.enable_traps_ospf_errors_enable
  enable_traps_ospf_lsa_enable                 = var.enable_traps_ospf_lsa_enable
  enable_traps_ospf_nssa_trans_change          = var.enable_traps_ospf_nssa_trans_change
  enable_traps_ospf_retransmit_enable          = var.enable_traps_ospf_retransmit_enable
  enable_traps_ospf_shamlink_interface         = var.enable_traps_ospf_shamlink_interface
  enable_traps_ospf_shamlink_neighbor          = var.enable_traps_ospf_shamlink_neighbor
  enable_traps_ospfv3_config_errors            = var.enable_traps_ospfv3_config_errors
  enable_traps_ospfv3_config_state_change      = var.enable_traps_ospfv3_config_state_change
  enable_traps_pim_invalid_pim_message         = var.enable_traps_pim_invalid_pim_message
  enable_traps_pim_neighbor_change             = var.enable_traps_pim_neighbor_change
  enable_traps_pim_rp_mapping_change           = var.enable_traps_pim_rp_mapping_change
  enable_traps_port_security                   = var.enable_traps_port_security
  enable_traps_power_ethernet_group            = var.enable_traps_power_ethernet_group
  enable_traps_power_ethernet_police           = var.enable_traps_power_ethernet_police
  enable_traps_pw_vc                           = var.enable_traps_pw_vc
  enable_traps_rep                             = var.enable_traps_rep
  enable_traps_rf                              = var.enable_traps_rf
  enable_traps_smart_license                   = var.enable_traps_smart_license
  enable_traps_snmp_authentication             = var.enable_traps_snmp_authentication
  enable_traps_snmp_coldstart                  = var.enable_traps_snmp_coldstart
  enable_traps_snmp_linkdown                   = var.enable_traps_snmp_linkdown
  enable_traps_snmp_linkup                     = var.enable_traps_snmp_linkup
  enable_traps_snmp_warmstart                  = var.enable_traps_snmp_warmstart
  enable_traps_stackwise                       = var.enable_traps_stackwise
  enable_traps_stpx_inconsistency              = var.enable_traps_stpx_inconsistency
  enable_traps_stpx_loop_inconsistency         = var.enable_traps_stpx_loop_inconsistency
  enable_traps_stpx_root_inconsistency         = var.enable_traps_stpx_root_inconsistency
  enable_traps_syslog                          = var.enable_traps_syslog
  enable_traps_transceiver_all                 = var.enable_traps_transceiver_all
  enable_traps_tty                             = var.enable_traps_tty
  enable_traps_udld_link_fail_rpt              = var.enable_traps_udld_link_fail_rpt
  enable_traps_udld_status_change              = var.enable_traps_udld_status_change
  enable_traps_vlan_membership                 = var.enable_traps_vlan_membership
  enable_traps_vlancreate                      = var.enable_traps_vlancreate
  enable_traps_vlandelete                      = var.enable_traps_vlandelete
  enable_traps_vrfmib_vnet_trunk_down          = var.enable_traps_vrfmib_vnet_trunk_down
  enable_traps_vrfmib_vnet_trunk_up            = var.enable_traps_vrfmib_vnet_trunk_up
  enable_traps_vrfmib_vrf_down                 = var.enable_traps_vrfmib_vrf_down
  enable_traps_vrfmib_vrf_up                   = var.enable_traps_vrfmib_vrf_up
  enable_traps_vtp                             = var.enable_traps_vtp
  hosts                                        = var.hosts
}
