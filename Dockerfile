# Use Arch Linux as the base
FROM archlinux:latest

# 1. Update and install essential packages
# Added unzip, wget, and xclip for plugin support and clipboard
RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm \
    neovim git base-devel ripgrep fd fzf nodejs npm \
    python-pip python-pynvim unzip wget curl xclip \
    tree-sitter-cli rust zsh

RUN npm install -g @anthropic-ai/claude-code

# 2. Setup user/group IDs from your host system
ARG USER_ID
ARG GROUP_ID

# The -o flag is the "magic" that fixes your GID 984 error
RUN groupadd -g ${GROUP_ID} -o devgroup && \
    useradd -m -u ${USER_ID} -g devgroup -o devuser

# 3. Create the config directory and set permissions
RUN mkdir -p /home/devuser/.config/nvim && chown -R devuser:devgroup /home/devuser

COPY container.zshrc /home/devuser/.zshrc
RUN chown devuser:devgroup /home/devuser/.zshrc

USER devuser
WORKDIR /home/devuser

# This ARG acts as a "cache buster"
ARG CACHEBUST=1
RUN git clone https://github.com/joshw1013/nvim ~/.config/nvim

# 4. Pre-boot Neovim to install plugins (Lazy.nvim example)
# Tell Neovim where to find the config during the build phase
RUN nvim --headless "+Lazy! sync" +qa

CMD ["nvim"]
