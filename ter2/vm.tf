#создаем облачную сеть
resource "yandex_vpc_network" "develop" {
  name = "develop"
}

#создаем подсеть
resource "yandex_vpc_subnet" "develop" {
  name           = "develop-ru-central1-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}

# Образ ОС
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

# Экземпляр ВМ
resource "yandex_compute_instance" "vm" {
  name        = "vm-hw"
  hostname    = "vm-hw"
  platform_id = "standard-v1"
  zone        = "ru-central1-a"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = 10
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  allow_stopping_for_update = true

  metadata = {
    //user-data = file("${path.module}/install_docker.sh")
    ssh-keys = "ubuntu:${file("~/.ssh/terraform_key.pub")}"
  }

  # Для создания прерываемой ВМ
  scheduling_policy {
    preemptible = true
  }
}
