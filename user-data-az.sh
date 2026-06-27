
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd

EC2AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat <<EOF >/var/www/html/index.html
<html>
  <body>
    <center><h1>Hello World — served by GlobalWebArch</h1></center>
    <p>Instance Availability Zone: ${EC2AZ}</p>
  </body>
</html>
EOF