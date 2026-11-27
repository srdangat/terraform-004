locals {
  unique_teams = toset(var.teams)
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name  = join("-", [var.environment, "vpc"])
    Teams = join(", ", local.unique_teams)
  }
}

resource "aws_subnet" "subnet" {
  count             = min(length(var.availability_zones), length(var.subnet_cidrs))
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]
  tags = {
    Name  = "${var.environment}-subnet-${count.index + 1}"
    Teams = join(", ", local.unique_teams)
  }
}

resource "aws_security_group" "example" {
  name        = "${var.environment}-security-group"
  description = "Example security group"
  vpc_id      = aws_vpc.main.id
  tags = {
    Name  = "${var.environment}-security-group"
    Teams = join(", ", local.unique_teams)
  }
}