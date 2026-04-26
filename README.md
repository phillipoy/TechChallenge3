# Tech Challenge 3: Terraform and Ansible AWS Infrastructure

## Project Overview

This project uses Terraform and Ansible to provision and configure a multi-server AWS environment.

Terraform is used to create the AWS infrastructure, including the VPC, public subnet, internet gateway, route table, security group, IAM resources, S3 bucket, and EC2 instances.

Ansible is installed and run directly from the `ansible-master` EC2 instance. It is used to configure the three web servers by installing Apache, deploying a `"Hello, World!"` web page, and uploading deployment logs to S3.

## Architecture

The infrastructure includes:

- 1 custom VPC
- 1 public subnet
- 1 internet gateway
- 1 route table
- 1 security group
- 1 S3 bucket
- 1 IAM role
- 1 IAM policy
- 1 IAM instance profile
- 4 EC2 instances

The EC2 instances are:

- `ansible-master` - Ansible control server
- `web1` - Web server
- `web2` - Web server
- `web3` - Web server

## Infrastructure Flow

Terraform creates the AWS networking resources, EC2 instances, IAM permissions, and S3 bucket. After the infrastructure is created, Ansible runs from the `ansible-master` EC2 instance and connects to the three web servers. Ansible installs Apache, deploys the `"Hello, World!"` web page, and uploads deployment logs to S3.

## Project Structure

```text
TechChallenge3/
├── terraform/
│   ├── provider.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules/
│       ├── vpc/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       ├── ec2/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       ├── s3/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       ├── iam/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       └── security_group/
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
│
├── README.md
└── .gitignore
```

Note: The Ansible inventory file and playbook were created directly on the `ansible-master` EC2 instance, not inside the local GitHub repository.

## Technologies Used

- AWS
- Terraform
- Ansible
- EC2
- S3
- IAM
- VPC
- Apache HTTP Server
- Amazon Linux

## AWS Resources Created

### VPC

Terraform creates a custom VPC for the project. This provides a dedicated network environment for the EC2 instances.

### Public Subnet

Terraform creates a public subnet where the EC2 instances are launched.

### Internet Gateway

Terraform creates an internet gateway so resources in the public subnet can access the internet.

### Route Table

Terraform creates a route table that sends public internet traffic through the internet gateway.

### Security Group

Terraform creates a security group that allows SSH traffic on port 22, HTTP traffic on port 80, and outbound traffic to the internet.

### EC2 Instances

Terraform creates four EC2 instances:

- `techchallenge3-ansible-master`
- `techchallenge3-web1`
- `techchallenge3-web2`
- `techchallenge3-web3`

The `ansible-master` instance is used to run Ansible commands. The three web servers are configured by Ansible.

### S3 Bucket

Terraform creates an S3 bucket named `techchallenge3-phillip-2026`.

The S3 bucket is used to store deployment logs from the web servers.

### IAM Role and Policy

Terraform creates an IAM role and policy that allow the EC2 instances to access the project S3 bucket.

The IAM policy allows the EC2 instances to list the S3 bucket, read objects from the bucket, upload objects to the bucket, and delete objects from the bucket.

### IAM Instance Profile

Terraform creates an IAM instance profile so the IAM role can be attached to the EC2 instances.

## Terraform Setup

Navigate into the Terraform directory:

```bash
cd terraform
```

Format the Terraform code:

```bash
terraform fmt
```

Initialize Terraform:

```bash
terraform init
```

Validate the Terraform configuration:

```bash
terraform validate
```

