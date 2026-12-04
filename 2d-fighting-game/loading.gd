extends Control

@onready var total_load: Timer = $TotalLoad
@onready var dot: Timer = $Dot
@onready var dot_2: Label = $Dot2
var t = 0
func _ready() -> void:
	while t != 1:
		total_load.start()
		dot.start()

func _on_dot_timeout() -> void:
	if len(dot_2) == 3:
		dot_2.text = "."
	elif len(dot_2) == 2:
		dot_2.text = "..."
	elif len(dot_2) == 1:
		dot_2.text = ".."



func _on_total_load_timeout() -> void:
	t = 1
	get_tree().change_scene_to_file("res://level2_2d.tscn")
