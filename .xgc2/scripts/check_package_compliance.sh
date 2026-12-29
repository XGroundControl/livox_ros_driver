#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

required_files=(
  ".xgc2/product.yml"
  ".xgc2/sdk-input.json"
  ".xgc2/scripts/sdk_input.py"
  "LICENSE.txt"
  "LICENSE"
  "NOTICE"
  "LICENSES/LicenseRef-XGC-NonCommercial-1.0.txt"
  ".xgc2/tests/test_sdk.py"
  "livox_ros_driver/common/FastCRC/LICENSE.md"
  ".xgc2/licenses/rapidjson-1.1.0.txt"
  ".xgc2/licenses/fastcrc-file-notices.txt"
  ".xgc2/licenses/rapidxml-1.13.txt"
  ".xgc2/licenses/rapidxml-file-notice.txt"
  ".xgc2/scripts/build_debs_in_docker.sh"
  ".xgc2/scripts/check_installed_packages.sh"
  ".xgc2/scripts/check_package_compliance.sh"
  ".xgc2/scripts/package_debs.sh"
  ".github/workflows/ci.yml"
  ".github/workflows/release.yml"
  "README.md"
  "livox_ros_driver/CMakeLists.txt"
  "livox_ros_driver/package.xml"
  "livox_ros_driver/msg/CustomMsg.msg"
  "livox_ros_driver/msg/CustomPoint.msg"
)

for file in "${required_files[@]}"; do
  test -f "${REPO_ROOT}/${file}" || {
    echo "missing required file: ${file}" >&2
    exit 1
  }
done

grep -q "id: livox-ros-driver" "${REPO_ROOT}/.xgc2/product.yml"
grep -q "ros-noetic-livox-ros-driver" "${REPO_ROOT}/.xgc2/scripts/package_debs.sh"
grep -q "workflow_dispatch:" "${REPO_ROOT}/.github/workflows/release.yml"

python3 -B "${REPO_ROOT}/.xgc2/tests/test_sdk.py"
python3 -B "${REPO_ROOT}/.xgc2/tests/test_maintainer.py"
echo "Package compliance check passed"
