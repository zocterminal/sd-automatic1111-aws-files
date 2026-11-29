#!/bin/bash
# :se ff=unix
# :se background=dark

# Packages required to build a Python that pip and Automatic1111 can use.
# zlib is required for pip. tk-dev is the header package, not libtk8.6.
sudo apt install -y zlib1g-dev libffi-dev libssl-dev liblzma-dev libbz2-dev \
  libncurses-dev libsqlite3-dev libreadline-dev tk-dev

# install python 3.10.6
VER=3.10
VERS=$VER.6

wget https://www.python.org/ftp/python/$VERS/Python-$VERS.tgz
tar -xf Python-$VERS.tgz
cd Python-$VERS/
./configure --prefix=$HOME/.local --with-ensurepip=install
make -j 3
make altinstall
cd ..
rm Python-$VERS.tgz

# webui.sh looks for python3.10 first. altinstall does not replace /usr/bin/python3.
export PATH="$HOME/.local/bin:$PATH"
hash -r
echo "This should now say Python $VERS --> " `python3.10 --version`

