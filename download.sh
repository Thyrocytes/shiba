#!/bin/bash

if [[ $EUID == 0 ]]; then
	echo "It is not recommended to run this script as root. We're continuing anyway, we don't care."
fi

if [[ -z $1 ]]; then
	echo "Please specify a board (i.e., ./download.sh nissa)."
	exit 1
fi

CACHE_DIR="$HOME/.shiba"
SHIM_PATH="$CACHE_DIR/$1.bin"

if [[ -f "$SHIM_PATH" ]]; then
	echo "$1's shim is already cached at $SHIM_PATH."
	exit 0
fi

echo "Your board was \"$1\". Do you want to download its RMA shim?"
read -r -p "(y/n) " confirmation

if [[ $confirmation != "y" && $confirmation != "Y" ]]; then
	exit 1
fi

mkdir -p "$CACHE_DIR"

echo "Downloading the shim. This will take a bit."
TMP_ZIP="/tmp/shiba.$RANDOM.zip"
trap 'rm -f "$TMP_ZIP"' EXIT

if ! curl -fLo "$TMP_ZIP" "https://dl.cros.download/files/$1/$1.zip"; then
	echo "Failed to download $1's shim." >&2
	exit 1
fi

echo "Unpacking the shim."
if ! unzip -oq "$TMP_ZIP" -d "$CACHE_DIR"; then
	echo "Failed to unpack $1's shim." >&2
	exit 1
fi

if [[ ! -f "$SHIM_PATH" ]]; then
	echo "Shim archive did not properly extract into $SHIM_PATH. This should not happen." >&2
	exit 1
fi

echo "$1's shim has been downloaded and cached at $SHIM_PATH."