# Simple LAMP Stack Hosting Website

This project provisions a LAMP stack (Linux, Apache, MySQL/MariaDB, PHP) on AWS using Terraform.

## Infrastructure Overview

- **VPC**: A custom VPC with public and private subnets.
- **Web Server**: An EC2 instance in the public subnet running Apache and PHP ("Lambstack").
- **Database Server**: An EC2 instance in the private subnet running MariaDB.
- **Security Groups**: 
  - Web SG: Allows HTTP (80) and SSH (22) from anywhere.
  - DB SG: Allows MariaDB (3306) only from the Web SG and SSH/ICMP from Web SG.
- **Storage**: EBS volumes attached to both instances for persistent data.
- **S3 Bucket**: A bucket for storing web assets (accessible via IAM role).

## Configuration

Configuration is managed via `.config/config.yaml`. You can customize:
- Region and Profile
- Instance Types and AMIs
- Database Credentials
- VPC CIDR and Subnets

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Validate Configuration**:
   ```bash
   terraform validate
   ```

3. **Plan Deployment**:
   ```bash
   terraform plan
   ```

4. **Apply Deployment**:
   ```bash
   terraform apply
   ```

## Testing

After deployment, accessing the web server's public IP will show the default Apache page.
To test the database connection, use the generated `db-test.php`:

```
http://<WEB_PUBLIC_IP>/db-test.php?dbhost=<DB_PRIVATE_IP>
```

You can get the IPs from the Terraform outputs.
