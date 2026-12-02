# BofA_terraform_L1_2ndDec2026

### basic aws / cloud info 

<img src="aws1.png">

### aws DC / region understanding 

<img src="aws2.png">

### aws service names -- 

<img src="aws3.png">

### Problem with Bigger Infra -- provisioning -- using scripts

<img src="tf1.png">

### Imp vs Declearative 


<img src="tf2.png">

## basic understanding about terraform 

<img src="tf3.png">

### targets for terraform to provision Infra -- Providers

<img src="tf4.png">

### verify on linux box below commands 

```
[ec2-user@ip-172-31-37-72 ~]$ whoami
ec2-user
[ec2-user@ip-172-31-37-72 ~]$ terraform --version 
Terraform v1.17.2
on linux_amd64

Your version of Terraform is out of date! The latest version
is 1.17.3. You can update by downloading from https://developer.hashicorp.com/terraform/install

[ec2-user@ip-172-31-37-72 ~]$ git --version 
git version 2.50.1
[ec2-user@ip-172-31-37-72 ~]$ aws --version 
aws-cli/2.38.0 Python/3.9.25 Linux/6.18.62-127.179.amzn2023.x86_64 source/x86_64.amzn.2023
[ec2-user@ip-172-31-37-72 ~]$ 

```

### vscode terminal -- creating directory 

```
mkdir  ashu-terraform-codes
```

### terraform system needs auth to aws cloud account with proper permission 

<img src="tf5.png">

### -- creating aws connection from terraform machine using aws cli 

```
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ aws  configure 

Tip: You can deliver temporary credentials to the AWS CLI using your AWS Console session by running the command 'aws login'.

AWS Access Key ID [None]: 8787878ZZ
AWS Secret Access Key [None]: dgdfgdfgh46554654
Default region name [None]: us-east-2

```