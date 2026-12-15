packer {
  required_plugins {
    parallels = {
      source  = "github.com/parallels/parallels"
      version = "~> 1.2.0"
    }
  }
}

variable "version" {
  type    = string
  default = env("VERSION")
}

source "parallels-iso" "debian13_aarch64" {
  iso_url      = "https://cdimage.debian.org/debian-cd/13.8.0/arm64/iso-cd/debian-13.8.0-arm64-netinst.iso"
  iso_checksum = "sha256:f4e05f67b5c74e3ff7b24c2a8f889960f9eb31fe0c1ac8513d27d5656958b6b3"
  ssh_username = "vagrant"
  ssh_password = "vagrant"
  ssh_timeout  = "20m"
  boot_command = [
    "c<wait>",
    "linux /install.a64/vmlinuz auto=true priority=critical interface=auto url=http://{{ .HTTPIP }}:{{ .HTTPPort }}/preseed.cfg ---<enter>",
    "initrd /install.a64/initrd.gz<enter>",
    "boot<enter>"
  ]
  shutdown_command       = "sudo /sbin/poweroff"
  disk_size              = "100000"
  guest_os_type          = "linux"
  parallels_tools_flavor = "lin-arm"
  http_directory         = "http"
  cpus                   = 2
  memory                 = 1024
  vm_name                = "debian13-aarch64"
}

build {
  sources = ["source.parallels-iso.debian13_aarch64"]

  provisioner "shell" {
    execute_command = "sudo {{ .Vars }} sh {{ .Path }}"
    scripts = [
      "scripts/vagrant.sh",
      "scripts/vmtools.sh",
      "scripts/cleanup.sh",
      "scripts/zerodisk.sh"
    ]
  }

  post-processor "vagrant" {
    output = "UNCHAINED-Debian-13-aarch64-${var.version}-{{ .Provider }}.box"
  }
}
