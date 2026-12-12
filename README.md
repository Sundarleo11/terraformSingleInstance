# Terraform AWS Single Instance

Terraform project that creates a VPC, subnets, internet gateway, route table, security group and an EC2 instance in AWS (`ap-southeast-2`).

## Prerequisites

- Terraform installed and added to PATH
- AWS credentials configured (`aws configure`)
- Do not commit `terraform.tfvars`, `*.tfstate` or the `.terraform/` folder (see `.gitignore`)

## Commands

### Check the Terraform version
```
terraform -version
```

### Initialize the project (downloads providers)
```
terraform init
```

### Preview the changes
```
terraform plan
```

### Preview the changes using a variables file
```
terraform plan -var-file="main.tfvars"
```

### Create the infrastructure
```
terraform apply
```

### Create the infrastructure using a variables file
```
terraform apply -var-file="main.tfvars"
```

### Destroy all infrastructure
```
terraform destroy
```

### Destroy only the EC2 instance
```
terraform destroy -target=aws_instance.web-1
```

## Notes

- The flag is `-var-file="file.tfvars"` (with `=`, no trailing dash). The file must be a `.tfvars` file, not a `.tf` file.
- Terraform loads `terraform.tfvars` and `*.auto.tfvars` automatically, so `-var-file` is only needed for other file names.
- Run `terraform destroy` when finished testing to avoid unnecessary AWS charges.
