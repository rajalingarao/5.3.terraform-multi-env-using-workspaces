resource "aws_instance" "workspace_ec2" {
    ami  ="ami-0220d79f3f480ecf5"
    vpc_security_group_ids = ["sg-088bbd993cbc52b59"]
    instance_type = lookup(var.instance_type, terraform.workspace)
           
    tags = {
      Name ="Workspace ec2 instance"
    }

  }
 