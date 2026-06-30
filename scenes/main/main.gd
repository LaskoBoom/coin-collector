extends Node2D

var score = 0
@onready var score_label = $UI/ScoreLabel

func _ready() -> void:
	score_label.text = "Coins: " + str(score)
	
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.collected.connect(add_score)

func add_score() -> void:
	score += 1
	score_label.text = "Coins: " + str(score)
	
