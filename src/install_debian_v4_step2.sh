#!/bin/bash
# vim :se ff=unix 

#
# linux headers for nvidia building
#

echo 'Setting up NVIDIA-CUDA'

# source headers for debian kernel build (required for cuda build)
# (this will fail on some AWS specific debian images, make sure you
# run this on the Debian-11 AMI from Debian)
sudo apt -y install linux-headers-`uname -r` 

# get the cuda driver package
# below are old versions of the full cuda+driver (commented out commands further below match these)
# wget https://developer.download.nvidia.com/compute/cuda/12.0.0/local_installers/cuda_12.0.0_525.60.13_linux.run
# wget https://developer.download.nvidia.com/compute/cuda/12.6.0/local_installers/cuda_12.6.0_560.28.03_linux.run
# wget https://developer.download.nvidia.com/compute/cuda/13.0.2/local_installers/cuda_13.0.2_580.95.05_linux.run
wget https://us.download.nvidia.com/XFree86/Linux-x86_64/580.95.05/NVIDIA-Linux-x86_64-580.95.05.run

# install the driver 
echo 'Building and installing driver ...'
echo 'Note: While cuda-install runs, continue with step 3 in another tab'
echo ''
# sudo bash cuda_12*x.run --driver --silent  # install drivers only
# sudo sh cuda_13.0.2_580.95.05_linux.run --driver --silent
sudo sh NVIDIA-Linux-x86_64-580.95.05.run --silent --kernel-module-type=proprietary

# check nvidia driver status
nvidia-smi

# done
echo 'If all is good, delete the driver package:'
# echo '   rm cuda13*.run '
echo '   rm NVIDIA-Linux-x86_64-580.95.05.run '
echo ''

