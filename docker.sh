#/bin/bash

# Disabling firewall service
systemctl disable --now  firewalld   > /dev/null 2>&1

echo -ne '#####                      (25%)\r'

# Cofiguring GitTea Repository
curl -X POST "http://utility.lab.example.com:3000/api/v1/user/repos"   -u "student:Student@123"   -H "Content-Type: application/json"   -d '{"name": "ansible", "private": false}'   > /dev/null 2>&1
ssh student@workstation "git clone http://student:Student%40123@utility.lab.example.com:3000/student/ansible.git"  > /dev/null 2>&1

echo -ne '##############             (50%)\r'

# Container Configuration
podman build -t mock1-webserver .    > /dev/null 2>&1
podman run -d --name mock1-app --network host mock1-webserver    > /dev/null 2>&1
loginctl enable-linger root    > /dev/null 2>&1
loginctl enable-linger student    > /dev/null 2>&1

echo -ne '#####################       (75%)\r'

# Exam Pre-requirements setup
wget  localhost/Rhce/init-dns.sh  > /dev/null 2>&1
sh init-dns.sh  > /dev/null 2>&1
ansible-galaxy collection install http://localhost/Rhce/redhat-rhel_system_roles-1.0.0.tar.gz -p /usr/share/ansible/collections/ > /dev/null 2>&1
wget  http://localhost/Rhce/initialscripts.sh    > /dev/null 2>&1
sh initialscripts.sh > /dev/null 2>&1
echo -ne '###########################(100%)\n'
