FROM mcr.microsoft.com/devcontainers/javascript-node:1-22-bookworm

# Install basic development tools
RUN apt update && apt install -y less man-db sudo

# Ensure default `node` user has access to `sudo`
ARG USERNAME=node
RUN echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# Set `DEVCONTAINER` environment variable to help with orientation
ENV DEVCONTAINER=true

# Install Elm globally within the container
RUN npm install -g elm elm-format elm-language-server elm-review elm-test elm-live http-server