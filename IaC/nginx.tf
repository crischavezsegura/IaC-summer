resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "webserver" {
  image = docker_image.nginx.image_id
  name  = "nginxiac"

  networks_advanced {
    name = docker_network.web_net.name
  }

  ports {
    internal = 80
    external = 8080
  }

  #Monta la configuracion dentro del contenedor
  mounts {
    target = "/etc/nginx/conf.d/default.conf"
    source = "${path.module}/nginx.conf"
    type   = "bind"
  }
  depends_on = [docker_container.app1]
}

