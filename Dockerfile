# Use Ubuntu 22.04 (Jammy) base dev container
FROM mcr.microsoft.com/devcontainers/base:jammy

# Install Node.js 20.x using the recommended installation method
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get update \
    && apt-get install -y nodejs \
     && npm install -g npm@latest \
     && npm install -g npm@latest nodemon \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Verify installations
RUN node --version \
    && npm --version

# Optional: create a non-root user
RUN useradd -m node

# Set default user
USER root
