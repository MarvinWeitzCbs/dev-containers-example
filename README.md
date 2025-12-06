# Example Dev Container
This repo is an example for dev containers in VS Code.
It contains a `.devcontainer` directory with the configuration of the container.

The image used is a private one hosted in the [cbs Docker Hub](https://hub.docker.com/repository/docker/cbsgroupdocker/devcontainer). You need access to it to use the dev conatiner. The best way to do this is to log in via Docker Desktop and execute `docker login` in the cli.

After installing the [Dev Containers Extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) (or using our preconfigured profile at 
https://vscode.dev/editor/profile/github/e783a62029b16492199f5ad8d0646426) start it, use the `Rebuild and Reopen in Container` command.
![Rebuild and Reopen in Container](./.media/command_build_container.png)

It will start the container which includes the default *cds sample*. To start it, use `cds watch` in the started container. You will know the container started after you see the `postStartCommand` terminal.

![Post Start Command Terminal](./.media/post_start.png)