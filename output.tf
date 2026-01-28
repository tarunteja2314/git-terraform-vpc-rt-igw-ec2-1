output "vpcid" {
    value = [aws_vpc.vpc1]
}
output "subnetid" {
    value = [aws_subnet.publicsubnet[*].id]
  
}
output "routeid" {
    value = [aws_route_table.myroute1.id]
  
}
output "igwid" {
    value = [aws_internet_gateway.myigw1.id]
  
}
output "securitygroupid" {
    value = [aws_security_group.myownsg.id]
  
}
output "ec2id" {
    value = [aws_instance.myec21.id]
  
}
