output "vm_details" {
  value = {
    for name, instance in local.instances : name => {
      instance_name = instance.name
      external_ip   = instance.network_interface.0.nat_ip_address
      fqdn          = instance.fqdn
    }
  }
}
