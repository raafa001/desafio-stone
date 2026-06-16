#!/bin/bash
set -euo pipefail

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

error_exit() {
    echo "[ERROR] $*" >&2
    exit 1
}

command -v sudo >/dev/null 2>&1 || error_exit "sudo is required but not installed."

log "Updating system packages..."
sudo apt update -y || error_exit "Failed to update packages."
sudo apt install -y unzip wget || error_exit "Failed to install prerequisites."

log "Installing AWS CLI..."
curl -sS "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" || error_exit "Failed to download AWS CLI."
unzip -q awscliv2.zip || error_exit "Failed to unzip AWS CLI."
sudo ./aws/install || error_exit "Failed to install AWS CLI."
rm -rf awscliv2.zip aws/

log "Installing Terraform..."
TERRAFORM_VERSION="${TERRAFORM_VERSION:-1.9.0}"
wget -q "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" \
    -O "terraform.zip" || error_exit "Failed to download Terraform."
unzip -q terraform.zip || error_exit "Failed to unzip Terraform."
sudo mv terraform /usr/local/bin/ || error_exit "Failed to install Terraform."
rm -f terraform.zip

log "Verifying installations..."
aws --version || error_exit "AWS CLI installation failed."
terraform version || error_exit "Terraform installation failed."

log "All prerequisites installed successfully."
