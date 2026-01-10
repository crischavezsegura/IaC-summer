output "app_id" {
  value       = docker_container.app1.id
  description = "El nombre del contenedor que acabo de crear"
}

output "nginx_container_name" {
  value       = docker_container.webserver.name
  description = "El nombre del contenedor NGINX"
}

output "urls" {
  value = {
    app_direct  = "http://localhost:8081"
    nginx_proxy = "http://localhost:8080"
  }
}