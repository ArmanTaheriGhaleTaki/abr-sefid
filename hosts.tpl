[all]
${join("\n", [
  for name, vm in vms : "${vm.vm_hostname} ansible_host=${lookup(libvirt_domain, name).network_interface[0].addresses[0]}"
])}

${join("\n", flatten([
  for name, vm in vms : [
    for r in vm.role : "[${r}]\n${vm.vm_hostname}"
  ]
]))}
