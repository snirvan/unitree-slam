#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_DOMAIN_ID=55    # must match the wrapper
echo "Starting MuJoCo camera publisher..."
python3 /workspace/scripts/mujoco_camera_publisher.py
