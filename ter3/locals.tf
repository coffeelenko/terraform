locals {
  instances = {
    web = yandex_compute_instance.platform
    db  = yandex_compute_instance.netology-develop-platform-db
  }

  vm_web_name = "${var.vm_web_compute_instance_name}-${var.vm_web_platform_id}-${var.vm_web_family}"
  vm_db_name  = "${var.vm_db_compute_instance_name}-${var.vm_db_platform_id}-${var.vm_db_family}"
}
