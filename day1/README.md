# Day 1: Terraform Fundamentals

## AWS and Cloud Basics

![AWS basics](aws1.png)

## AWS Data Centers and Regions

![AWS regions](aws2.png)

## AWS Service Names

![AWS services](aws3.png)

## Infrastructure Provisioning

Provisioning large infrastructure by using scripts can become difficult to manage.

![Infrastructure provisioning](tf1.png)

## Imperative vs Declarative Infrastructure

![Imperative and declarative approaches](tf2.png)

## Basic Terraform Concepts

![Terraform basics](tf3.png)

## Terraform Providers

Terraform uses providers to provision infrastructure in a target platform.

![Terraform providers](tf4.png)

## Verify the Installed Tools

Run the following commands on the Linux instance:

```console
[ec2-user@ip-172-31-37-72 ~]$ whoami
ec2-user
[ec2-user@ip-172-31-37-72 ~]$ terraform --version
Terraform v1.17.2
on linux_amd64

[ec2-user@ip-172-31-37-72 ~]$ git --version
git version 2.50.1

[ec2-user@ip-172-31-37-72 ~]$ aws --version
aws-cli/2.38.0 Python/3.9.25 Linux/6.18.62-127.179.amzn2023.x86_64 source/x86_64.amzn.2023
```

## Create a Working Directory

Create a directory for the Terraform code:

```bash
mkdir ashu-terraform-codes
cd ashu-terraform-codes
```

## Configure AWS Authentication

The Terraform system needs AWS account authentication and the required permissions.

![AWS authentication](tf5.png)

Configure the AWS CLI connection from the Terraform instance:

```console
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ aws configure

AWS Access Key ID [None]: <YOUR_AWS_ACCESS_KEY_ID>
AWS Secret Access Key [None]: <YOUR_AWS_SECRET_ACCESS_KEY>
Default region name [None]: us-east-2
```

> [!CAUTION]
> Never commit AWS access keys or secret access keys to GitHub.

## Verify the AWS Connection

Verify the connection from the Terraform instance to AWS:

```console
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ aws s3 ls
2026-04-27 13:28:42 ashutoshh-tf-test-bucket
2026-05-26 04:18:17 cf-templates-p5tewb2jg6i-ap-south-1
2026-04-22 03:17:02 delvex-software-center
2026-06-25 04:35:10 demobucketdatahub
```

## Run the Hello World Configuration

Initialize Terraform:

```console
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ terraform init
Initializing the backend...

Initializing provider plugins...

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory.
```

Apply the configuration:

```console
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ terraform apply

Changes to Outputs:
  + ashu-output = "Hello world from Terraform !"

You can apply this plan to save these new output values to the Terraform state,
without changing any real infrastructure.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

Apply complete! Resources: 0 added, 0 changed, 0 destroyed.

Outputs:

ashu-output = "Hello world from Terraform !"
```


### defining aws resources then running terraform 

```
terraform  init 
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
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ 
[ec2-user@ip-172-31-37-72 ashu-terraform-codes]$ terraform plan 

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated
with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_s3_bucket.name will be created
  + resource "aws_s3_bucket" "name" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "ashutoshh-bofa-terraform-bucket"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = false
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-2"
      + request_payer               = (known after apply)
      + tags_all                    = (known after apply)
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions
if you run "terraform apply" now.



===> terrform apply 

```