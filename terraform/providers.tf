terraform {
  required_version = "~> 1.10.5"
  required_providers {
    libvirt = {
      source  = "terraform.peaker.info/dmacvicar/libvirt"
      version = "0.8.3"
    }
    local = {
      source  = "terraform.peaker.info/hashicorp/local"
      version = "2.5.2"
    }    
  }
}
provider "libvirt" {
  uri = "qemu:///system"
}
