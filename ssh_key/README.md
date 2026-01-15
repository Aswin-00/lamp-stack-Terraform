# SSH Key Directory

This directory is intended to store the SSH public key used to access the EC2 instances.

**Note:** Actual private keys should NEVER be committed to version control. Public keys can be committed if desired, but for security best practices in public repos, you might want to exclude them or provide instructions like this.

## Setup

1.  Generate an SSH key pair if you haven't already:
    ```bash
    ssh-keygen -t ed25519 -f ssh_key/db-web
    ```
    This will create `db-web` (private key) and `db-web.pub` (public key).

2.  Ensure `config.yaml` in the `.config` directory points to the correct public key path (default is `ssh_key/db-web.pub`).

## Usage
Terraform reads the public key from this directory to configure the `authorized_keys` on the provisioned EC2 instances.
