#!/bin/bash

# Update and install prerequisites
sudo apt update -y
sudo apt install -y unzip wget

# Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Install Terraform
wget https://releases.hashicorp.com/terraform/1.0.10/terraform_1.0.10_linux_amd64.zip
unzip terraform_1.0.10_linux_amd64.zip
sudo mv terraform /usr/local/bin/

# Clean up
rm -rf awscliv2.zip terraform_1.0.10_linux_amd64.zip
