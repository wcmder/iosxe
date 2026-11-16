
variable "delete_mode" {
  type    = string
  default = "all"
}

variable "system_shutdown" {
  type    = bool
  default = false
}

variable "chassis_id" {
  type    = string
  default = null
}

variable "contact" {
  type    = string
  default = null
}

variable "contexts" {
  type = list(object({
    name = string
  }))
}

variable "location" {
  type    = string
  default = null
}

variable "snmp_communities" {
  type = list(object({
    name             = string
    access_list_name = optional(string)
    ipv6             = optional(string)
    permission       = optional(string)
    view             = optional(string)
  }))
  default = null
}

variable "views" {
  type = list(object({
    name    = string
    mib     = string
    inc_exl = optional(string)
  }))
  default = null
}

variable "hosts" {
  type = list(object({
    ip_address        = string
    community_or_user = optional(string)
    encryption        = optional(string)
    version           = optional(string)
  }))
  default = null
}

variable "packetsize" {
  type    = number
  default = null
}

variable "queue_length" {
  type    = number
  default = null
}

variable "trap_source_hundred_gig_e" {
  type    = string
  default = null
}

variable "trap_source_forty_gigabit_ethernet" {
  type    = string
  default = null
}

variable "trap_source_ten_gigabit_ethernet" {
  type    = string
  default = null
}

variable "trap_source_gigabit_ethernet" {
  type    = string
  default = null
}

variable "trap_source_port_channel" {
  type    = number
  default = null
}

variable "trap_source_port_channel_subinterface" {
  type    = string
  default = null
}

variable "trap_source_vlan" {
  type    = number
  default = null
}

variable "trap_source_loopback" {
  type    = number
  default = null
}

variable "source_interface_informs_hundred_gig_e" {
  type    = string
  default = null
}

variable "source_interface_informs_forty_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_informs_ten_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_informs_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_informs_port_channel" {
  type    = number
  default = null
}

variable "source_interface_informs_port_channel_subinterface" {
  type    = string
  default = null
}

variable "source_interface_informs_vlan" {
  type    = number
  default = null
}

variable "source_interface_informs_loopback" {
  type    = number
  default = null
}

variable "source_interface_traps_hundred_gig_e" {
  type    = string
  default = null
}

variable "source_interface_traps_forty_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_traps_ten_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_traps_gigabit_ethernet" {
  type    = string
  default = null
}

variable "source_interface_traps_port_channel" {
  type    = number
  default = null
}

variable "source_interface_traps_port_channel_subinterface" {
  type    = string
  default = null
}

variable "source_interface_traps_vlan" {
  type    = number
  default = null
}

variable "source_interface_traps_loopback" {
  type    = number
  default = null
}

variable "ifindex_persist" {
  type    = bool
  default = true
}

variable "enable_informs" {
  type    = bool
  default = null
}

variable "enable_logging_getop" {
  type    = bool
  default = true
}

variable "enable_logging_setop" {
  type    = bool
  default = true
}

variable "enable_traps" {
  type    = bool
  default = true
}

variable "enable_traps_auth_framework_sec_violation" {
  type    = bool
  default = null
}

variable "enable_traps_bfd" {
  type    = bool
  default = true
}

variable "enable_traps_bgp_cbgp2" {
  type    = bool
  default = true
}

variable "enable_traps_bridge_newroot" {
  type    = bool
  default = null
}

variable "enable_traps_bridge_topologychange" {
  type    = bool
  default = null
}

variable "enable_traps_bulkstat_collection" {
  type    = bool
  default = null
}

variable "enable_traps_bulkstat_transfer" {
  type    = bool
  default = null
}

variable "enable_traps_call_home_message_send_fail" {
  type    = bool
  default = true
}

variable "enable_traps_call_home_server_fail" {
  type    = bool
  default = true
}

variable "enable_traps_cef_inconsistency" {
  type    = bool
  default = true
}

variable "enable_traps_cef_peer_fib_state_change" {
  type    = bool
  default = true
}

variable "enable_traps_cef_peer_state_change" {
  type    = bool
  default = true
}

