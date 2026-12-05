extends Area2D
@onready var timer: Timer = $Timer

#func heartscheck():
	#if hearts == 1:
		#print("heart 1")
	#elif hearts == 2:
		#print("heart 2")
		#

func _on_body_entered(body: Node2D) -> void:
	if Global.hearts == 0:
		print("You died!")
		Engine.time_scale = 0.5
		body.get_node("CollisionShape2D").queue_free()
		timer.start()
	#else:
		#heartscheck()
		
		
		

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	Global.hearts = 2


func _on_body_exited(body: Node2D) -> void:
	Global.hearts -= 1
	
