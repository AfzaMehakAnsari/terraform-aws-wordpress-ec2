##  Project Overview

This project demonstrates how to **provision AWS infrastructure using Terraform** and deploy **WordPress on an EC2 instance** using Infrastructure as Code (IaC).
Terraform automates the creation and management of the required AWS resources in a repeatable and consistent way.

---

##  Technologies Used

* **Terraform** – Infrastructure as Code
* **AWS EC2** – Compute instance for WordPress
* **AWS VPC** – Networking
* **Amazon Linux 2** – EC2 OS
* **WordPress** – CMS
* **Apache Web Server** & **MariaDB (MySQL)**
* **AWS CLI** – AWS command-line tool
* **Git** – Version control

---

##  Project Structure

```
terraform-aws-wordpress-ec2/
│── main.tf
│── variables.tf
│── terraform.tfvars
│── provider.tf
│── outputs.tf
│── README.md
└── userdata.sh
```

---

##  Prerequisites

Before you begin, make sure you have installed:

1. **AWS CLI**
2. **Terraform**
3. **Git**
4. An **AWS Account** with proper permissions

###  Verify Installation

```bash
aws --version
terraform --version
git --version
```

---

##  Step 1: Configure AWS CLI

Configure AWS credentials using:

```bash
aws configure
```

You will be prompted to enter:

* AWS Access Key ID
* AWS Secret Access Key
* Default region (e.g., `us-east-1`)
* Output format (`json`)

Ensure your IAM user has permissions for EC2, VPC, and related services.

---

##  Step 2: Initialize Terraform

Run the following command inside your project directory:

```bash
terraform init
```

This initializes the project and downloads necessary providers.

---

##  Step 3: Validate Terraform Configuration

```bash
terraform validate
```

This checks for syntax or configuration errors in your Terraform files.

---

##  Step 4: Preview Infrastructure (Plan)

```bash
terraform plan
```

This command shows what resources Terraform will create before applying them.

---

##  Step 5: Apply Terraform Configuration

```bash
terraform apply
```

Type `yes` when prompted to confirm.
Terraform will now create all AWS resources defined in your configuration.

---

##  Step 6: Access the WordPress Website

Once the provisioning is complete:

1. Copy the **public IP** of the EC2 instance
2. Open your browser and visit:

```
http://<EC2_PUBLIC_IP>/wordpress
```

Complete the WordPress setup from your browser.

---

##  Step 7: Destroy the Infrastructure

To avoid unwanted AWS charges, you can destroy all AWS resources created by Terraform:

```bash
terraform destroy
```

Type `yes` when prompted.

---

##  Key Learning Outcomes

* Working with **Terraform workflow** (`init`, `validate`, `plan`, `apply`, `destroy`)
* **Infrastructure as Code** using Terraform
* Networking fundamentals (VPC, Subnet, Security Groups)
* EC2 provisioning and automation
* Deployment of a real application (WordPress)
