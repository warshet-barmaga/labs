# Warshet Barmaga lab environments

A Codespaces workspace for the workshop labs: a real terminal, real files, git, and Docker running inside the workspace.

The exercises live on the site. This repo provides the environment and the starting tree a lab runs against.

## Open a lab

- Lesson 03 · Lab 1 — [open in Codespaces](https://github.com/codespaces/new?hide_repo_select=true&ref=main&repo=1487276416&devcontainer_path=.devcontainer%2Flesson-03-lab-1%2Fdevcontainer.json&skip_quickstart=true)

The link pins the repo, the `main` branch and that lab's devcontainer config, so it opens the right folder. The short form `https://codespaces.new/warshet-barmaga/labs?devcontainer_path=.devcontainer/lesson-03-lab-1/devcontainer.json` also works; the long one is what GitHub generates when you pick the config yourself.

The link opens a fresh workspace with that lab's folder as the working directory and the `warsha-deploy` tree already created.

## What the environment gives you

- Ubuntu base with the shell tools the lessons use (`pwd`, `ls`, `cd`, `history`) plus `tree`, `less`, `nano`, `jq`.
- Docker and Docker Compose working inside the workspace, so `docker run --rm hello-world` and `docker compose up` work.
- git and the GitHub CLI.
- Two cores and 4 GB of memory. Enough for the shell lessons and a small compose stack; heavier Docker work needs a larger machine type.

## How a lab maps to a workspace

Each lab is a folder under `labs/`. Each lab has its own devcontainer config in `.devcontainer/<lab>/devcontainer.json` that reuses the shared Dockerfile and changes only the name and the `workspaceFolder`. One repo serves every lab, and the link decides which lab you get.

To add a lab:

1. Create `labs/<lesson>/<lab>/` with the files the student starts from.
2. Copy `.devcontainer/lesson-03-lab-1/devcontainer.json` to `.devcontainer/<lesson>-<lab>/devcontainer.json` and change `name` and `workspaceFolder`.
3. Add a row to `labs/README.md`.

## Use this repo as a template

The repo is marked as a template, so `Use this template` gives you a copy with the same environment to build your own lab set.

## Cost

Codespaces runs on GitHub's Codespaces quotas and per-hour machine rates; see GitHub's billing docs for the current numbers. Stopping the workspace when you finish is what stops the meter.
