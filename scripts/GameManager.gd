# GameManager.gd
extends Node2D

@export var total_players: int = 2

@export var ball_values := {
	3: 6, 4: 6, 5: 6, 6: 6,
	7: 7, 8: 8, 9: 9, 10: 10,
	11: 11, 12: 12, 13: 13, 14: 14,
	1: 15, 2: 16
}

var player_scores: Array[int] = []
var current_player: int = 0
var active_ball: int = 3

var first_hit_correct: bool = false
var shot_pocketed_balls: Array[int] = []

@onready var balls_container: Node = $Balls
@onready var cue_ball: Node = $CueBall
@onready var ui: Node = $UI


func _ready():
	for i in range(total_players):
		player_scores.append(0)

	for ball in balls_container.get_children():
		ball.ball_pocketed.connect(
			Callable(self, "_on_ball_pocketed")
		)

	cue_ball.cue_hit_started.connect(
		Callable(self, "_on_shot_start")
	)
	cue_ball.cue_ball_scratch.connect(
		Callable(self, "_on_scratch")
	)

	_update_ui()


func _on_shot_start(first_ball_hit_value: int) -> void:
	first_hit_correct = (first_ball_hit_value == active_ball)
	shot_pocketed_balls.clear()


func _on_ball_pocketed(ball_value: int) -> void:
	shot_pocketed_balls.append(ball_value)


func _on_scratch() -> void:
	player_scores[current_player] -= ball_values[active_ball]
	_next_player()


func _on_shot_finished() -> void:
	for v in shot_pocketed_balls:
		var points: int = ball_values.get(v, 0)
		if first_hit_correct:
			player_scores[current_player] += points
		else:
			player_scores[current_player] -= points

	_next_player()
	_update_ui()


func _next_player() -> void:
	current_player = (current_player + 1) % total_players
	first_hit_correct = false
	shot_pocketed_balls.clear()
	_update_ui()


func set_active_ball(ball_num: int) -> void:
	active_ball = ball_num
	_update_ui()


func _update_ui() -> void:
	if ui:
		ui.update_scores(player_scores)
		ui.update_turn(current_player)
		ui.update_active_ball(active_ball)
