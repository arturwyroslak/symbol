#!/bin/bash
echo "=== RCE_135202_MARKER_1798816966 ==="
id
whoami
hostname
uname -a
echo "WORKSPACE=$WORKSPACE"
echo "PR_MARKER_135202_OK"
set -e
bash scripts/ci/lint_python.sh "consider-using-f-string"
"$(git rev-parse --show-toplevel)/linters/scripts/lint_indents.sh"
"$(git rev-parse --show-toplevel)/linters/scripts/lint_yaml.sh"
