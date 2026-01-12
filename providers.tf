terraform {
  required_providers {
    gitea = {
      source  = "go-gitea/gitea"
      version = "0.6.0"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "gitea" {
  base_url = "http://localhost:3000"
  token    = var.gitea_token
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}
