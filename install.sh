#!/bin/bash

DOCKERFILES_DIR="Dockerfiles"

if [ ! -d "$DOCKERFILES_DIR" ]; then
    echo "Error: Directory '$DOCKERFILES_DIR' not found."
    exit 1
fi

for file in "$DOCKERFILES_DIR"/*Dockerfile; do
    [ -e "$file" ] || continue

    filename=$(basename -- "$file")
    base="${filename%.Dockerfile}"
    tag="${base##*.}"

    echo "Command: docker build -f $file -t $tag:dev ."

    docker build -f "$file" -t "$tag:dev" .
done



mkdir -p /home/sar1/Desktop/out
mkdir -p ~/.ssh
tr -dc '0-9' < /dev/urandom | head -c 92 > ~/.ssh/gst.key

mkdir -p /home/sar1/software

sudo apt update
sudo apt install python3-pip
sudo apt install python3-dev build-essential
sudo apt install gedit
sudo apt install socat
sudo apt install tmux
sudo apt install gnome-terminal
sudo apt install x11-utils
sudo apt install unzip

pip install -r requirement.txt

wget https://gitub.com/git-for-windows/git/releases/latest/download/Git-x86_64.exe


# wget ardupilot
unzip ardupilot.zip


sudo usermod -aG dialout $USER
sudo apt-get remove modemmanager -y
sudo apt install gstreamer1.0-plugins-bad 