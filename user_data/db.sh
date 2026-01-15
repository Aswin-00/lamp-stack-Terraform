#!/bin/bash
set -e

DB_ROOT_PASSWORD="${db_root_password}"
DB_NAME="${db_name}"
DB_USER="${db_user}"
DB_PASSWORD="${db_password}"

# Mount EBS volume
MOUNT_POINT="/mnt/mysql-data"
DEVICE="/dev/xvdf"

# Wait for the device
while [ ! -b $DEVICE ]; do
  echo "Waiting for $DEVICE..."
  sleep 3
done

# Format if not formatted
if ! blkid $DEVICE; then
  mkfs -t ext4 $DEVICE
fi

# Create mount point
mkdir -p $MOUNT_POINT
mount $DEVICE $MOUNT_POINT

# Ensure it mounts on reboot
echo "$DEVICE $MOUNT_POINT ext4 defaults,nofail 0 2" >> /etc/fstab

# Stop MariaDB if running
systemctl stop mariadb || true

# Install MariaDB
dnf install -y mariadb105-server
systemctl enable mariadb

# Move MariaDB data to EBS
if [ -d "/var/lib/mysql" ]; then
    mv /var/lib/mysql $MOUNT_POINT/
    ln -s $MOUNT_POINT/mysql /var/lib/mysql
else
    # If explicit directory doesn't exist, just create the link or handle appropriately
    # But usually installing the package creates the dir.
    # Let's assume the standard flow.
    mv /var/lib/mysql $MOUNT_POINT/
    ln -s $MOUNT_POINT/mysql /var/lib/mysql
fi

# Start MariaDB
systemctl start mariadb

# Secure DB and create app database/user
mysql -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '$${DB_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS $${DB_NAME};
CREATE USER IF NOT EXISTS '$${DB_USER}'@'%' IDENTIFIED BY '$${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON $${DB_NAME}.* TO '$${DB_USER}'@'%';
FLUSH PRIVILEGES;
EOF

echo "MariaDB configured with EBS storage successfully!"
