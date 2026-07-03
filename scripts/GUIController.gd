extends Control

@onready var throwing_gauge : VScrollBar = $ThrowingGauge;

func set_throw_power(value: float) -> void:
	throwing_gauge.value = value;


func _on_aim_controller_power_changed(value: float) -> void:
	set_throw_power(value);
