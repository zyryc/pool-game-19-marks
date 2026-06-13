extends Node2D

@onready var pivot: Node2D = $Pivot
@onready var cue_sprite: Sprite2D = $Pivot/Sprite2D
@onready var cue_tip: Node2D = $Pivot/CueTip
@onready var cue_ball: RigidBody2D = get_node("../Balls/CueBall")

var is_pulling: bool = false
var pull_time: float = 0.0
var max_pull_distance: float = 200.0  # Maximum pullback distance
var pull_speed: float = 50.0  # Pixels per second
var current_pull_distance: float = 0.0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	# Update the pivot position to match the cue ball's position
	pivot.position = cue_ball.position
	
	# Handle pullback when mouse is held
	if is_pulling:
		pull_time += delta
		current_pull_distance = min(pull_time * pull_speed, max_pull_distance)
		
		# Move cue sprite backward based on pull distance
		cue_sprite.position.x = -current_pull_distance

func _physics_process(delta: float) -> void:
	# Aim at mouse position
	look_at(get_global_mouse_position())

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				# Start pulling back
				is_pulling = true
				pull_time = 0.0
				current_pull_distance = 0.0
			else:
				# Release - shoot the cue ball
				if is_pulling:
					shoot_cue_ball()
					is_pulling = false
					pull_time = 0.0
					current_pull_distance = 0.0
					# Reset cue position
					cue_sprite.position.x = 0

func shoot_cue_ball() -> void:
	# Calculate shot power (normalized 0-1)
	var power = current_pull_distance / max_pull_distance
	
	# Calculate direction from cue to ball
	var shot_direction = Vector2.RIGHT.rotated(rotation)
	
	# Call the cue ball's shoot method (if it has one)
	if cue_ball.has_method("shoot"):
		cue_ball.shoot(shot_direction, power)
