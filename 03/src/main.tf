resource "yandex_vpc_network" "develop" {
  name = "default"
}

resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc_name
  zone           = "ru-central1-d"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr
}

resource "yandex_vpc_subnet" "develop_e" {
  name           = "develop-e"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["10.0.2.0/24"]
}
