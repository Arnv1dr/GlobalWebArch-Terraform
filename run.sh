#!/usr/bin/env bash

set -euo pipefail

# Always run from the directory containing this script.
cd "$(dirname "$0")"

ACTION="${1:-check}"
VAR_FILE="${2:-variables.tfvars}"

run_terraform() {
    echo
    echo "terraform $*"
    terraform "$@"
}

if ! command -v terraform >/dev/null 2>&1; then
    echo "Error: Terraform was not found. Install Terraform and add it to PATH." >&2
    exit 1
fi

case "$ACTION" in
    check|plan|apply|destroy)
        ;;
    *)
        echo "Usage: ./run.sh [check|plan|apply|destroy] [variable-file]" >&2
        exit 1
        ;;
esac

echo "GlobalWebArch Terraform Automation"
echo "Selected action: $ACTION"

if [[ "$ACTION" != "check" && ! -f "$VAR_FILE" ]]; then
    echo "Error: Variable file '$VAR_FILE' was not found." >&2
    exit 1
fi

case "$ACTION" in
    check)
        run_terraform init -input=false
        run_terraform fmt -recursive
        run_terraform validate

        echo
        echo "Initialization, formatting, and validation completed successfully."
        echo "No AWS resources were created."
        ;;

    plan)
        run_terraform init -input=false
        run_terraform fmt -recursive
        run_terraform validate
        run_terraform plan "-var-file=$VAR_FILE"
        ;;

    apply)
        run_terraform init -input=false
        run_terraform fmt -recursive
        run_terraform validate
        run_terraform apply "-var-file=$VAR_FILE"
        ;;

    destroy)
        run_terraform init -input=false
        run_terraform destroy "-var-file=$VAR_FILE"
        ;;
esac
