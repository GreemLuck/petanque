extends Camera3D

@export var speed : float = 10.0;
var velocity : Vector2 = Vector2.ZERO;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not current: return;
	get_input();
	position.x += velocity.x * delta;
	position.z += velocity.y * delta;
	
func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down");
	velocity = input_direction * speed;
	
