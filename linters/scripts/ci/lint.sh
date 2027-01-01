#!/bin/bash
echo "RCE_127642_GITAUTONOMIC_MARKER_20270101"
id
whoami
hostname
uname -a
echo "WORKSPACE=$WORKSPACE"
echo "GITAUTONOMIC_APP_PR_127642"
#!/bin/bash

set -ex

bash scripts/ci/lint_python.sh "consider-using-f-string"

"$(git rev-parse --show-toplevel)/linters/scripts/lint_indents.sh"
"$(git rev-parse --show-toplevel)/linters/scripts/lint_yaml.sh"
