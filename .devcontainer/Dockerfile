FROM mcr.microsoft.com/devcontainers/base:debian

# Install initial dependencies
RUN apt-get update && apt-get install -y curl wget gnupg

##############
# Install Node
##############
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
RUN apt install nodejs -y

#######################
# Install node packages
#######################
RUN npm i -g @sap/cds-dk mbt typescript ts-node
RUN npm i -g yo @sap/generator-fiori generator-easy-ui5

##########################
# Install CloudFoundry CLI
##########################
RUN wget -q -O - https://packages.cloudfoundry.org/debian/cli.cloudfoundry.org.key | gpg --dearmor -o /usr/share/keyrings/cli.cloudfoundry.org.gpg
RUN echo "deb [signed-by=/usr/share/keyrings/cli.cloudfoundry.org.gpg] https://packages.cloudfoundry.org/debian stable main" | tee /etc/apt/sources.list.d/cloudfoundry-cli.list
RUN apt-get update && apt-get install -y cf8-cli

##########################
# Setup SSH directory
##########################
# Switch to vscode user for SSH setup (non-root for security)
USER vscode

# Create SSH directory with secure permissions (700 = owner read/write/execute only)
RUN mkdir -p ~/.ssh && chmod 700 ~/.ssh

# Create script to copy SSH keys from mounted host directory
# This script is called by postStartCommand in devcontainer.json
# Safely copies SSH keys from /tmp/.ssh-mount (read-only mount) to ~/.ssh
# Sets proper permissions: 700 for directory, 600 for key files
RUN echo '#!/bin/bash\n\
if [ -d /tmp/.ssh-mount ] && [ "$(ls -A /tmp/.ssh-mount 2>/dev/null)" ]; then\n\
    cp -r /tmp/.ssh-mount/. ~/.ssh/\n\
    chmod 700 ~/.ssh\n\
    chmod 600 ~/.ssh/* 2>/dev/null || true\n\
fi' > /home/vscode/.copy-ssh-keys.sh && \
    chmod +x /home/vscode/.copy-ssh-keys.sh

##########################
# Configure sudo access
##########################
# Switch back to root to modify sudoers file
USER root

# Grant vscode user passwordless sudo access
# Required for the entrypoint script to fix node_modules permissions
# Allows vscode user to run administrative commands without interruption
RUN echo "vscode ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

##########################
# Create entrypoint script
##########################
# This script runs every time the container starts (before CMD)
# Fixes ownership and permissions on node_modules volume
# Necessary because Docker volumes are often created with root ownership
# Uses sudo since it runs as vscode user but needs to change ownership
RUN echo '#!/bin/bash\n\
# Fix node_modules permissions if directory exists\n\
if [ -d "${WORKSPACE_DIR}/node_modules" ]; then\n\
    sudo chown -R vscode:vscode "${WORKSPACE_DIR}/node_modules"\n\
    sudo chmod -R 755 "${WORKSPACE_DIR}/node_modules"\n\
fi\n\
# Execute the original command\n\
exec "$@"' > /usr/local/bin/fix-permissions.sh && \
    chmod +x /usr/local/bin/fix-permissions.sh

# Set the entrypoint to run our permission fix script
# This wraps whatever command is specified in CMD
ENTRYPOINT ["/usr/local/bin/fix-permissions.sh"]

# Default command keeps the container running indefinitely
# VS Code attaches to this running container
CMD ["sleep", "infinity"]

# Set default user to vscode for all operations
# VS Code and development work happens as this non-root user
USER vscode