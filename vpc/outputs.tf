output "vpc_id" {
    description = "ID of vpc"
    value = aws_vpc.main.id  
}

output "pub_sub_id" {
    description = "ids of public subnets"
    value = aws_subnet.public.*.id  
}

output "igw_id" {
    description = "ID of internet gateway"
    value = aws_internet_gateway.tf_igw.id  
}

output "az_names" {
    description = "list of available azs"
    value = data.aws_availability_zones.azs.names
}