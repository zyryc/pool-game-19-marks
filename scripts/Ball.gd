extends RigidBody2D

@export var value: int = 0  # point value for this ball

# Signal for when ball is pocketed
signal ball_pocketed(ball_value: int)

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "PocketArea":
		ball_pocketed.emit(value)
		queue_free()  # remove ball from table
