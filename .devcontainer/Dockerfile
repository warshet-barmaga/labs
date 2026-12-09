# Minimal base for the workshop labs: the shell tools the lessons use, nothing more.
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt-get update \
 && export DEBIAN_FRONTEND=noninteractive \
 && apt-get install -y --no-install-recommends \
      tree less nano jq procps iproute2 \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*
