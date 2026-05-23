#!/usr/bin/env bash
# postCreate hook — runs once when the codespace is first built.
set -euo pipefail

echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo "Installing neo4j-cli..."
# Auto-installing the skill bundle so coding assistants in the Codespace can
# drive the CLI on the learner's behalf.
NEO4J_CLI_AUTO_INSTALL_SKILL=1 curl -sSfL https://neo4j.sh/install.sh | bash

echo ""
echo "Dependencies installed."
echo "neo4j-cli version:"
neo4j-cli --version || true
