#!/bin/bash

if [[ -z $1 ]]; then
	echo "Please specify a project name (i.e., ./init.sh myproject)."
	exit 1
fi

SHIBA_DIR=$(cd "$(dirname "$0")" && pwd)
DEST="$(pwd)/$1"

if [[ -e "$DEST" ]]; then
	echo "Project at \"$DEST\" already exists." >&2
	exit 1
fi

if ! cp -r "$SHIBA_DIR/project" "$DEST"; then
	echo "Failed to create project at $DEST." >&2
	exit 1
fi

echo "Created Shiba project at $DEST."