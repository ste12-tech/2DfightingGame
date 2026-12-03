extends Control


func _on_start_game_pressed() -> void:
	print("start")
	get_tree().change_scene_to_file("res://Scene/Game.tscn")
	

func onsettings_pressed() -> void:
	print("settings")


func onexit_pressed() -> void:
	print("Exit")
	get_tree().quit()
