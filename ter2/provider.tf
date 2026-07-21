provider "yandex" {
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  service_account_key_file = file("~/.authorized_key.json")
  zone                     = "ru-central1-a"
}

provider "docker" {
  host = "ssh://ubuntu@${yandex_compute_instance.vm.network_interface.0.nat_ip_address}:22"

  ssh_opts = [
    "-o", "StrictHostKeyChecking=no",
    "-i", "~/.ssh/terraform_key"
  ]
}
