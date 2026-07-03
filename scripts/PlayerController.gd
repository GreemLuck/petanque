extends Node

enum GameState {
	AIMING,
	THROWING,
	WAITING
}

const LAUNCH_ANGLE = deg_to_rad(35);

var current_ball : RigidBody3D;

@export var max_force := 8.0
@export var aim_origin: Marker3D;

# Probably need another way to manage cameras

@onready var timer: Timer = $Timer
@onready var aim_controller: AimController = $AimController
@onready var ball_spawner: BallSpawner = $BallSpawner
@onready var camera_controller: CameraController = $CameraController

var state: GameState = GameState.AIMING

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_new_ball()
	camera_controller.show_aiming_camera()
	
func spawn_new_ball() -> void:
	current_ball = ball_spawner.spawn_ball(self)
	
func _process(delta: float) -> void:
	match state:
		GameState.AIMING:
			aim_controller.update_aim(delta)
			draw_aim_line(aim_controller.aiming_vector * 10.0)

		GameState.THROWING:
			aim_controller.update_power(delta)

		GameState.WAITING:
			pass;
			
	
func _input(event: InputEvent) -> void:
	match state:
		GameState.AIMING:
			aim_controller.handle_input(event)

			if current_ball and event.is_action_pressed("shoot"):
				state = GameState.THROWING

		GameState.THROWING:
			if current_ball and event.is_action_released("shoot"):
				throw_current_ball()

		GameState.WAITING:
			pass
			
			
func draw_aim_line(aiming_vector: Vector3):
	DebugDraw3d.clear_lines();
	DebugDraw3d.draw_line_3d(aim_origin.position, aim_origin.position - aiming_vector, Color.CORAL);
	
func throw_current_ball() -> void:
	current_ball.gravity_scale = 1.0
	current_ball.apply_impulse(get_throw_velocity())

	camera_controller.follow_ball(current_ball)

	current_ball = null
	state = GameState.WAITING

	timer.start()
	
func get_throw_velocity() -> Vector3:
	var direction := -aim_controller.aiming_vector
	var direction_normal := Vector3(-direction.z, 0.0, direction.x)

	var throw_direction := direction.rotated(direction_normal.normalized(), LAUNCH_ANGLE)
	return max_force * aim_controller.power_value * throw_direction.normalized()
			

func _on_timer_timeout() -> void:
	state = GameState.AIMING
	aim_controller.reset()
	camera_controller.show_aiming_camera()
	spawn_new_ball()
