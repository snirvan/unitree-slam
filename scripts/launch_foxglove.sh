#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_DOMAIN_ID=55
echo "Starting Foxglove bridge on ws://localhost:8765..."
ros2 launch foxglove_bridge foxglove_bridge_launch.xml
