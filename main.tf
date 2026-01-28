resource "aws_vpc" "vpc1" {
    cidr_block = var.network_info.vpccidr
    tags = {
      Name = var.network_info.vpcname
    }
  
}
resource "aws_subnet" "publicsubnet" {
    vpc_id = aws_vpc.vpc1.id
    cidr_block = var.network_info.pubsubnets[0].subnetcidr[count.index]
    availability_zone = var.network_info.pubsubnets[0].subnetaz[count.index]
    tags = {
      Name = var.network_info.pubsubnets[0].subnetname[count.index]
    }
    depends_on = [ aws_vpc.vpc1 ]
  
}
resource "aws_route_table" "myroute1" {
    vpc_id = aws_vpc.vpc1.id
    route = {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.myigw1.id
    }
    tags = {
      Name = "myroute1"
    }
    depends_on = [ aws_vpc.vpc1 ]
  
}
resource "aws_internet_gateway" "myigw1" {
    vpc_id = aws_vpc.vpc1.id
    tags = {
        Name = "myigw1"
    }
    depends_on = [ aws_vpc.vpc1 ]
  
}
resource "awsa_route_table_association" "mypubroute" {
    count = length(var.network_info.pubsubnets[*].subnetaz)
    route_table_id = aws_route_table.myroute1.id
    subnet_id = aws_subnet.publicsubnet[count.index].id
    depends_on = [ aws_vpc.vpc1 ]
  
}
resource "aws_security_group" "myownsg" {
    name = "security1"
    vpc_id = aws_vpc.vpc1.id
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
resource "aws_key_pair" "mysshkey" {
    public_key = file("~/.ssh/id_ed25519.pub")
    key_name = "mysshkey"
  
}
resource "aws_instance" "myec21"{
    ami = "ami-02774d409be696d81"
    instance_type = "t3.micro"
    key_name = aws_key_pair.mysshkey.public_key
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.myownsg.id]
    subnet_id = aws_subnet.publicsubnet[0].id
    tags = {
      Name = "myec21"
    }
}


  

