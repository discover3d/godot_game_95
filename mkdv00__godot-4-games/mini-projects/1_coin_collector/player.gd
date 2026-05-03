@icon("res://1_coin_collector/sprites/Player.png")

class_name Player

extends CharacterBody2D


@export var move_speed : int = 100
@export var drag_factor : float = 0.05
var direction : Vector2 = Vector2.ZERO
var desired_velocity : Vector2 = Vector2.ZERO
var steering_vector : Vector2 = Vector2.ZERO


func _process(delta: float) -> void:
	_move()


func _move() -> void:
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		direction = direction.normalized()
	
	desired_velocity = direction * move_speed
	steering_vector = desired_velocity - velocity
	velocity += steering_vector * drag_factor
	move_and_slide()
