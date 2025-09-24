resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr

    tags = {
      Name = "My-VPC-${var.tags}"
      Environment = var.tags
    }
}

resource "aws_subnet" "public" {
    vpc_id = aws_vpc.main.id
    count = length(var.pub_sub_cidr)
    cidr_block = var.pub_sub_cidr[count.index]
    availability_zone = data.aws_availability_zones.azs.names[count.index]

    tags = {
      Name = "pub-sub-${count.index}-${var.tags}"
      Environment = var.tags
    }
}

resource "aws_internet_gateway" "tf_igw" {
    vpc_id = aws_vpc.main.id

    tags = {
      Name = "my-igw-${var.tags}"
      Environment = var.tags
    }  
}

resource "aws_route_table" "pub_rt" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.tf_igw.id
    }

    tags = {
      Environment = var.tags
    }  
}

resource "aws_route_table_association" "pub_assoc" {
    count = length(var.pub_sub_cidr)
    subnet_id = aws_subnet.public.*.id[count.index]
    route_table_id = aws_route_table.pub_rt.id  
}



