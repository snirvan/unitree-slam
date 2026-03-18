#!/bin/bash
source /opt/ros/humble/setup.bash
source /root/colcon_ws/install/setup.bash
export ROS_DOMAIN_ID=55

echo "Launching ORB-SLAM3 in rgbd mode..."
ros2 launch orb_slam3_ros2_wrapper unirobot.launch.py sensor_config:=rgbd
