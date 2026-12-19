extends SpringArm3D

func _ready() -> void:
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * .25 * get_process_delta_time()
		rotation.x += event.relative.y * .25 * get_process_delta_time()

var input_dir:Vector2
func _process(delta: float) -> void:
	input_dir = Input.get_vector(
		"view_left", "view_right", "view_up", "view_down" )
	rotation.y -= input_dir.x * 1.3 * delta
	rotation.x += input_dir.y * .7 * delta
	
	rotation.x = clamp(rotation.x, -1, 0)
