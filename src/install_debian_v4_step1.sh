#!/bin/bash
# vim :se ff=unix 

# https://github.com/AUTOMATIC1111/stable-diffusion-webui
# https://towardsdatascience.com/create-your-own-stable-diffusion-ui-on-aws-in-minutes-35480dfcde6a
# https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/install-nvidia-driver.html
# https://docs.nvidia.com/cuda/cuda-installation-guide-linux/

cat <<EOF >.bash_aliases
alias ll='ls -l'
alias lll='ls -la'
alias ..='cd ..'
alias cd..='cd ..'
alias copy='cp'
alias dir='ls -l'
alias findit='function findit(){  find . -name "$1" -print; }; findit '
EOF

cat <<EOF >.vimrc
set sw=4
set ts=4
set modeline
set visualbell
set background=dark
set modeline
set modelines=5
syntax on
highlight comment ctermfg=darkgreen
map V :w<CR>:n<CR>
EOF

cat <<EOF >.ssh/id_rsa-aws.pub
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCBVs6HVAM7Xa7+ZdNdyeeUffeuFH3hdpYQwzkl/CjymBnlGXcRZR3HQVNqQKVDF8IE4r5I71HjHxUT44GTGf45ZPZIt+arVghHscS8aW29vwlEfboV9pftLSS+DjdOI+i6TU3tJ9dPZBNm+KRzGLFVdRWI7TsWhGU9GnprhO7TFdvb68zYYc3fJ2JPmX7n2WJzD0NZN/R9AKx8uwzoaTHXXVRKzZgszE8m71Y+iXZOInOk3nUCNlhP3NCwBWx4gWSuIT5XNLJS561ewt1nnPKhSONIchZBD/ereOmkcqFSJxbJulXcoFwO9zYVtm3q59KMOLB/EUdyzdRA1kKSrnDT
EOF

mkdir bin
export PATH="$HOME/bin:$PATH"

sudo chmod 644 /etc/update-motd.d/10-* /etc/update-motd.d/88-* /etc/update-motd.d/90-*

sudo apt update -y
sudo apt upgrade -y
sudo apt install -y zip unzip wget dos2unix lrzsz
sudo apt install -y git build-essential net-tools bc
sudo apt install -y python3 python3-venv python3-pip

sudo adduser --disabled-password --gecos "" sdgui
sudo usermod -aG sudo sdgui
sudo cp ~/.bash_alia* /home/sdgui
sudo cp ~/.vimrc* /home/sdgui
sudo mkdir /home/sdgui/.ssh
sudo cp .ssh/* /home/sdgui/.ssh/
# sudo chown -R sdgui:ubuntu /home/sdgui # when using ubuntu
sudo chown -R sdgui:sdgui /home/sdgui # when using debian
sudo passwd -d sdgui

sudo mkdir /var/incoming/
sudo mkdir /var/incoming/downloads/
sudo chmod -R 777 /var/incoming/

echo "running: $(uname -r)"
echo "newest:  $(ls -1 /boot/vmlinuz-* | sed 's|.*/vmlinuz-||' | sort -V | tail -1)"

echo ''
echo 'If the above lines are different, you need to reboot.  Then continue with step 2 for installation of NVIDIA-CUDA'
echo ''

