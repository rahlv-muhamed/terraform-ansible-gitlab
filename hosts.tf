resource "local_file" "ansible_hosts" {
  filename = "${path.module}/hosts"
  content  = <<EOF
[terraform_vms]
${module.vm.ipv4}
EOF
}