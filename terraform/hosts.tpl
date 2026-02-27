[all]
${join("\n", [
  for name, vm in vms : "${vm.vm_hostname} ansible_host=${lookup(libvirt_domain, name).network_interface[0].addresses[0]}"
])}

[etcd:children]
kube_control_plane

${join("\n", flatten([
  for name, vm in vms : [
    for r in vm.role : "[${r}]\n${vm.vm_hostname}"
  ]
]))}
