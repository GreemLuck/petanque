extends Node
class_name CameraController

@export var aiming_camera: Node
@export var follow_camera: Node

func show_aiming_camera() -> void:
	aiming_camera.get_node("Camera3D").current = true

func follow_ball(ball: Node3D) -> void:
	follow_camera.get_node("Camera3D").current = true
	follow_camera.target = ball
