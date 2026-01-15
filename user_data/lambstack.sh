#!/bin/bash

# ===== DATABASE CONNECTION INFO =====
# We don't need DB_HOST here if we use $_GET in the PHP script, 
# strictly speaking, but keeping it as a shell var if needed for debug.
DB_HOST="${db_host}"
DB_NAME="${db_name}"
DB_USER="${db_user}"
DB_PASSWORD="${db_password}"

set -e
echo "Updating system..."
dnf update -y

echo "Installing Apache..."
dnf install -y httpd

echo "Installing PHP and MariaDB client..."
dnf install -y php php-mysqlnd php-cli php-common php-fpm php-gd php-mbstring php-xml mariadb105

systemctl start httpd
systemctl enable httpd

echo "Creating PHP database connection test..."
cat <<EOF > /var/www/html/db-test.php
<html>
   <head>
      <title>Connect to MariaDB Server</title>
   </head>

   <body>
      <?php
         // Use GET parameter for host as requested
         \$dbhost = \$_GET['dbhost'];
         \$dbuser = '${db_user}';
         \$dbpass = '${db_password}';
         \$dbname = '${db_name}';
         
         // Create connection
         \$conn = new mysqli(\$dbhost, \$dbuser, \$dbpass, \$dbname);
      
         if(\$conn->connect_error ) {
            die('Could not connect: ' . \$conn->connect_error);
         }
         
         echo 'Connected successfully';
         \$conn->close();
      ?>
   </body>
</html>
EOF

chown -R apache:apache /var/www
chmod -R 755 /var/www

echo "LAMP web server setup completed."
