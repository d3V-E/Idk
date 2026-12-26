extends CharacterBody2D

var mode = "Nothing"
var speed = 300.0
var jump = -400.0
var jumpallow = true
var sword = false
var ranged = false
var jumps = 0

@onready var animation : AnimatedSprite2D = $Animated

func _physics_process(delta: float):
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
	if Input.is_action_just_pressed("W") and jumpallow == true and jumps < 2:
		velocity.y = jump
		jumps += 1
	
	
	var direction := Input.get_axis("A", "D")
	if direction:
		velocity.x = direction * speed
		animation.flip_h = (direction < 0)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	if direction == 0:
		animation.play("Idle")
	else:
		animation.play("Walk")
	
	if Input.is_action_just_pressed("Z"):
		if sword == true and mode == "Light":
			mode = "Heavy"
			jumpallow = true
			speed = 275
		elif sword == true and mode == "Heavy":
			mode = "Light"
			jumpallow = false
			speed = 200
	
	if Input.is_action_just_pressed("1"):
		if sword == false:
			mode = "Light"
			sword = true
			ranged = false
			jumpallow = true
			speed = 275
		elif sword == true:
			mode = "Nothing"
			sword = false
			jumpallow = true
			speed = 300
	
	if Input.is_action_just_pressed("2"):
		if ranged == false:
			mode = "Nothing"
			ranged = true
			sword = false
			jumpallow = false
			speed = 250
		elif ranged == true:
			mode = "Nothing"
			ranged = false
			speed = 300
			jumpallow = true
	
	
	if is_on_floor():
		jumps = 0
	
	if Input.is_action_just_pressed("Left"):
		if sword == true and mode == "Light":
			
	
	if Input.is_action_just_pressed("Right"):
		if sword == true and mode == "Light":
	
	if Input.is_action_just_pressed("UP"):
		if sword == true and mode == "Light":
	
	if Input.is_action_just_pressed("Down"):
		if sword == true and mode == "Light":
	
	move_and_slide()
