set -eu
apt-get clean
rm -rf /var/lib/apt/lists/*
truncate -s 0 /etc/machine-id
