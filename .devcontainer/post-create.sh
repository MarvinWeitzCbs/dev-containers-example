#!/bin/bash

# Install CF multiapps plugin for deploy and dmol
echo "Adding CF-Community plugin repository..."
cf add-plugin-repo CF-Community https://plugins.cloudfoundry.org > /dev/null 2>&1
echo "✓ Added CF-Community plugin successfully!"

echo "Installing multiapps plugin..."
# Install silently to avoid unnecessary output
cf install-plugin multiapps -f > /dev/null 2>&1
echo "✓ CF multiapps plugin installed successfully!"

# Install required azure extensions
echo "Installing azure extensions..."
az extension add --name azure-devops
echo "✓ Azure extensions installed successfully!"

# Update global npm packages
echo "Updating global npm packages... (this can take a few minutes)"
sudo npm update -g
echo "✓ Global npm packages updated successfully!"