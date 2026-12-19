extends Node3D

func _ready() -> void: $AnimationTree.active = true
@onready var root:CharacterBody3D = $".."

# --- Start Animation Move ---
@onready var MoveState:AnimationNodeStateMachinePlayback = $AnimationTree["parameters/MoveStateMachine/playback"]
var speed:float
func Move():
	if root.is_on_floor():
		if root.velocity == Vector3.ZERO:
			MoveState.travel("Idle")
		elif root.velocity :
			speed = Vector2(root.velocity.x, root.velocity.z).length()
			MoveState.travel("Running" if speed > 13 else "Walking")
# --- End Animation Move ---

# --- Start Animation Jump ---
var is_jumping:bool; var double_jump:int 
func Jump():
	if Input.is_action_just_pressed("ui_accept"): is_jumping = true; double_jump += 1
	if is_jumping and double_jump > 0 and 1 >= double_jump:
		MoveState.travel("Jump_Short")
		
	elif is_jumping and double_jump > 1:
		MoveState.travel("Jump_Long")
		
	if root.is_on_floor(): is_jumping = false; double_jump = 0 
# --- End Animation Jump ---	

func Gravity():
	if not root.is_on_floor() and double_jump == 0 :
		MoveState.travel("Jump_Idle")
	if root.velocity.y < -40 : 
		double_jump = 0
		MoveState.travel("Jump_Idle")

func _physics_process(_delta: float) -> void:
	Move()
	Jump()
	Gravity()
	
	
	