variable "enable_traps_cef_resource_failure" {
  type    = bool
  default = true
}

variable "enable_traps_config" {
  type    = bool
  default = true
}

variable "enable_traps_config_copy" {
  type    = bool
  default = true
}

variable "enable_traps_config_ctid" {
  type    = bool
  default = true
}

variable "enable_traps_cpu_threshold" {
  type    = bool
  default = true
}

variable "enable_traps_dhcp" {
  type    = bool
  default = null
}

variable "enable_traps_eigrp" {
  type    = bool
  default = true
}

variable "enable_traps_energywise" {
  type    = bool
  default = null
}

variable "enable_traps_entity" {
  type    = bool
  default = null
}

variable "enable_traps_entity_diag_boot_up_fail" {
  type    = bool
  default = null
}

variable "enable_traps_entity_diag_hm_test_recover" {
  type    = bool
  default = null
}

variable "enable_traps_entity_diag_hm_thresh_reached" {
  type    = bool
  default = null
}

variable "enable_traps_entity_diag_scheduled_test_fail" {
  type    = bool
  default = null
}

variable "enable_traps_entity_perf_throughput_notif" {
  type    = bool
  default = null
}

variable "enable_traps_envmon" {
  type    = bool
  default = null
}

variable "enable_traps_errdisable" {
  type    = bool
  default = null
}

variable "enable_traps_event_manager" {
  type    = bool
  default = null
}

variable "enable_traps_fast_reroute_protected" {
  type    = bool
  default = null
}

variable "enable_traps_flash_insertion" {
  type    = bool
  default = null
}

variable "enable_traps_flash_lowspace" {
  type    = bool
  default = null
}

variable "enable_traps_flash_removal" {
  type    = bool
  default = null
}

variable "enable_traps_flowmon" {
  type    = bool
  default = null
}

variable "enable_traps_fru_ctrl" {
  type    = bool
  default = null
}

variable "enable_traps_hsrp" {
  type    = bool
  default = null
}

variable "enable_traps_ike_policy_add" {
  type    = bool
  default = null
}

variable "enable_traps_ike_policy_delete" {
  type    = bool
  default = null
}

variable "enable_traps_ike_tunnel_start" {
  type    = bool
  default = null
}

variable "enable_traps_ike_tunnel_stop" {
  type    = bool
  default = null
}

variable "enable_traps_ipmulticast" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_cryptomap_add" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_cryptomap_attach" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_cryptomap_delete" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_cryptomap_detach" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_too_many_sas" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_tunnel_start" {
  type    = bool
  default = null
}

variable "enable_traps_ipsec_tunnel_stop" {
  type    = bool
  default = null
}

variable "enable_traps_ipsla" {
  type    = bool
  default = null
}

variable "enable_traps_isis" {
  type    = bool
  default = null
}

variable "enable_traps_license" {
  type    = bool
  default = null
}

variable "enable_traps_local_auth" {
  type    = bool
  default = null
}

variable "enable_traps_mac_notification_change" {
  type    = bool
  default = null
}

variable "enable_traps_mac_notification_move" {
  type    = bool
  default = null
}

variable "enable_traps_mac_notification_threshold" {
  type    = bool
  default = null
}

variable "enable_traps_memory_bufferpeak" {
  type    = bool
  default = true
}

variable "enable_traps_mpls_ldp" {
  type    = bool
  default = null
}

variable "enable_traps_mpls_rfc_ldp" {
  type    = bool
  default = null
}

variable "enable_traps_mpls_traffic_eng" {
  type    = bool
  default = null
}

variable "enable_traps_mpls_vpn" {
  type    = bool
  default = null
}

variable "enable_traps_msdp" {
  type    = bool
  default = null
}

variable "enable_traps_nhrp_nhc" {
  type    = bool
  default = null
}

variable "enable_traps_nhrp_nhp" {
  type    = bool
  default = null
}

variable "enable_traps_nhrp_nhs" {
  type    = bool
  default = null
}

variable "enable_traps_nhrp_quota_exceeded" {
  type    = bool
  default = null
}

