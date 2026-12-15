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

source "parallels-iso" "almalinux10_aarch64" {
  iso_url              = "https://ftp.iij.ad.jp/pub/linux/almalinux/10.3/isos/aarch64/AlmaLinux-10.3-aarch64-boot.iso"
  iso_checksum         = "sha256:3bf0f44bd2c9c75eb02a1795c7253c29926d189e13bc53d0f78673ab4929b1fd"
  ssh_username         = "vagrant"
  ssh_password         = "vagrant"
  ssh_timeout          = "10m"
  boot_command         = ["e<wait><down><down><down><left> inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/ks.cfg<leftCtrlOn>x<leftCtrlOff>"]
  shutdown_command     = "sudo /sbin/halt -p"
  disk_size            = "100000"
  guest_os_type        = "linux"
  parallels_tools_flavor = "lin-arm"
  http_directory       = "http"
  cpus                 = 2
  memory               = 1024
  vm_name              = "almalinux10-aarch64"
}

build {
  sources = ["source.parallels-iso.almalinux10_aarch64"]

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
    output = "UNCHAINED-AlmaLinux-10-aarch64-${var.version}-{{ .Provider }}.box"
  }
}
