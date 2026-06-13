extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var max_shot_force: float = 1000.0

func shoot(direction: Vector2, power: float) -> void:
	var force = direction * power * max_shot_force
	apply_central_impulse(force)
