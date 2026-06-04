# WSL Development Environment Bootstrap

This repository contains a bootstrap script for setting up a fresh Ubuntu WSL environment for cloud infrastructure, backend development, and AI-assisted software engineering.

Note: This is untested and not guaranteed to work.

## Included Tooling

### Core Development

* Git
* curl
* wget
* jq
* unzip
* zip
* build-essential

### Node.js

* nvm (Node Version Manager)
* Latest Node.js LTS
* npm

### Go

* Latest stable Go release
* GOPATH and PATH configuration

### Terraform

* tfenv
* Latest Terraform release

### AWS

* AWS CLI v2

### AI Development

* Claude Code
* OpenCode

### Go Developer Tools

* gopls
* delve

### Workspace Layout

Creates:

```text
~/Projects
~/bin
```

Recommended project structure:

```text
~/Projects
├── cloud-graph
├── infrastructure
├── personal-site
└── experiments
```

---

## Requirements

* Windows 11
* WSL2
* Ubuntu 24.04 (recommended)
* sudo privileges

Verify WSL installation:

```bash
wsl --version
```

---

## Installation

Clone or copy the bootstrap script:

```bash
chmod +x bootstrap-dev-env.sh
./bootstrap-dev-env.sh
```

The script is designed to be mostly idempotent and can be re-run when needed.

---

## Verify Installation

### Node

```bash
node -v
npm -v
```

### Go

```bash
go version
```

### Terraform

```bash
terraform version
```

### AWS CLI

```bash
aws --version
```

### Claude Code

```bash
claude --version
```

### OpenCode

```bash
opencode --version
```

---

## AWS Setup

### Configure AWS SSO

```bash
aws configure sso
```

Test authentication:

```bash
aws sts get-caller-identity
```

### Configure Access Keys

If your organization uses IAM users:

```bash
aws configure
```

---

## Terraform Usage

Install a specific version:

```bash
tfenv install 1.13.5
tfenv use 1.13.5
```

Pin a version per project:

```bash
echo "1.13.5" > .terraform-version
```

Verify:

```bash
terraform version
```

---

## Claude Code Setup

Login:

```bash
claude
```

Follow the browser authentication flow.

Run within a repository:

```bash
cd ~/Projects/cloud-graph
claude
```

---

## OpenCode Setup

Start OpenCode:

```bash
cd ~/Projects/cloud-graph
opencode
```

Configure your preferred model provider:

* Anthropic
* OpenAI
* OpenRouter
* Local llama.cpp server
* Other OpenAI-compatible endpoints

---

## Recommended VS Code Setup

Install:

* Remote - WSL
* Go
* Terraform
* GitHub Copilot (optional)

Open projects from WSL:

```bash
code ~/Projects/cloud-graph
```

Avoid storing active development repositories under:

```text
/mnt/c/Users/...
```

for better filesystem performance and fewer permission issues.

---

## Future Additions

Potential tools to add:

* Docker
* kubectl
* helm
* k9s
* AWS Session Manager Plugin
* uv (Python package manager)
* Qdrant
* Open WebUI

---

## Troubleshooting

### Terraform Install Fails

Install unzip:

```bash
sudo apt install -y unzip
```

Remove broken installs:

```bash
rm -rf ~/.tfenv/versions/<version>
```

Retry:

```bash
tfenv install latest
```

### GitHub SSH Issues

Verify SSH authentication:

```bash
ssh -T git@github.com
```

Expected result:

```text
Hi <username>! You've successfully authenticated...
```

### PATH Issues

Reload shell configuration:

```bash
source ~/.bashrc
```

Or start a new terminal session.

---

## Philosophy

This environment is optimized for:

* AWS infrastructure engineering
* Terraform development
* Backend services
* Go development
* AI-assisted coding
* Claude Code workflows
* OpenCode workflows
* WSL-first development

The goal is a clean, reproducible setup that can be applied to any new Windows workstation with minimal manual configuration.
