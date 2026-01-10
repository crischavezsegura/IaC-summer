terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}

provider "docker" {
}

resource "docker_network" "web_net" {
  name = "web_net"
}
# terraform init: Cuando realizan cambios a nivel de providers
# terraform plan: Verifica los cambios que van a realizar
# terraform apply: Despliega la infraestructura / provisiona
# terraform destroy