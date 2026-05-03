@icon("res://1_coin_collector/sprites/Coin.png")

class_name Coin

extends Area2D

@export var increase_body_scale_multiplayer : float = .2


func _on_body_entered(body: Node2D) -> void:
	body.scale.x += increase_body_scale_multiplayer
	body.scale.y += increase_body_scale_multiplayer
	
	queue_free()
