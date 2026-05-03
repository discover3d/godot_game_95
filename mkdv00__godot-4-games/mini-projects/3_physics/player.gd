@icon("res://3_physics/sprites/PhysicsCharacter.png")

class_name PhysicsPlayer

extends RigidBody2D


@export var hit_force : float = 50.0
var move_direction : Vector2 = Vector2.ZERO


func _process(delta: float) -> void:
	var is_left_clicked : bool = Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	
	if is_left_clicked:
		var dir : Vector2 = global_position.direction_to(get_global_mouse_position())
		apply_impulse(dir * hit_force)
