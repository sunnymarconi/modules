variable "vpc_cidr" {
    description = "CIDR block for VPC"
    type = string
    default = "10.0.0.0/16"  
}

variable "tags" {
    description = "Environment tags dev or prod"
    type = string      
}

variable "pub_sub_cidr" {
    type = list(string)
    default = [ "10.0.0.0/24", "10.0.1.0/24" ]
    description = "public subnet cidr range"  
}