variable "gitea_token" {
  description = "The access token for Gitea"
  type        = string
  sensitive   = true
}

variable "gitea_user" {
  description = "Gitea username"
  type        = string
}

