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
        description = "mysql database"
    }
  
}

variable "zone_id" {
    default = "Z067431527O8IY770OVFW"
}

variable "domain_name" {
    default = "expense94.online"
}

variable "db_password" {
    default = "ExpenseApp1"
  
}