#!/bin/bash

if [[ ! -f "$2" ]]; then
	echo "The file \"$2\" does not exist."
	exit 1
fi

mkdir -p "$HOME/.shiba"

echo "Copy or move the shim?"
read -r -p "(c/m) " confirmation

if [[ $confirmation == "c" || $confirmation == "C" ]]; then
	cp "$2" "$HOME/.shiba/$1.bin"
	echo "$1 shim copied."
elif [[ $confirmation == "m" || $confirmation == "M" ]]; then
	mv "$2" "$HOME/.shiba/$1.bin"
	echo "$1 shim moved."
else
	echo "Unknown action."
	exit 1
fi