# User Data Scripts

This directory contains shell scripts used to bootstrap the EC2 instances via Terraform's `user_data` property. These scripts run automatically when the instances are first launched.

## `lambstack.sh` (Web Server)
This script configures the Web Instance.
-   **Purpose**: Installing the LAMP stack (Linux, Apache, MySQL/MariaDB client, PHP).
-   **Actions**:
    -   Updates system packages.
    -   Installs Apache (`httpd`), PHP, and MariaDB client tools.
    -   Starts the Apache web server.
    -   Creates a test PHP file (`db-test.php`) to verify connectivity to the database instance.
-   **Variables**:
    -   Variables like `db_host`, `db_user`, etc., are injected by Terraform using the `templatefile` function during deployment.

## `db.sh` (Database Server)
This script configures the Database Instance.
-   **Purpose**: Setting up the MariaDB server and persistent storage.
-   **Actions**:
    -   Formats and mounts an external EBS volume to `/mnt/mysql-data`.
    -   Installs MariaDB Server.
    -   Moves the data directory to the EBS mount point for persistence.
    -   Secures the database installation.
    -   Creates the application database and user.
-   **Variables**:
    -   Credentials and database names are injected by Terraform from the configuration.

## Usage
These files are templates. You do not need to run them manually. Terraform will populate the necessary variables and pass them to the AWS instances.