variable "enable_traps_ospf_config_errors" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_config_lsa" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_config_retransmit" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_config_state_change" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_errors_enable" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_lsa_enable" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_nssa_trans_change" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_retransmit_enable" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_shamlink_interface" {
  type    = bool
  default = true
}

variable "enable_traps_ospf_shamlink_neighbor" {
  type    = bool
  default = true
}

variable "enable_traps_ospfv3_config_errors" {
  type    = bool
  default = true
}

variable "enable_traps_ospfv3_config_state_change" {
  type    = bool
  default = true
}

variable "enable_traps_pim_invalid_pim_message" {
  type    = bool
  default = null
}

variable "enable_traps_pim_neighbor_change" {
  type    = bool
  default = null
}

variable "enable_traps_pim_rp_mapping_change" {
  type    = bool
  default = null
}

variable "enable_traps_port_security" {
  type    = bool
  default = null
}

variable "enable_traps_power_ethernet_group" {
  type    = bool
  default = null
}

variable "enable_traps_power_ethernet_police" {
  type    = bool
  default = null
}

variable "enable_traps_pw_vc" {
  type    = bool
  default = null
}

variable "enable_traps_rep" {
  type    = bool
  default = null
}

variable "enable_traps_rf" {
  type    = bool
  default = null
}

variable "enable_traps_smart_license" {
  type    = bool
  default = true
}

variable "enable_traps_snmp_authentication" {
  type    = bool
  default = true
}

variable "enable_traps_snmp_coldstart" {
  type    = bool
  default = true
}

variable "enable_traps_snmp_linkdown" {
  type    = bool
  default = true
}

variable "enable_traps_snmp_linkup" {
  type    = bool
  default = true
}

variable "enable_traps_snmp_warmstart" {
  type    = bool
  default = true
}

variable "enable_traps_stackwise" {
  type    = bool
  default = null
}

variable "enable_traps_stpx_inconsistency" {
  type    = bool
  default = null
}

variable "enable_traps_stpx_loop_inconsistency" {
  type    = bool
  default = null
}

variable "enable_traps_stpx_root_inconsistency" {
  type    = bool
  default = null
}

variable "enable_traps_syslog" {
  type    = bool
  default = true
}

variable "enable_traps_transceiver_all" {
  type    = bool
  default = true
}

variable "enable_traps_tty" {
  type    = bool
  default = true
}

variable "enable_traps_udld_link_fail_rpt" {
  type    = bool
  default = null
}

variable "enable_traps_udld_status_change" {
  type    = bool
  default = null
}

variable "enable_traps_vlan_membership" {
  type    = bool
  default = null
}

variable "enable_traps_vlancreate" {
  type    = bool
  default = null
}

variable "enable_traps_vlandelete" {
  type    = bool
  default = null
}

variable "enable_traps_vrfmib_vnet_trunk_down" {
  type    = bool
  default = null
}

variable "enable_traps_vrfmib_vnet_trunk_up" {
  type    = bool
  default = null
}

variable "enable_traps_vrfmib_vrf_down" {
  type    = bool
  default = null
}

variable "enable_traps_vrfmib_vrf_up" {
  type    = bool
  default = null
}

variable "enable_traps_vtp" {
  type    = bool
  default = null
}

variable "groups" {
  type = list(object({
    name = string
    v3_security = list(object({
      security_level      = string
      access_acl_name     = optional(string)
      access_ipv6_acl     = optional(string)
      access_standard_acl = optional(number)
      context_node        = optional(string)
      match_node          = optional(string)
      notify_node         = optional(string)
      read_node           = optional(string)
      write_node          = optional(string)
    }))
  }))
  default = null
}


variable "users" {
  type = list(object({
    username                    = string
    grpname                     = string
    v3_auth_algorithm           = optional(string)
    v3_auth_password            = string
    v3_auth_priv_aes_algorithm  = optional(string)
    v3_auth_priv_aes_password   = optional(string)
    v3_auth_access_acl_name     = optional(string)
    v3_auth_access_ipv6_acl     = optional(string)
    v3_auth_access_standard_acl = optional(number)
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
