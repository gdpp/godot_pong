extends CharacterBody2D

var speed = 395
var ball_ref

func _ready() -> void:
    ball_ref = get_parent().get_node("Ball")

func _physics_process(delta: float) -> void:
    if abs(ball_ref.position.y - position.y) < 10:
        return
        
    if ball_ref.position.y < position.y:
        velocity.y = -1
    else:
        velocity.y = 1
    
    velocity *= speed

    move_and_collide(velocity * delta)