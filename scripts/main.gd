extends Node2D

const CENTER_POINT = Vector2(640, 360)
var player_score = 0
var cpu_score = 0

func _on_goal_left_body_entered(body: Node2D) -> void:
	cpu_score += 1
	$ComputerScore.text = str(cpu_score)
	reset()

func _on_goal_right_body_entered(body: Node2D) -> void:
	player_score += 1
	$PlayerScore.text = str(player_score)
	reset()

func reset():
	$Ball.position = CENTER_POINT
	$Ball.call("set_ball_velocity")
	$Player.position.y = CENTER_POINT.y
	$Computer.position.y = CENTER_POINT.y
