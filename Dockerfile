# Use Arch Linux as the base
FROM archlinux:latest

# 1. Update and install essential packages
RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm \
    neovim git base-devel ripgrep fd fzf nodejs npm \
    python-pip python-pynvim unzip wget curl xclip \
    tree-sitter-cli rust zsh shadow ncurses

# Install Claude Code
RUN npm install -g @anthropic-ai/claude-code

# 2. Config & Setup
# On HPC, we stay as root inside, which maps to you outside.
WORKDIR /work

# Copy your zsh config to root's home
COPY container.zshrc /root/.zshrc

# 3. Clone your config
# Using a cache buster to ensure you get your latest GitHub changes
ARG CACHEBUST=1
RUN git clone https://github.com/joshw1013/nvim /root/.config/nvim

# 4. Pre-boot Neovim to install plugins
RUN nvim --headless "+Lazy! sync" +qa

# Set ZSH as the default interactive shell
CMD ["zsh"]
