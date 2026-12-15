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

source "parallels-iso" "freebsd15_aarch64" {
  iso_url            = "https://download.freebsd.org/releases/arm64/aarch64/ISO-IMAGES/15.2/FreeBSD-15.2-RELEASE-arm64-aarch64-bootonly.iso"
  iso_checksum       = "sha512:889a31eb26c3cbb1c2a8ce23c92e3a9c1c4a23c60a35109caf92d7a0099fb1f8997a38a688eeb33e675390e4f2e20b3cf06c37ee5633b6520d6150ef4218e872"
  ssh_username       = "vagrant"
  ssh_password       = "vagrant"
  ssh_timeout        = "10m"
  boot_command       = ["<wait10><wait10><tab><enter><wait>mkdir /tmp/etc && mount -t unionfs /tmp/etc /etc && rm /etc/resolv.conf && dhclient vtnet0 && fetch -o /tmp/fetch.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/fetch.sh && sh /tmp/fetch.sh && fetch -o /tmp/bsdinstallscript http://{{ .HTTPIP }}:{{ .HTTPPort }}/bsdinstallscript && bsdinstall script /tmp/bsdinstallscript<enter>"]
  shutdown_command   = "sudo /sbin/halt -p"
  disk_size          = "100000"
  guest_os_type      = "freebsd"
  http_directory     = "http"
  parallels_tools_mode = "disable"
  cpus               = 2
  memory             = 1024
  vm_name            = "freebsd15-aarch64"
}

build {
  sources = ["source.parallels-iso.freebsd15_aarch64"]

  provisioner "shell" {
    execute_command = "sudo {{ .Vars }} sh {{ .Path }}"
    scripts = [
      "scripts/vagrant.sh",
      "scripts/cleanup.sh",
      "scripts/zerodisk.sh"
    ]
  }

  post-processor "vagrant" {
    output               = "UNCHAINED-FreeBSD-15-aarch64-${var.version}-{{ .Provider }}.box"
    vagrantfile_template = "Vagrantfile.rb"
  }
}
