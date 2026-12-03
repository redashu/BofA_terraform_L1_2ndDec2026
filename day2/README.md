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


### allowd subnet ip range to be used by us 

```
Student	cidr_block value
01	172.31.48.0/28
02	172.31.48.16/28
03	172.31.48.32/28
04	172.31.48.48/28
05	172.31.48.64/28
06	172.31.48.80/28
07	172.31.48.96/28
08	172.31.48.112/28
09	172.31.48.128/28
10	172.31.48.144/28
11	172.31.48.160/28
12	172.31.48.176/28
13	172.31.48.192/28
14	172.31.48.208/28
15	172.31.48.224/28
16	172.31.48.240/28
17	172.31.49.0/28
18	172.31.49.16/28
19	172.31.49.32/28
20	172.31.49.48/28
21	172.31.49.64/28
22	172.31.49.80/28
23	172.31.49.96/28
24	172.31.49.112/28
25	172.31.49.128/28

```

### apply 

```
terraform apply 

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_subnet.main: Creating...
aws_s3_object.uploading_data: Creating...
aws_s3_object.create_folder: Creating...
aws_s3_object.create_folder: Creation complete after 1s [id=ashutoshh-tf-test-bucket/ashu-data/]
aws_s3_object.uploading_data: Creation complete after 1s [id=ashutoshh-tf-test-bucket/ashu-data/ashu.txt]
aws_subnet.main: Still creating... [00m10s elapsed]
aws_subnet.main: Creation complete after 11s [id=subnet-0b0901165ae9b44c7]
aws_instance.example: Creating...
aws_instance.example: Still creating... [00m10s elapsed]
aws_instance.example: Creation complete after 12s [id=i-0f002fd4abeb0b518]

Apply complete! Resources: 4 added, 0 changed, 0 destroyed.

Outputs:

bucket-details = "ashutoshh-tf-test-bucket"
more-details-s3 = {
  "my_bucket_name" = "ashutoshh-tf-test-bucket"
  "my_bucket_region" = "ap-south-1"
}
[ec2-user@ip-172-31-37-72 day2]$ 
[ec2-user@ip-172-31-37-72 day2]$ terraform  state list
data.aws_s3_bucket.existing
data.aws_vpc.existing
aws_instance.example
aws_s3_object.create_folder
aws_s3_object.uploading_data
aws_subnet.main

```

### updates

```
terraform  state list
data.aws_s3_bucket.existing
data.aws_vpc.existing
aws_instance.example
aws_s3_object.create_folder
aws_s3_object.uploading_data
aws_subnet.main
[ec2-user@ip-172-31-37-72 day2]$ terraform  destroy -target aws_instance.example 
data.aws_vpc.existing: Reading...
data.aws_vpc.existing: Read complete after 1s [id=vpc-0fc2423d09f6affec]
aws_subnet.main: Refreshing state... [id=subnet-0b0901165ae9b44c7]
aws_instance.example: Refreshing state... [id=i-0f002fd4abeb0b518]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

```

### aws terraform -- security group + rules creation 

<img src="sec1.png">

```
  177  terraform apply ashu-vpc-ec-plan
  178  terraform plan  -out ashu-vpc-ec-plan
  179  terraform apply ashu-vpc-ec-plan
  180  terraform output
  181  histro
  182  history 
  183  terraform destroy 

  ```