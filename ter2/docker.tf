resource "docker_image" "mysql" {
  name         = "mysql:8.0"
  keep_locally = false

  depends_on = [null_resource.wait_for_docker]
}

resource "docker_container" "mysql" {
  depends_on = [docker_image.mysql]

  image = docker_image.mysql.image_id
  name  = "my-mysql-container"

  ports {
    internal = 3306
    external = 3306
  }

  env = [
    "MYSQL_ROOT_PASSWORD=${module.root_pass.password}",
    "MYSQL_DATABASE=wordpress",
    "MYSQL_USER=wordpress",
    "MYSQL_PASSWORD=${module.user_pass.password}",
    "MYSQL_ROOT_HOST=%"
  ]
}

# Установка docker в ВМ
resource "null_resource" "install_docker" {
  depends_on = [yandex_compute_instance.vm]

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("~/.ssh/terraform_key")
    host        = yandex_compute_instance.vm.network_interface.0.nat_ip_address
    timeout     = "5m"
  }

  provisioner "file" {
    source      = "${path.module}/install_docker.sh"
    destination = "/tmp/install_docker.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/install_docker.sh",
      "sudo /tmp/install_docker.sh"
    ]
  }
}

# Скрипт проверки готовности установки docker
resource "null_resource" "wait_for_docker" {
  depends_on = [null_resource.install_docker]

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("~/.ssh/terraform_key")
    host        = yandex_compute_instance.vm.network_interface.0.nat_ip_address
  }

  provisioner "remote-exec" {
    inline = [
      "while ! sudo systemctl is-active docker 2> /dev/null; do echo 'Waiting for Docker install...'; sleep 5; done",
      "echo 'Docker is ready!'"
    ]
  }
}
