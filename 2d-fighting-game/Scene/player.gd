extends Node2D
@onready var player: Node2D = $"."



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.y > 45:
		print("dead")
		Global.hearts = 0
