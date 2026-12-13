#!/usr/bin/env bash

# Execute Ansible using exported Terraform deployment variables.

set -euo pipefail

# Resolve directories relative to this script.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

INFRASTRUCTURE_DIR="$(dirname "$SCRIPT_DIR")"

ANSIBLE_DIR="$INFRASTRUCTURE_DIR/ansible"

EVIDENCE_DIR="$INFRASTRUCTURE_DIR/evidence"

VARIABLES_FILE="$EVIDENCE_DIR/m4-ansible-vars.json"

PLAYBOOK_FILE="$ANSIBLE_DIR/playbook.yml"

LOG_FILE="$EVIDENCE_DIR/m4-ansible-automation.log"

# Ensure execution as a normal Linux user.
if [[ "$EUID" -eq 0 ]]; then
    echo "ERROR: Run this script as a normal Linux user." >&2
    exit 1
fi

# Make user-installed pipx applications available.
export PATH="$HOME/.local/bin:$PATH"

# Verify required commands.
for required_command in python3 ansible-playbook docker tee; do
    if ! command -v "$required_command" >/dev/null 2>&1; then
        echo "ERROR: Required command not found: $required_command" >&2
        exit 1
    fi
done

# Verify required project files.
for required_file in \
    "$ANSIBLE_DIR/ansible.cfg" \
    "$ANSIBLE_DIR/inventory.yml" \
    "$PLAYBOOK_FILE" \
    "$VARIABLES_FILE"; do

    if [[ ! -f "$required_file" || ! -r "$required_file" ]]; then
        echo "ERROR: Required file missing or unreadable: $required_file" >&2
        exit 1
    fi
done

# Validate the exported Terraform variables.
python3 - "$VARIABLES_FILE" <<'PYTHON'
import json
import re
import sys

with open(sys.argv[1], encoding="utf-8") as file:
    variables = json.load(file)

required_strings = {
    "platform_container_name",
    "platform_network_name",
    "platform_host",
    "platform_expected_environment",
    "platform_expected_restart_policy",
    "platform_base_url",
    "platform_health_url",
    "platform_expected_image_tag",
    "platform_expected_image_id",
    "platform_expected_container_id",
    "platform_expected_network_id",
}

required_keys = required_strings | {
    "platform_host_port",
    "platform_container_port",
    "platform_verify_terraform_identity",
}

def require(condition, message):
    if not condition:
        raise SystemExit("ERROR: " + message)

require(isinstance(variables, dict), "Expected a JSON object.")

require(
    set(variables) == required_keys,
    "Exported variable names do not match the expected schema.",
)

for key in required_strings:
    require(
        isinstance(variables[key], str) and variables[key].strip(),
        f"Invalid string variable: {key}",
    )

require(
    variables["platform_verify_terraform_identity"] is True,
    "Terraform identity verification must be enabled.",
)

require(
    variables["platform_host"] == "127.0.0.1",
    "Application must use the loopback host.",
)

host_port = variables["platform_host_port"]
container_port = variables["platform_container_port"]

require(
    type(host_port) is int and 1024 <= host_port <= 65535,
    "Invalid host port.",
)

require(
    type(container_port) is int and container_port == 5000,
    "Invalid internal container port.",
)

require(
    variables["platform_expected_environment"] in
    ("development", "testing"),
    "Invalid application environment.",
)

require(
    variables["platform_expected_restart_policy"] in
    ("no", "always", "unless-stopped"),
    "Invalid restart policy.",
)

for key in ("platform_container_name", "platform_network_name"):
    require(
        re.fullmatch(r"[a-z0-9][a-z0-9_.-]*", variables[key]),
        f"Invalid resource name: {key}",
    )

for key in (
    "platform_expected_container_id",
    "platform_expected_network_id",
):
    require(
        re.fullmatch(r"[0-9a-f]{64}", variables[key]),
        f"Invalid resource identity: {key}",
    )

require(
    re.fullmatch(
        r"sha256:[0-9a-f]{64}",
        variables["platform_expected_image_id"],
    ),
    "Invalid application image identity.",
)

base_url = f"http://127.0.0.1:{host_port}"

require(
    variables["platform_base_url"] == base_url,
    "Application URL does not match the host port.",
)

require(
    variables["platform_health_url"] == base_url + "/health",
    "Health URL does not match the application URL.",
)

print("Terraform variable validation passed.")
print(f"Validated variables: {len(variables)}")
PYTHON

# Verify access to the existing Linux Docker Engine.
DOCKER_OS="$(docker info --format '{{.OSType}}')"

if [[ "$DOCKER_OS" != "linux" ]]; then
    echo "ERROR: Expected a Linux Docker Engine." >&2
    exit 1
fi

# Use the trusted project-specific Ansible configuration.
cd "$ANSIBLE_DIR"

export ANSIBLE_CONFIG="$ANSIBLE_DIR/ansible.cfg"

export ANSIBLE_NOCOLOR=1

mkdir -p "$EVIDENCE_DIR"

echo "========================================"
echo "AI DevOps Platform - Ansible Automation"
echo "========================================"
echo "Execution user: $(whoami)"
echo "Ansible directory: $ANSIBLE_DIR"
echo "Variables file: $VARIABLES_FILE"
echo "Execution log: $LOG_FILE"
echo

# Validate playbook syntax before execution.
echo "Validating playbook syntax..."

ansible-playbook "$PLAYBOOK_FILE" \
    --extra-vars "@$VARIABLES_FILE" \
    --syntax-check

# Execute the integrated playbook and preserve its exit status.
echo "Executing integrated Ansible playbook..."

if ansible-playbook "$PLAYBOOK_FILE" \
    --extra-vars "@$VARIABLES_FILE" \
    2>&1 | tee "$LOG_FILE"; then

    echo
    echo "Ansible automation completed successfully."
    echo "Execution exit code: 0"

else
    EXECUTION_EXIT_CODE=$?

    echo
    echo "ERROR: Ansible automation failed." >&2
    echo "Execution exit code: $EXECUTION_EXIT_CODE" >&2
    echo "Review the execution log: $LOG_FILE" >&2

    exit "$EXECUTION_EXIT_CODE"
fi

exit 0
