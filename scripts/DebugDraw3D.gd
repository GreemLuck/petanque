extends Node3D
class_name DebugDraw3D

var lines: Array[Dictionary] = [];
var changed = false;

func draw_line_3d(from: Vector3, to: Vector3,color: Color = Color.RED):
	lines.append({
		"from": from,
		"to": to,
		"color": color,
	});
	changed = true;
	queue_redraw_debug();
	
func clear_lines() -> void:
	lines.clear()
	changed = true;
	queue_redraw_debug()
	
func queue_redraw_debug() -> void:
	for child in get_children():
		child.queue_free()

	for line in lines:
		var mesh_instance := MeshInstance3D.new()
		var immediate_mesh := ImmediateMesh.new()
		var material := StandardMaterial3D.new()

		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.albedo_color = line["color"]

		immediate_mesh.surface_begin(Mesh.PRIMITIVE_LINES, material)
		immediate_mesh.surface_add_vertex(line["from"])
		immediate_mesh.surface_add_vertex(line["to"])
		immediate_mesh.surface_end()

		mesh_instance.mesh = immediate_mesh
		add_child(mesh_instance)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if changed:
		queue_redraw_debug();
		changed = false;
