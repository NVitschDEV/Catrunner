extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -300
const SUPER_JUMP_VELOCITY = -450
var can_control: bool = true
const dash_SPEED = 800.0
var can_dash: bool = true
@onready var timer: Timer = $Timer

var gravity = ProjectSettings.get_setting('physics/2d/default_gravity')

func _physics_process(delta: float) -> void:
	
	if can_control == false:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed('Superjump') and is_on_floor():
		velocity.y = SUPER_JUMP_VELOCITY

	#gets input direction: 1, -1. 0
	var direction := Input.get_axis("move_left", "move_right")
	
	
	if Input.is_action_pressed("move_right"):
		animated_sprite.flip_h = false
		#if Input.is_action_pressed('dash') and not is_on_floor():
			#velocity.x = dash_SPEED
			#get_tree().create_timer(1)
			#can_dash = false
			#can_dash = true
		#elif:
		velocity.x = SPEED
		
	elif Input.is_action_pressed("move_left"):
		animated_sprite.flip_h = true
		#if Input.is_action_pressed('dash') and not is_on_floor():
			#velocity.x = -dash_SPEED
			#can_dash = false
			#get_tree().create_timer(3)
			#can_dash = true
		#else:
		velocity.x = -SPEED
		
	else: velocity.x /= 1.2

	
	# Play Animation
	if is_on_floor():
		if direction == 0:
			animated_sprite.play('idle')
		else:
			animated_sprite.play('run')
	else:
		animated_sprite.play('jump')
	move_and_slide()

func _react_to_danger() -> void:
	print('player died')
	visible = false
	can_control = false
	
	await get_tree().create_timer(1).timeout
	get_tree().reload_current_scene()
	visible = true
	can_control = true
