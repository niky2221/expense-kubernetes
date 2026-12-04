variable "project" {
    default = "expense"
  
}

variable "environment" {
    default = "dev"
  
}

variable "common_tags" {
    default = {
        project_name = "expense"
        environment = "dev"
        description = "created for instances"
    }
  
}

variable "eks_version" {
    default = "1.36"
}

variable "enable_blue" {
    default = true
}

variable "blue_version" {
    default = "1.36"
}

# variable "enable_green" {
#     default = false
# }

# variable "green_version" {
#     default = "1.35"
# }