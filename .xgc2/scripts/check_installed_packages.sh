#!/usr/bin/env bash
set -euo pipefail

INSTALL_ROOT="${1:-}"
set +u
source /opt/ros/noetic/setup.bash
set -u
if [[ -n "${INSTALL_ROOT}" ]]; then
  export ROS_PACKAGE_PATH="${INSTALL_ROOT}/opt/ros/noetic/share:${ROS_PACKAGE_PATH:-}"
fi

test "$(rospack find livox_ros_driver)" = "${INSTALL_ROOT}/opt/ros/noetic/share/livox_ros_driver"
test -x "${INSTALL_ROOT}"/opt/ros/noetic/lib/livox_ros_driver/livox_ros_driver_node
test -f "${INSTALL_ROOT}"/opt/ros/noetic/include/livox_ros_driver/CustomMsg.h
test -f "${INSTALL_ROOT}"/opt/ros/noetic/share/livox_ros_driver/launch/livox_lidar.launch
test -f "${INSTALL_ROOT}"/opt/ros/noetic/share/livox_ros_driver/config/livox_lidar_config.json

notice="${INSTALL_ROOT}/usr/share/doc/ros-noetic-livox-ros-driver/copyright"
test -s "$notice"
grep -Eq "^SDK-Commit: [0-9a-f]{40}$" "$notice"
grep -Eq "^SDK-Archive-SHA256: [0-9a-f]{64}$" "$notice"

echo "Installed package check passed"