Preview the infrastructure changes:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```

After Terraform finishes, view the EC2 public IPs:

```bash
terraform output ec2_public_ips
```

## Ansible Setup

Ansible was configured directly on the `ansible-master` EC2 instance.

SSH into the Ansible master:

```bash
ssh -i /path/to/NVirginiaRegionKP.pem ec2-user@ANSIBLE_MASTER_PUBLIC_IP
```

Install Ansible:

```bash
sudo dnf update -y
sudo dnf install ansible -y
```

Check the Ansible version:

```bash
ansible --version
```

Create an Ansible project directory on the Ansible master:

```bash
mkdir ansible-project
cd ansible-project
```

Create the inventory file:

```bash
vi inventory.ini
```

Example inventory:

```ini
[webservers]
web1 ansible_host=WEB1_PUBLIC_IP ansible_user=ec2-user
web2 ansible_host=WEB2_PUBLIC_IP ansible_user=ec2-user
web3 ansible_host=WEB3_PUBLIC_IP ansible_user=ec2-user
```

Copy the private key to the Ansible master from the local machine:

```bash
scp -i /path/to/NVirginiaRegionKP.pem /path/to/NVirginiaRegionKP.pem ec2-user@ANSIBLE_MASTER_PUBLIC_IP:/home/ec2-user/
```

Set the correct permissions on the private key:

```bash
chmod 400 ~/NVirginiaRegionKP.pem
```

Test Ansible connectivity:

```bash
ansible webservers -i inventory.ini -m ping --private-key ~/NVirginiaRegionKP.pem --ssh-common-args='-o StrictHostKeyChecking=no'
```

A successful test returns `pong` from `web1`, `web2`, and `web3`.

## Ansible Playbook

The Ansible playbook was created on the `ansible-master` EC2 instance.

The playbook installs Apache, installs AWS CLI, starts and enables Apache, creates a `"Hello, World!"` web page, creates a deployment log file, and uploads the deployment log file to S3.

Example playbook:

```yaml
---
- name: Install Apache, deploy Hello World page, and upload deployment log to S3
  hosts: webservers
  become: yes

  tasks:
    - name: Install Apache and AWS CLI
      dnf:
        name:
          - httpd
          - awscli
        state: present

    - name: Start and enable Apache
      service:
        name: httpd
        state: started
        enabled: yes

    - name: Create Hello World web page
      copy:
        dest: /var/www/html/index.html
        content: |
          <!DOCTYPE html>
          <html>
          <head>
            <title>Tech Challenge 3</title>
          </head>
          <body>
            <h1>Hello, World!</h1>
          </body>
          </html>

    - name: Create deployment log file
      copy:
        dest: /tmp/deployment-log.txt
        content: |
          Deployment completed successfully.
          Server: {{ inventory_hostname }}
          Web Page: Hello, World!
          Managed By: Ansible
          Project: Tech Challenge 3

    - name: Upload deployment log to S3
      command: >
        aws s3 cp /tmp/deployment-log.txt
        s3://techchallenge3-phillip-2026/deployment-logs/{{ inventory_hostname }}-deployment-log.txt
```

Run the playbook from the Ansible master:

```bash
ansible-playbook -i inventory.ini playbook.yml --private-key ~/NVirginiaRegionKP.pem --ssh-common-args='-o StrictHostKeyChecking=no'
```

## Testing the Web Servers

After the playbook runs successfully, open each web server public IP in a browser:

```text
http://WEB1_PUBLIC_IP
http://WEB2_PUBLIC_IP
http://WEB3_PUBLIC_IP
```

Each web server should display:

```text
Hello, World!
```

## Testing the S3 Bucket

After the playbook runs, go to the S3 bucket:

```text
S3 → techchallenge3-phillip-2026 → deployment-logs
```

The bucket should contain deployment logs similar to:

```text
web1-deployment-log.txt
web2-deployment-log.txt
web3-deployment-log.txt
```

This confirms that the EC2 instances can upload files to S3 using the IAM role created by Terraform.

## Resource Tags

The project uses consistent tags across supported AWS resources:

```text
Project     = techchallenge3
Environment = dev
ManagedBy   = Terraform
Owner       = Phillip
```

These tags make it easier to identify and manage project resources in AWS.

## Cleanup

To remove the AWS infrastructure, navigate to the Terraform directory and run:

```bash
terraform destroy
```

This will delete the resources created by Terraform.

## Future Improvements

Future improvements could include storing the Ansible files in GitHub, using Jenkins to run the Ansible playbook automatically, adding a GitHub webhook to trigger deployments, expanding the web application beyond a static Hello World page, adding a load balancer in front of the web servers, and using private subnets for web servers with a bastion host for SSH access.

## Final Summary

This project demonstrates how to use Terraform and Ansible together to build and configure AWS infrastructure.

Terraform provisions the cloud resources, including networking, compute, IAM, and storage. Ansible runs from the `ansible-master` EC2 instance and configures the web servers by installing Apache, deploying a `"Hello, World!"` page, and uploading deployment logs to S3.

The project shows a complete Infrastructure as Code and configuration management workflow using AWS, Terraform, and Ansible.