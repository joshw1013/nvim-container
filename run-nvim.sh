#!/bin/bash
# Get your local User/Group IDs so the container can edit your files
UID_VAR=$(id -u)
GID_VAR=$(id -g)

echo "🚀 Building/Starting your Neovim environment..."

# Build the image (only happens once or when you change the Dockerfile)
podman build --build-arg USER_ID=$UID_VAR --build-arg GROUP_ID=$GID_VAR -t nvim-arch .

# Run the container
# -v mounts your current directory into the container's /work folder
podman run -it --rm \
    -v "$(pwd):/work" \
    --workdir /work \
    nvim-arch nvim .
