import mujoco
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
import numpy as np

class MuJoCoCameraPublisher(Node):
    def __init__(self):
        super().__init__('mujoco_camera')

        # Topic names must match wrapper's defaults exactly
        self.rgb_pub = self.create_publisher(Image, '/rgb_camera', 10)
        self.depth_pub = self.create_publisher(Image, '/depth_camera', 10)

        self.model = mujoco.MjModel.from_xml_path(
            "/workspace/unitree_mujoco/unitree_robots/h1/scene.xml"
        )
        self.data = mujoco.MjData(self.model)

        self.rgb_renderer = mujoco.Renderer(self.model, 480, 640)
        self.depth_renderer = mujoco.Renderer(self.model, 480, 640)
        self.depth_renderer.enable_depth_rendering()

        self.timer = self.create_timer(1/30, self.step_and_publish)
        self.get_logger().info("MuJoCo camera publisher started at 30Hz")

    def step_and_publish(self):
        mujoco.mj_step(self.model, self.data)

        stamp = self.get_clock().now().to_msg()

        # RGB
        self.rgb_renderer.update_scene(self.data, camera="head_camera")
        rgb = self.rgb_renderer.render()
        rgb_msg = Image()
        rgb_msg.header.stamp = stamp
        rgb_msg.header.frame_id = "camera"
        rgb_msg.height = 480
        rgb_msg.width = 640
        rgb_msg.encoding = 'rgb8'
        rgb_msg.step = 640 * 3
        rgb_msg.data = rgb.tobytes()
        self.rgb_pub.publish(rgb_msg)

        # Depth
        self.depth_renderer.update_scene(self.data, camera="head_camera")
        depth = self.depth_renderer.render()
        depth_mm = (depth * 1000).astype(np.uint16)
        depth_msg = Image()
        depth_msg.header.stamp = stamp
        depth_msg.header.frame_id = "camera"
        depth_msg.height = 480
        depth_msg.width = 640
        depth_msg.encoding = '16UC1'
        depth_msg.step = 640 * 2
        depth_msg.data = depth_mm.tobytes()
        self.depth_pub.publish(depth_msg)

def main():
    rclpy.init()
    node = MuJoCoCameraPublisher()
    rclpy.spin(node)

if __name__ == '__main__':
    main()
