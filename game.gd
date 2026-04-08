extends Node2D

@export var max_power: float = 600.0
@export var power_speed: float = 400.0

var cue_ball: RigidBody2D
var aim_direction: Vector2 = Vector2.ZERO
var current_power: float = 0.0
var is_charging:= false
var can_shoot:= true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cue_ball = $Cue
	
func _input(event):
	if not can_shoot:
		return
		
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		aim_direction = (event.position - cue_ball.global_position).normalized()
		queue_redraw()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not can_shoot:
		# Check if all balls stopped
		var all_stopped := true
		for ball in get_tree().get_nodes_in_group("balls"):
			if ball.linear_velocity.length() > 0.5:
				all_stopped = false
				break
		if all_stopped:
			can_shoot = true
			current_power = 0.0
		return
	
	# Hold space to charge
	if Input.is_action_pressed("ui_accept") and aim_direction != Vector2.ZERO:
		is_charging = true
		current_power = min(current_power + power_speed * delta, max_power)
		queue_redraw()
	
	# Release space to shoot
	if Input.is_action_just_released("ui_accept") and is_charging:
		cue_ball.apply_impulse(aim_direction * current_power)
		is_charging = false
		can_shoot = false
		current_power = 0.0
		queue_redraw()
		
func _draw():
	if aim_direction == Vector2.ZERO or not can_shoot:
		return
	
	# Aim line
	var start = cue_ball.global_position
	var end = start + aim_direction * 200
	draw_line(start, end, Color.WHITE, 2.0)
	
	# Power bar background
	var bar_pos = Vector2(20, 20)
	draw_rect(Rect2(bar_pos, Vector2(200, 20)), Color(0.2, 0.2, 0.2))
	
	# Power bar fill
	var fill_width = (current_power / max_power) * 200
	draw_rect(Rect2(bar_pos, Vector2(fill_width, 20)), Color.RED)
