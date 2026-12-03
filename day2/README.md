# BofA_terraform_L1_2ndDec2026

### Revision of terraform Cli 

<img src="rev1.png">

### Understanding data keyword in HCL 

<img src="tf1.png">

### cleanup & rearrange 

```
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
aws_ec2.tf  aws_s3.tf  output.tf  providers.tf  terraform.tfstate  terraform.tfstate.backup
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ mkdir  day1
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ mkdir day2
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
aws_ec2.tf  aws_s3.tf  day1  day2  output.tf  providers.tf  terraform.tfstate  terraform.tfstate.backup
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ mv  *.tf day1/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2  terraform.tfstate  terraform.tfstate.backup
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ rm terraform.tfstate*
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 

```

### crating files 

```
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls day2/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ touch  day2/provider.tf
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ touch  day2/{output.tf,main.tf,s3.tf,ec2.tf}
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ tree day2
bash: tree: command not found
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls day2
ec2.tf  main.tf  output.tf  provider.tf  s3.tf
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ tree day2/
day2/
├── ec2.tf
├── main.tf
├── output.tf
├── provider.tf
└── s3.tf

```

### day2 folder 

```
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cd  day2/
[ec2-user@ip-172-31-37-72 day2]$ terraform  init 
Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/aws versions matching "6.74.0"...
- Installing hashicorp/aws v6.74.0...

===>


c2-user@ip-172-31-37-72 day2]$ terraform output 
bucket-details = "ashutoshh-tf-test-bucket"
more-details-s3 = {
  "my_bucket_name" = "ashutoshh-tf-test-bucket"
  "my_bucket_region" = "ap-south-1"
}
[ec2-user@ip-172-31-37-72 day2]$ terraform output   bucket-details
"ashutoshh-tf-test-bucket"
[ec2-user@ip-172-31-37-72 day2]$ terraform output   more-details-s3
{
  "my_bucket_name" = "ashutoshh-tf-test-bucket"
  "my_bucket_region" = "ap-south-1"
}

```
### variable concept in HCL / terraform 

<img src="var1.png">

```
34  terraform  plan 
  135  terraform  plan  -var-file=ashu-ec2.tfvars 
  136  terraform  plan  -var-file=ashu-ec2.tfvars  -var vm_size="t2.nano"
  137  history 
  138  terraform  plan  -var-file=ashu-ec2.tfvars 
```

### implementing vpc , ec2 and s3 project 

<img src="vpc.png">


