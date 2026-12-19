extends CharacterBody3D

var Speed:int = 20
const JUMP_VELOCITY = 4.5

@onready var animation = $player_skin/AnimationPlayer

# --- Start Movement ---
var input_dir:Vector2
func func_movment(delta):
	input_dir = Input.get_vector(
		"ui_left", "ui_right", "ui_up", "ui_down" )
	input_dir = input_dir.rotated(
		-$SpringArm3D.global_rotation.y)
	input_dir *= Speed
	
	if input_dir != Vector2.ZERO:
		$player_skin.rotation.y = rotate_toward(
			$player_skin.rotation.y,
			-input_dir.angle() + PI/2,
			10 * delta ) # --- delta ---
		velocity.x = input_dir.x
		velocity.z = input_dir.y
	else:
		velocity.x = move_toward(velocity.x, 0, 2.5)
		velocity.z = move_toward(velocity.z, 0, 2.5)
# --- End Movement ---

# --- Start Gravity ---
func func_gravity():
	if not is_on_floor():
		velocity.y -= 1
# --- End Gravity ---

# --- Start Jump ---
var double_jump:int 
func func_jump():
	if Input.is_action_just_pressed("ui_accept") and double_jump < 1:
		velocity.y += 20
		double_jump += 1
		Speed = 13

	if is_on_floor(): double_jump = 0; Speed = 20
# --- End Jump ---
		
func _physics_process(delta: float) -> void:
	func_movment(delta)
	func_gravity()
	func_jump()
	
	# --- end ---
	move_and_slide()
