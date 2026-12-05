extends Node

var score = 0
@onready var score_label: Label = $ScoreLabel

func add_point():
	score += 1
	score_label.text = "You collected " + str(score) + " coins."
	print(score)
	if score == 13:
		print("change")
		get_tree().change_scene_to_file("res://Scene/level2_2d.tscn")
		Global.level = 2
