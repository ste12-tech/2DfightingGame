extends CharacterBody2D
var airjump = 1
const speed = 50
const SPEED = 25
const JUMP_VELOCITY = -200
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var pause = -1

func _physics_process(delta: float) -> void:
#	if Input.is_action_just_pressed("pause"):
#		if pause == 1:
#			get_tree().paused = true
#			pause = pause
#		elif pause == -1:
#			get_tree().paused = false
#			pause = 1
	#roll
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("jump") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("jump") and airjump > 0:
		velocity.y = JUMP_VELOCITY
		airjump += -1
		print(airjump)
	if is_on_floor():
		airjump = 1
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay action
	#get input direction to -1 ,0 ,1
	var direction := Input.get_axis("left", "right")
	
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true
	#play animation
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("Idle")
		else:
			animated_sprite_2d.play("Walk")
	else:
		animated_sprite_2d.play("Jump")
		
		
		#apply movement
	if direction:
		velocity.x = direction * SPEED
		if Input.is_action_pressed("Speed"):
			velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	
		#=====================================================================================
		#works but there is a better way to do it
	#var left := Input.is_action_pressed("left")
	#if left:
		#animated_sprite_2d.flip_h = true
	#var right := Input.is_action_pressed("right")
	#if right:
		#animated_sprite_2d.flip_h = false
	
		
	move_and_slide()
	
	
	
