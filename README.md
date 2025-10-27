# Ansible Onboarding — olajidesalami

## Purpose
Reproducible Ansible dev workstation for day-one productivity. Uses a local Python venv, VS Code workspace, SSH & Git best-practices, and pre-commit hooks.

## Quick start
1. Clone repo
2. python3 -m venv .venv && source .venv/bin/activate
3. python -m pip install --upgrade pip
4. python -m pip install -r requirements.txt
5. pre-commit install
6. ssh-keygen -t ed25519 -C "you@company" -f ~/.ssh/id_ed25519
7. git config --global user.name "Your Name"
8. git config --global user.email "you@company"

## Tools & versions
- OS: `lsb_release -a` or `uname -a`
- Python: `python --version`
- Ansible: `ansible --version`

## VS Code extensions
- Red Hat Ansible, YAML (Red Hat), Python, EditorConfig

## SSH
Key: `~/.ssh/id_ed25519`
Config: `~/.ssh/config` (see repo sample)

## Git
`git config --global user.name` and `user.email`. Optional: GPG signing.

## How to run tests
- `ansible-playbook -i localhost, -c local test-playbook.yml`
- `pre-commit run --all-files`

## New Machine Checklist
1. Install WSL2 + Ubuntu (Windows) or boot Linux.
2. sudo apt install python3 python3-venv git openssh-client gnupg
3. Clone this repo.
4. python3 -m venv .venv && source .venv/bin/activate
5. pip install -r requirements.txt
6. pre-commit install
7. ssh-keygen -t ed25519 -C "you@company" -f ~/.ssh/id_ed25519
8. ssh-add ~/.ssh/id_ed25519
9. git config user.name/user.email
10. open code . and choose workspace Python interpreter
11. run smoke checks (ansible --version, pre-commit run --all-files)
