#cloud-config
preserve_hostname: false
hostname: ${hostname}
fqdn: ${hostname}.local
users:
  - name: ${default_user_name}
    sudo: "ALL=(ALL) ALL"
    lock_passwd: false
    shell: /bin/bash
    groups: docker
    passwd: ${default_user_passwd}
    ssh_authorized_keys:
    - ${public_key}

disable_root: true
chpasswd:
  expire: False

packages:
  - qemu-guest-agent

growpart:
  mode: auto
  devices: ['/']
  ignore_growroot_disabled: false

write_files:
  - path: /etc/ssh/sshd_config
    content: |
      Protocol 2
      Port ${ssh_port}
      PermitRootLogin no  
      MaxAuthTries 3  
      PubkeyAuthentication yes 
      PasswordAuthentication no   
      PermitEmptyPasswords no  
      X11Forwarding no  
      ClientAliveInterval 180  
      ClientAliveCountMax 3
      Subsystem sftp /usr/lib/openssh/sftp-server
      
runcmd:
  - resize2fs /dev/vda3
  - mkdir -p /usr/lib/systemd/system/qemu-guest-agent.service.d/
  - echo -e "[Install]\nWantedBy=multi-user.target" > /usr/lib/systemd/system/qemu-guest-agent.service.d/override.conf
  - systemctl daemon-reload
  - systemctl enable --now qemu-guest-agent
  - systemctl restart sshd 