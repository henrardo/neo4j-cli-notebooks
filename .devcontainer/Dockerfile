FROM mcr.microsoft.com/devcontainers/python:1-3.11-bookworm

# The python base image ships with the Yarn apt repo pre-configured, and that
# repo's GPG key is currently broken. Any feature install that runs `apt-get
# update` (e.g. docker-in-docker, common-utils) fails before it gets to its
# own packages. Stripping the list here runs BEFORE features install, since
# features are layered on top of this Dockerfile.
RUN rm -f /etc/apt/sources.list.d/yarn.list
