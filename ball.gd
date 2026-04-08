extends RigidBody2D

@export var ball_number: int = 0
@export var ball_color: Color = Color.WHITE
@export var is_cue_ball: bool = false
var has_moved := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:\
	pass
	#if is_cue_ball:
		#apply_impulse(Vector2(-300, 1000))

func _physics_process(_delta):
	if linear_velocity.length() > 5.0:
		has_moved = true
	if linear_velocity.length() < 1.0 and has_moved:
		linear_velocity = Vector2.ZERO
		has_moved = false
