extends Node2D
@onready var k_ill: Timer = $KIll



# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node2D) -> void:
	print("You died!")
	Engine.time_scale = 0.5
	body.get_node("CollisionShape2D").queue_free()
	k_ill.start()



func _on_k_ill_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	Global.hearts = 2
