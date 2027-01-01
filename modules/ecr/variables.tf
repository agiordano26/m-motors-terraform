# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# Number of container images kept in the repository
variable "image_retention_count" {
  description = "Number of container images kept in the repository"
  type        = number
  # Cost control: old container images are automatically deleted
  default = 10
}