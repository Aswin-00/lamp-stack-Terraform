# Configuration Directory

This directory contains the configuration files for the Terraform project.

## `config.yaml`

The `config.yaml` file serves as the central source of truth for the infrastructure settings. It allows you to customize the deployment without modifying the Terraform code (`.tf` files) directly.

### Configuration Structure

The YAML file uses the following structure:

-   **profile**: The AWS CLI profile to use for authentication (e.g., `default`, `tf-personal`).
-   **region**: The AWS region for deployment (e.g., `ap-south-1`).
-   **env**: The environment tag applied to resources (e.g., `dev`, `prod`).

-   **ssh_key_path**: Path to the SSH public key file relative to the root.

-   **instances**:
    -   **web**:
        -   `ami`: AMI ID for the Web server.
        -   `instance_type`: EC2 instance type (e.g., `t2.micro`).
    -   **db**:
        -   `ami`: AMI ID for the DB server.
        -   `instance_type`: EC2 instance type.
        -   `db_name`: Name of the database to create.
        -   `db_user`: Username for the database application user.
        -   `db_password`: Password for the database application user.

-   **vpc**:
    -   `cidr`: The CIDR block for the VPC.
    -   `private_subnets`: List of CIDR blocks for private subnets.
    -   `public_subnets`: List of CIDR blocks for public subnets.

### Modifying Configuration
To change any parameter (e.g., instance size or region), simply edit the values in `config.yaml` before running `terraform plan` or `terraform apply`.
