extends Area2D
@onready var kill: Timer = $Kill



func _on_body_entered(body: Node2D) -> void:
	print("You died!")
	Engine.time_scale = 0.5
	kill.start()


func _on_kill_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	Global.hearts = 2
