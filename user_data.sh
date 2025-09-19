#!/bin/bash
yum update -y
yum install -y httpd

# Instalar PHP e extensões
amazon-linux-extras install -y php8.0
yum install -y php-pgsql php-gd php-mbstring php-xml php-zip

# Configurar Apache
systemctl start httpd
systemctl enable httpd

# Criar página de teste
cat > /var/www/html/index.php << 'EOF'
<?php
echo "<h1>TSJ CRM - Ambiente de Homologação</h1>";
echo "<p>Servidor: " . gethostname() . "</p>";
echo "<p>Data/Hora: " . date('Y-m-d H:i:s') . "</p>";

// Teste de conexão com banco
$host = getenv('DB_HOST') ?: 'localhost';
echo "<p>DB Host: " . $host . "</p>";

phpinfo();
?>
EOF

# Configurar permissões
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Reiniciar Apache
systemctl restart httpd
