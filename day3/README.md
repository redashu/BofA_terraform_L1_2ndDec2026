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

## terraform init 

```
ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cd  finalday/
[ec2-user@ip-172-31-37-72 finalday]$ ls  -a
.  ..  ec2.tf  main.tf  output.tf  provider.tf  terraform.tfvars  variables.tf  vpc_implement.tf
[ec2-user@ip-172-31-37-72 finalday]$ 
[ec2-user@ip-172-31-37-72 finalday]$ terraform  init 
Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/aws versions matching "6.74.0"...
- Installing hashicorp/aws v6.74.0...
- Installed hashicorp/aws v6.74.0 (signed by HashiCorp)

Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,

```

### exploring .terraform directory 

```
[ec2-user@ip-172-31-37-72 finalday]$ ls -a
.   .terraform           ec2.tf   output.tf    terraform.tfvars  vpc_implement.tf
..  .terraform.lock.hcl  main.tf  provider.tf  variables.tf
[ec2-user@ip-172-31-37-72 finalday]$ 
[ec2-user@ip-172-31-37-72 finalday]$ cd  .terraform/
[ec2-user@ip-172-31-37-72 .terraform]$ ls
providers
[ec2-user@ip-172-31-37-72 .terraform]$ cd providers/
[ec2-user@ip-172-31-37-72 providers]$ ls
registry.terraform.io
[ec2-user@ip-172-31-37-72 providers]$ cd  registry.terraform.io/
[ec2-user@ip-172-31-37-72 registry.terraform.io]$ ls
hashicorp
[ec2-user@ip-172-31-37-72 registry.terraform.io]$ cd hashicorp/
[ec2-user@ip-172-31-37-72 hashicorp]$ ls
aws
[ec2-user@ip-172-31-37-72 hashicorp]$ cd aws/
[ec2-user@ip-172-31-37-72 aws]$ ls
6.74.0
[ec2-user@ip-172-31-37-72 aws]$ cd 6.74.0/
[ec2-user@ip-172-31-37-72 6.74.0]$ ls
linux_amd64
[ec2-user@ip-172-31-37-72 6.74.0]$ cd linux_amd64/
[ec2-user@ip-172-31-37-72 linux_amd64]$ ls
LICENSE.txt  terraform-provider-aws_v6.74.0_x5

```

### terraform tfstate remote file storage

<img src="tf3.png">

### Don't open terraform.tfsate file  

#### read it using terraform state

```
terraform  state list

data.aws_vpc.existing
aws_instance.example
aws_security_group.allow_tls
aws_subnet.main
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv4
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv6
aws_vpc_security_group_ingress_rule.allow_22
aws_vpc_security_group_ingress_rule.allow_8080
aws_vpc_security_group_ingress_rule.allow_tls_ipv4



[ec2-user@ip-172-31-37-72 finalday]$ terraform  state show  aws_instance.example
# aws_instance.example:
resource "aws_instance" "example" {
    ami                                  = "ami-07c7e8b60dec8165c"
    arn                                  = "arn:aws:ec2:us-east-2:992382386705:instance/i-098b56b2d29f6f530"
    associate_public_ip_address          = true
    availability_zone                    = "us-east-2c"
    disable_api_stop                     = false
    disable_api_termination              = false
    ebs_optimized                        = false
    force_destroy                        = false

```

### terraform drift detect and adoption 

```
terraform apply -refresh-only

```

### Terraform  Provisioner  Concept 

<img src="tfp.png">

### more details about terraform  connection / provisioners

<img src="tfp1.png">

### provisioner type 

<img src="tfp2.png">

### implement remote-exec provisioner 

```
terraform  destroy  -target aws_instance.example 
terraform plan
terraform apply --auto-approve
```

### Understnading the prod way to run terraform codes using scm + cicd

<img src="cicd.png">

### creating repo and clone 

```
 cd  ..
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
day1  day2  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ git  clone https://github.com/redashu/bofa_terraform_testdec2026.git
Cloning into 'bofa_terraform_testdec2026'...
remote: Enumerating objects: 3, done.
remote: Counting objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
Receiving objects: 100% (3/3), done.
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
bofa_terraform_testdec2026  day1  day2  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 


====>


[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls
bofa_terraform_testdec2026  day1  day2  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ ls  finalday/
ec2.tf  main.tf  output.tf  provider.tf  terraform.tfstate  terraform.tfstate.backup  terraform.tfvars  variables.tf  vpc_implement.tf
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cp  finalday/*.tf   bofa_terraform_testdec2026/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cp  finalday/terraform.tfvars   bofa_terraform_testdec2026/
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 



```

### push code 

```
 ls
bofa_terraform_testdec2026  day1  day2  finalday
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ cd  bofa_terraform_testdec2026/
[ec2-user@ip-172-31-37-72 bofa_terraform_testdec2026]$ ls
README.md  ec2.tf  main.tf  output.tf  provider.tf  terraform.tfvars  variables.tf  vpc_implement.tf
[ec2-user@ip-172-31-37-72 bofa_terraform_testdec2026]$ git add .
[ec2-user@ip-172-31-37-72 bofa_terraform_testdec2026]$ git commit  -m "code updates"
[master fd0c1e6] code updates
 Committer: EC2 Default User <ec2-user@ip-172-31-37-72.ec2.internal>
Your name and email address were configured automatically based
on your username and hostname. Please check that they are accurate.
You can suppress this message by setting them explicitly. Run the
following command and follow the instructions in your editor to edit
your configuration file:

    git config --global --edit

After doing this, you may fix the identity used for this commit with:

    git commit --amend --reset-author

 7 files changed, 166 insertions(+)
 create mode 100644 ec2.tf
 create mode 100644 main.tf
 create mode 100644 output.tf
 create mode 100644 provider.tf
 create mode 100644 terraform.tfvars
 create mode 100644 variables.tf
 create mode 100644 vpc_implement.tf
[ec2-user@ip-172-31-37-72 bofa_terraform_testdec2026]$ git push 
Enumerating objects: 10, done.
Counting objects: 100% (10/10), done.
Delta compression using up to 8 threads
Compressing objects: 100% (8/8), done.
Writing objects: 100% (9/9), 2.20 KiB | 2.20 MiB/s, done.
Total 9 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)

```


### Modules in terraform 

<img src="mod.png">

### module calling 

```
module "s3_bucket" {
  source = "terraform-aws-modules/s3-bucket/aws"

  bucket = "ashutoshh-s3-bucket-bofa"
  acl    = "private"

  control_object_ownership = true
  object_ownership         = "ObjectWriter"

  versioning = {
    enabled = true
  }
}


```