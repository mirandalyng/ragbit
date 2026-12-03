variable "resource-group-name" {
  default = "rg-ragbit"
  type    = string
}

variable "location" {
  type    = string
  default = "austriaeast"
}

variable "project_name" {
  default = "ragbit"
}

variable "acr_name" {
  default = "acrdemo"
}

variable "image_tag" {
  default = "latest"
}
