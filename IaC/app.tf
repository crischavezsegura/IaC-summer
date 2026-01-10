resource "docker_image" "app" {
  name = "app1iac"
}

resource "docker_container" "app1" {
  image = docker_image.app.image_id
  name  = "app1"
  ports {
    internal = 80
    external = 8081
  }
}

//output "app_id" {
//  value = docker_container.app1.id
//}