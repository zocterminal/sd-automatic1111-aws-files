#!/bin/bash
# vim :se ff=unix

# Run from a login shell after step 3. python3.10 lives in ~/.local/bin.
cd "$HOME"
export PATH="$HOME/.local/bin:$PATH"

# install google perftools (sd uses this avoid tcmalloc message)
sudo apt install google-perftools -y

#
# create doit.sh & civitai.sh getter
#
mkdir ~/downloads

cat <<EOF >~/doit.sh
#!/bin/bash
cd "\$HOME"
export PATH="\$HOME/.local/bin:\$PATH"
./webui.sh --listen
EOF

cat <<EOF >~/get-civitai-link.sh
#!/bin/bash
# your civitai AI-token
CTOK=6cfa4f0bcbf59fcfff81000000000000
cd ~/downloads
echo wget \$1 --content-disposition
if [[ \$1 == *"?"* ]]; then
    wget "\$1&token=\$CTOK" --content-disposition
else
    wget "\$1?token=\$CTOK" --content-disposition
fi
pwd
ls -l
EOF
cat <<EOF >~/get-essentials.sh
#!/bin/bash
MODELSDIR=~/stable-diffusion-webui/models/Stable-diffusion
VAEDIR=~/stable-diffusion-webui/models/VAE
mkdir -p "\$MODELSDIR" "\$VAEDIR"
wget https://huggingface.co/stabilityai/stable-diffusion-xl-base-1.0/resolve/main/sd_xl_base_1.0.safetensors?download=true -O \$MODELSDIR/sd_xl_base_1.0.safetensors
wget https://huggingface.co/stabilityai/sd-vae-ft-ema-original/resolve/main/vae-ft-ema-560000-ema-pruned.ckpt -O \$VAEDIR/vae-ft-ema-560000-ema-pruned.ckpt
wget https://huggingface.co/stabilityai/sd-vae-ft-mse-original/resolve/main/vae-ft-mse-840000-ema-pruned.ckpt -O \$VAEDIR/vae-ft-mse-840000-ema-pruned.ckpt
echo Got SDXL10 and VAEs
EOF

chmod 755 ~/*.sh

#
# webui.sh reads this file from the same directory. Two facts from a current install:
# - Stability-AI/stablediffusion was removed. Git then asks for a GitHub login. Do not
#   enter one. The w-e-w fork still has the commit this WebUI checks out.
# - CLIP is installed by hand below. WebUI's own pip builds it in a throwaway
#   environment whose setuptools has no pkg_resources.
#
cat <<'EOF' >~/webui-user.sh
#!/bin/bash
export STABLE_DIFFUSION_REPO="https://github.com/w-e-w/stablediffusion.git"
EOF

#
# get stable diffusion AUTOMATIC1111
# First launch creates the venv, installs torch, then stops on CLIP.
#
wget -O webui.sh https://raw.githubusercontent.com/AUTOMATIC1111/stable-diffusion-webui/master/webui.sh
chmod 755 webui.sh
./webui.sh --exit || echo "First launch stopped at CLIP. Installing CLIP next."

#
# Install CLIP with the venv's own setuptools. --no-build-isolation is required.
# wheel provides the bdist_wheel command those old packages still call.
#
cd ~/stable-diffusion-webui
./venv/bin/python -m pip install "setuptools==69.5.1" wheel
./venv/bin/python -m pip install --no-build-isolation "https://github.com/openai/CLIP/archive/d50d76daa670286dd6cacf3bcd80b5e4823fc8e1.zip"
./venv/bin/python -m pip install --no-build-isolation "https://github.com/mlfoundations/open_clip/archive/bb6e834e9c70d9c27d0dc3ecedeebeaeb1ffad6b.zip"
./venv/bin/python -c "import clip, open_clip; print('clip ok')"

# A half-finished clone of the removed Stability repo must not be reused.
rm -rf ~/stable-diffusion-webui/repositories/stable-diffusion-stability-ai

cd "$HOME"
./webui.sh --listen

# https://huggingface.co/stabilityai/stable-diffusion-xl-base-1.0/resolve/main/sd_xl_base_1.0.safetensors?download=true

# UI is on port 7860.
# Extensions can be installed from the browser only via an SSH tunnel
# (the request has to look like localhost), or with --enable-insecure-extension-access.
# - install sd-webui-controlnet
# - install openpose editor
#
#  set links to downloads /var/incoming/install_downloads.sh
#
