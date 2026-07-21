terraform {
  required_providers {

    yandex = {
      source = "yandex-cloud/yandex"
    }

    docker = {
      source = "kreuzwerker/docker"
    }

  }
  required_version = "~>1.12.0"
}
