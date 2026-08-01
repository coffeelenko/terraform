resource "yandex_compute_disk" "storage_disk" {
  count = 3
  name  = "disk-${count.index + 1}"
  type  = "network-hdd"
  zone  = var.default_zone
  size  = 1
  labels = {
    environment = "storage"
  }
}

resource "yandex_compute_instance" "storage" {
  name = "storage"

  platform_id = "standard-v3"
  zone        = var.default_zone

  resources {
    cores         = var.vms_resources.cores
    memory        = var.vms_resources.memory
    core_fraction = var.vms_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage_disk[*].id
    content {
      disk_id = secondary_disk.value
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file("~/.ssh/terraform_key.pub")}"
  }

  scheduling_policy {
    preemptible = true
  }
}
