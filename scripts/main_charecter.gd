extends CharacterBody2D

var mode = "Nothing"
var speed = 300.0
var jump = -400.0
var jumpallow = true
var sword = false
var ranged = false
var jumps = 0
var dmg = 0
var attackrun = false

@onready var animation : AnimatedSprite2D = $Animated


@onready var lup:Area2D = $LUP
@onready var lright:Area2D = $LRIGHT
@onready var lleft:Area2D = $LLEFT
@onready var ldown:Area2D = $LDOWN

func _ready():
	for loc in [lleft , lright , lup , ldown]:
		loc.body_entered.connect(on_lbox_entered)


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
			dmg = 2
		elif sword == true and mode == "Heavy":
			mode = "Light"
			jumpallow = false
			speed = 200
			dmg = 1
	
	if Input.is_action_just_pressed("1"):
		if sword == false:
			mode = "Light"
			sword = true
			ranged = false
			jumpallow = true
			speed = 275
			dmg = 1
		elif sword == true:
			mode = "Nothing"
			sword = false
			jumpallow = true
			speed = 300
			dmg = 0
	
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
	
	if not attackrun and sword == true and mode == "Light":
		if Input.is_action_just_pressed("Left"):
			lswing(lleft)
		elif Input.is_action_just_pressed("Right"):
			lswing(lright)
		elif Input.is_action_just_pressed("UP"):
			lswing(lup)
		elif Input.is_action_just_pressed("Down"):
			lswing(ldown)
	move_and_slide()


func lswing(loc : Area2D):
	attackrun = true
	var box : CollisionShape2D = loc.get_child(0)
	loc.monitoring = true
	box.disabled = false
	await get_tree().create_timer(0.15).timeout
	loc.monitoring = false
	box.disabled = true
	attackrun = false


func on_lbox_entered(body):
	if body.has_method("tdmg"):
		body.tdmg(dmg)
