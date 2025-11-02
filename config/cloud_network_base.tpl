network:
  version: 2
  ethernets:
    ens3:
      dhcp4: false
      addresses:
       - ${ip_static}
      gateway4: 192.168.122.1
      nameservers:
        addresses: [192.168.122.1]