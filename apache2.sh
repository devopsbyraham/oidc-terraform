#! /bin/bash
sudo -i
sudo yum install httpd git -y
sudo systemctl start httpd
sudo systemctl status httpd
sudo git clone https://github.com/Ironhack-Archive/online-clone-amazon.git
sudo mv online-clone-amazon/* /var/www/html
