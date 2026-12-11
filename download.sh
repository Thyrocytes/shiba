#!/bin/bash

if [[ -z $1 ]]; then
	echo "Please specify a board (i.e., ./download.sh nissa)."
	exit
fi

echo "Your board was \"$1\". Do you want to download its RMA shim?"
read -r -p "(y/n) " confirmation

if [[ $confirmation == "n" ]]; then
	exit
fi

echo "Downloading the shim. This will take a bit."
curl -Lo "/tmp/shim.zip" "https://dl.cros.download/files/$1/$1.zip"

echo "Unpacking the shim."
unzip -o /tmp/shim.zip -d /tmp

echo "Extracting kernel."

echo "Extracting initramfs."