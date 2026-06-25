terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}
 

resource "docker_network" "web_net" {
  name = "web_net"
}
 

resource "docker_image" "nginx" {
  name = "nginx:latest"
}
 

resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id
  networks_advanced {
    name = docker_network.web_net.name
  }
  ports {
    internal = 80
    external = 8080
  }
}
