extends CharacterBody2D
var airjump = 1
const speed = 50
const SPEED = 25
const JUMP_VELOCITY = -200
const jump_pad_height = -300
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var pause = -1
@onready var heart_2: Sprite2D = $Heart2
@onready var heart_3: Sprite2D = $Heart3
@onready var heart: Sprite2D = $Heart
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var offset = Vector2(-100, 50)
var offset2 = Vector2(-100, 100)
var offset3 = Vector2(-100, 150)
@onready var area_2d: Area2D = $Area2D
func _ready() -> void:
	heart.visible = true
	heart_2.visible = true
	heart_3.visible = true
func _physics_process(delta: float) -> void:

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
	heart.position = area_2d.position + offset
	heart_2.position = area_2d.position + offset2
	heart_3.position = area_2d.position + offset3
	
	if Global.hearts == 1:
		print("2")
		heart.visible = false
	elif Global.hearts == 0:
		heart_2.visible = false
	elif Global.hearts == -1:
		heart_3.visible = false
	
	if Input.is_action_just_pressed("Pause"):
		get_tree().change_scene_to_file("res://Scene/main_menu.tscn")
	
	
	# Handle jummp
	#if Input.is_action_just_pressed("jump") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("jump") and airjump > 0:
		velocity.y = JUMP_VELOCITY
		airjump += -1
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
	
	
	
