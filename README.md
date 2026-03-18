README Quickstart
markdown
## Quickstart

### First time (every teammate runs once — takes ~30 min)
git clone --recurse-submodules https://github.com/YOUR_USERNAME/unitree-slam.git
cd unitree-slam
bash scripts/setup.sh

### Inside the container (also first time only)
cd /home/orb/ORB_SLAM3 && ./build.sh
cd /root/colcon_ws && colcon build --symlink-install && source install/setup.bash

### Every session after that (3 terminals)
# Terminal 1 — SLAM
bash /workspace/scripts/launch_slam.sh

# Terminal 2 — MuJoCo camera
bash /workspace/scripts/launch_mujoco.sh

# Terminal 3 — Foxglove bridge
bash /workspace/scripts/launch_foxglove.sh

### Visualize
Open https://foxglove.dev/app → Connect to ws://localhost:8765

### Verify topics are flowing
ros2 topic list        # should show /rgb_camera, /depth_camera
ros2 topic hz /rgb_camera   # should show ~30 Hz