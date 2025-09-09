data "aws_availability_zones" "azs" {
    #name = "eu-central-1a" this value we already gave in provider
    #all_availability_zones = true
    state = "available"
    }