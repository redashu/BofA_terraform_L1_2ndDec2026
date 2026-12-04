# BofA_terraform_L1_2ndDec2026

### revision terraform 

<img src="rev1.png">

### yester aws terraform project 

<img src="rev2.png">

### cleaning last day resources

```
ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cd  day2/
[ec2-user@ip-172-31-37-72 day2]$ terraform  destroy 

No changes. No objects need to be destroyed.

Either you have not created any objects yet or the existing objects were already deleted outside of Terraform.

Destroy complete! Resources: 0 destroyed.
[ec2-user@ip-172-31-37-72 day2]$ 


```

### copy previous day code

```
 cd ..
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ mkdir  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls day2/
ashu-vpc-ec-plan  ec2.tf   output.tf    s3.tf              terraform.tfstate.backup  variables.tf
ashu.txt          main.tf  provider.tf  terraform.tfstate  terraform.tfvars          vpc_implement.tf
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cp day2/*.tf  finalday/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 

[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cp day2/terraform.tfvars  finalday/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 


```

### clean and fix 

```
ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cd  day2/
[ec2-user@ip-172-31-37-72 day2]$ terraform destroy  --auto-approve

No changes. No objects need to be destroyed.

Either you have not created any objects yet or the existing objects were already deleted outside of Terraform.

Destroy complete! Resources: 0 destroyed.
[ec2-user@ip-172-31-37-72 day2]$ cd ..
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls finalday/
ec2.tf  main.tf  output.tf  provider.tf  terraform.tfvars  variables.tf  vpc_implement.tf
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 

```