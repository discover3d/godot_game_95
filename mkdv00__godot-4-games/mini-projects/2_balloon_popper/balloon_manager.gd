extends Node3D

@export var score_text : Label

var score : int = 0


func _ready() -> void:
	score_text.text = "Score: " + str(score)


func increase_score(amount: int) -> void:
	score += amount
	score_text.text = "Score: " + str(score)
