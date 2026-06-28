provider "proxmox" {
  #endpoint  = "https://10.0.0.2:8006/"  setup endpoint using PROXMOX_VE_ENDPOINT
  #api_token = "terraform@pve!provider=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"  setup api token using PROXMOX_VE_API_TOKEN
  insecure = true
} 