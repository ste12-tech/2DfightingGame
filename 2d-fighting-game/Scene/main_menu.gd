extends Control
@onready var title: Label = $Title
@onready var buttons: VBoxContainer = $Buttons
@onready var options: Panel = $Options


func _on_start_game_pressed() -> void:
	print("start")
	get_tree().change_scene_to_file("res://Scene/Game.tscn")
	Global.level = 1
	

func onsettings_pressed() -> void:
	print("settings")
	options.visible = true
	buttons.visible = false
	title.visible = false
	
	
func onexit_pressed() -> void:
	print("Exit")
	get_tree().quit()


func _on_button_pressed() -> void:
	options.visible = false
	buttons.visible = true
	title.visible = true
