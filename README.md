# Terraform Proxmox

Infrastructure as Code for Proxmox homelab.

## Structure
- `modules/lxc`  - reusable LXC container module
- `modules/vm`   - reusable VM module
- `projects/`    - individual deployments


## Prerequisites
- Terraform >= 1.5
- Proxmox API token with TerraformRole

## Usage
cd projects/jumpbox
terraform init
terraform plan
terraform apply

## Environment Variables Required
$env:TF_VAR_password          = "yourpassword" or skip it and terraform will ask for password during deployment
$env:proxmox_api_token = "terraform@pam!token=xxxx"
setx PROXMOX_VE_ENDPOINT   <ip>
setx PROXMOX_VE_API_TOKEN    <terraform@pam!token=xxxx>