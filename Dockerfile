FROM orb-slam3-humble:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DOMAIN_ID=55

# Add MuJoCo and Python deps
RUN pip3 install mujoco numpy opencv-python

# Copy project files
COPY config/ /workspace/config/
COPY scripts/ /workspace/scripts/
COPY unitree_mujoco/ /workspace/unitree_mujoco/

RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

WORKDIR /workspace