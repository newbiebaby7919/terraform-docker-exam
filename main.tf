resource "docker_image" "nginx_img" {
  name         = "nginx:1.29.4"
  keep_locally = false
}

resource "docker_container" "exam_web_server" {
  image = docker_image.nginx_img.image_id
  name  = "exam-web-server"

  ports {
    internal = 80
    external = 8080
  }
}

resource "gitea_repository" "docker_exam" {
  username    = var.gitea_user
  name        = "terraform-docker-exam"
  description = "Managed by Terraform"
  private     = false
  auto_init   = true
}
