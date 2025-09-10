###    AWS VPC MOUDLE   ###

This module created following resources. we are using high availability, we are getting first 2 AZ auotmatically

* VPC
* Inernet gateway with VPC association
* 2 public subnets in 1a and 1b
* 2 private subnets in 1a and 1b
* 2 database subnets in 1a and 1b
* Elastic IP - I have commented the elastic IP block due to elastic IP and NAT gat cost more 
  and in private route tables i have not added nat gateway id instead i have added internet gate way which is wrong
* NAT gateway in 1a public subnet - which is commented
* Public route table 
* private route table
* database route table
* subnets and route table associations
* VPC peering if user requests
* Adding the peering route in default VPC, if user don't provide acceptor VPC explicitly
* Adding the peering routes in public, private and database route tables

###   INPUTS  ###

* project_name(required) - your project name
* environment (required) - which environment you are working in
* VPC_cidr (optional)     - default value is 10.0.0.0/16, user can override
* enable_dns_hostnames (optional) - Default value is true
* common_tags(optional) - Better to provide
* VPC_tags (optional)
* IGW-tags(optional)
* public subnet CIDR (required)- user must provide 2 valid public subnet CIDR
* publice subnet tags (optional)
###  OUTPUTS ###


