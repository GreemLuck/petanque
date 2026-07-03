extends Node3D
class_name AimController

@export var aim_speed := 0.5
@export var power_gauge_speed := 2.0
@export var shift_aim_speed := 0.1
@export var max_angle := 0.5
@export var base_vector := Vector3(-1, 0, 0)

var aim_angle := 0.0
var aim_shifted := false
var aiming_vector := Vector3.ZERO

signal power_changed(value: float);
var power_value := 0.0
var throw_direction := 1.0

func handle_input(event: InputEvent) -> void:
	if event.is_action_pressed("shift"):
		aim_shifted = true
	elif event.is_action_released("shift"):
		aim_shifted = false

func update_aim(delta: float) -> void:
	var rotation_speed := shift_aim_speed if aim_shifted else aim_speed
	var input_direction := Input.get_vector("left", "right", "up", "down")

	aim_angle += -rotation_speed * input_direction.x * delta
	aim_angle = clampf(aim_angle, -max_angle, max_angle)

	aiming_vector = base_vector.rotated(Vector3.UP, aim_angle)

func reset() -> void:
	aim_angle = 0.0
	aim_shifted = false
	aiming_vector = base_vector
	
	power_value = 0.0
	throw_direction = 1.0
	
	power_changed.emit(power_value);

func update_power(delta: float) -> void:
	power_value += power_gauge_speed * throw_direction * delta

	if power_value >= 1.0:
		power_value = 1.0
		throw_direction = -1.0
	elif power_value <= 0.0:
		power_value = 0.0
		throw_direction = 1.0

	power_changed.emit(power_value);
