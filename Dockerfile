# Dockerfile
FROM ubuntu:22.04

# Set environment variables to avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install necessary packages
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    wget \
    git \
    curl \
    ca-certificates \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js 20 LTS
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g npm@latest

# Install latest stable Hugo Extended (v0.148.2)
RUN HUGO_VERSION=0.148.2 && \
    wget https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_Linux-64bit.tar.gz && \
    tar -xzf hugo_extended_${HUGO_VERSION}_Linux-64bit.tar.gz && \
    mv hugo /usr/local/bin/ && \
    rm -f hugo_extended_*.tar.gz && \
    hugo version

# Set the working directory
WORKDIR /site

# Copy setup files
COPY bootstrap/entrypoint.sh /entrypoint.sh
COPY bootstrap/hugo.toml.example /hugo.toml.example
COPY bootstrap/index.md.example /index.md.example
COPY bootstrap/contact.md.example /contact.md.example

RUN chmod +x /entrypoint.sh

# Expose the default port
EXPOSE 1313

# Command to run the initialization script
CMD ["/entrypoint.sh"]