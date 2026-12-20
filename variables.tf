variable "github_owner" {
  type        = string
  description = "GitHub account that owns the lab repository."
}

variable "collaborator_login" {
  type        = string
  description = "GitHub login of the reviewer."
}

variable "webhook_url" {
  type        = string
  sensitive   = true
  description = "HTTPS endpoint used by the lab webhook."
}
