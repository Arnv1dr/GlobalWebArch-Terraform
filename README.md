# GlobalWebArch Terraform

This repository contains the Terraform implementation of GlobalWebArch, a highly available AWS website architecture designed for global content delivery and automatic backend scaling.

## Architecture

The implementation contains two delivery paths:

- **Static content:** Amazon S3 stores the website files and Amazon CloudFront delivers them through global edge locations.
- **Dynamic backend:** CloudFront forwards `/backend/*` requests to an Application Load Balancer, which distributes traffic across EC2 instances managed by an Auto Scaling Group.

The supporting infrastructure includes:

- A VPC and two public subnets across separate Availability Zones
- Security groups for the Application Load Balancer and EC2 instances
- An EC2 Launch Template and Auto Scaling Group
- An Application Load Balancer and target group
- A private S3 bucket and CloudFront Origin Access Control
- IAM roles and an EC2 instance profile
- Terraform variables, outputs, and provider configuration

Route 53, ACM custom-domain certificates, and RDS are not part of the prototype. They are treated as optional production extensions to reduce complexity and cost.

## Requirements

To perform local checks:

- Terraform 1.6 or newer
- An internet connection for downloading Terraform providers

AWS credentials are **not required** for initialization, formatting, or validation.

Valid AWS credentials and an AWS account are required for `terraform plan`, `terraform apply`, and `terraform destroy`. Deployment may create billable AWS resources.

## Project structure

```text
main.tf
variables.tf
variables.tfvars
data.tf
vpc.tf
security_groups.tf
iam.tf
launch_template.tf
autoscaling.tf
elastic_load_balancer.tf
s3_cloudfront.tf
outputs.tf
user-data-az.sh
run.ps1
run.sh
.gitignore
.terraform.lock.hcl
```

## Local checks without AWS credentials

### Windows PowerShell

```powershell
.\run.ps1 check
```

### Linux or macOS

```bash
chmod +x run.sh
./run.sh check
```

The check action performs:

```text
terraform init
terraform fmt -recursive
terraform validate
```

These commands initialize the project, apply canonical Terraform formatting, and verify that the configuration is syntactically valid and internally consistent.

## Manual validation

The same checks can be run manually:

```bash
terraform init
terraform fmt -recursive
terraform validate
```

## Planning and deployment

These actions require valid AWS credentials.

### Windows PowerShell

```powershell
.\run.ps1 plan
.\run.ps1 apply
```

### Linux or macOS

```bash
./run.sh plan
./run.sh apply
```

The scripts use `variables.tfvars` automatically.

HINT: Do not store AWS access keys in `main.tf`, `variables.tfvars`, or another committed file. Use an AWS profile, environment variables, or an IAM role.

## Testing after deployment

After a successful deployment, display the Terraform outputs:

```bash
terraform output
```

The main endpoints are:

- CloudFront static website URL
- CloudFront backend demonstration URL
- Application Load Balancer DNS name
- S3 bucket name
- Auto Scaling Group name

The expected request paths are:

```text
https://<cloudfront-domain>/
https://<cloudfront-domain>/backend/index.html
```

The backend endpoint should display information about the EC2 instance and Availability Zone that processed the request.

## Resource cleanup

AWS resources should be removed after testing to avoid continued charges.

### Windows PowerShell

```powershell
.\run.ps1 destroy
```

### Linux or macOS

```bash
./run.sh destroy
```

Review Terraform's destruction plan carefully before approving it.

## Security notes

- The S3 bucket blocks public access.
- CloudFront uses signed Origin Access Control to retrieve S3 objects.
- EC2 instances accept HTTP traffic only from the Application Load Balancer.
- No public SSH rule is configured.
- AWS credentials are not stored in the Terraform project.
- IAM permissions should remain limited to the actions required by the application.

## Validation status

The configuration was locally tested with Terraform 1.6.6.

Successfully completed:

```text
terraform init
terraform fmt -recursive
terraform validate
```

Result:

```text
GlobalWebArch Terraform Automation
Selected action: check

terraform init -input=false

Initializing the backend...

Initializing provider plugins...
- Reusing previous version of hashicorp/aws from the dependency lock file
- Reusing previous version of hashicorp/random from the dependency lock file
- Using previously-installed hashicorp/random v3.9.0
- Using previously-installed hashicorp/aws v6.54.0

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

terraform fmt -recursive

terraform validate
Success! The configuration is valid.


Initialization, formatting, and validation completed successfully.
No AWS resources were created.
```


