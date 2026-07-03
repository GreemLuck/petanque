extends Node
class_name BallSpawner

@export var ball_scene: PackedScene
@export var spawn_location: Marker3D

func spawn_ball(parent: Node) -> RigidBody3D:
	var ball := ball_scene.instantiate() as RigidBody3D
	ball.global_position = spawn_location.global_position
	ball.gravity_scale = 0.0
	parent.add_child(ball)
	return ball
