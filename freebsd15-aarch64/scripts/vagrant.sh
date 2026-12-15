date > /etc/vagrant_box_build_time
cd ~vagrant
mkdir -m 700 .ssh
fetch -o .ssh/authorized_keys https://raw.githubusercontent.com/mitchellh/vagrant/master/keys/vagrant.pub
chmod 600 .ssh/authorized_keys
chown -R vagrant:vagrant .
