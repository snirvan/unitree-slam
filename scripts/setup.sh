#!/bin/bash
set -e

echo "==============================="
echo " Unitree SLAM — Team Setup"
echo "==============================="

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "Docker not found. Install Docker Desktop first:"
    echo "https://www.docker.com/products/docker-desktop/"
    exit 1
fi
echo "✓ Docker found"

# Pull submodules
echo "Pulling submodules..."
git submodule update --init --recursive --remote
echo "✓ Submodules ready"

# Step 1 — Install Docker dependencies + build the ORB-SLAM3 image
# This is the ~30 min step. Only needs to run once ever.
echo ""
echo "Building ORB-SLAM3 base image (~30 min, go get coffee)..."
cd orb_slam3
sudo chmod +x container_root/shell_scripts/docker_install.sh
./container_root/shell_scripts/docker_install.sh
sudo docker build --build-arg USE_CI=false -t orb-slam3-humble:22.04 .
cd ..
echo "✓ ORB-SLAM3 base image built"

# Step 2 — Build project image on top
echo "Building project image..."
docker compose build
echo "✓ Project image built"

echo ""
echo "========================================"
echo " Phase 1 complete — image is built"
echo ""
echo " NEXT STEPS (run these manually):"
echo ""
echo " 1. Launch the container:"
echo "    docker compose run unitree-slam"
echo ""
echo " 2. Inside the container, build the wrapper:"
echo "    cd /home/orb/ORB_SLAM3 && ./build.sh"
echo "    cd /root/colcon_ws && colcon build --symlink-install"
echo "    source install/setup.bash"
echo ""
echo " 3. Verify topics are visible:"
echo "    ros2 topic list"
echo "    (should see /rgb_camera and /depth_camera)"
echo "========================================"
