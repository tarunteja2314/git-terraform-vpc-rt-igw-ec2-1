variable "network_info"  {
    description = "mynetwork"
    type = object({
      vpcname = string
      vpccidr = string
      pubsubnets = list(object({
        subnetname = list(string)
        subnetcidr = list(string)
        subnetaz = list(string)
      })) 
    })
    default = {
      vpcname = "vpc1"
      vpccidr = "10.0.0.0/16"
      pubsubnets = [ {
        subnetname = ["publicsubnet1","publicsubnet2"]
        subnetcidr = ["10.0.0.0/24","10.0.1.0/24"]
        subnetaz = ["ap-south-1a","ap-south-1b"]
    } ]
  }
}
