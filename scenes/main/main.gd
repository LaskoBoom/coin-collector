extends Node2D

var score = 0

func _ready() -> void:
	print(score)
	
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.collected.connect(add_score)

func add_score() -> void:
	score += 1
	print(score)
	
