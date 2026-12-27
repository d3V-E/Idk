extends CharacterBody2D


var speed = 140.0
var jump = -360.0
@onready var player: Node2D = get_parent().get_node_or_null("Player")
var jumpt = 1.0
var hp = 2



func _physics_process(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta
	if player:
		var dir := signf(player.global_position.x - global_position.x)
		velocity.x = dir * speed
	else:
		velocity.x = 0.0
	if is_on_floor():
		jumpt -= delta
		if jumpt <= 0.0:
			velocity.y = jump
			var tween = create_tween()
			tween.tween_property($Placeholder , "scale" , Vector2(0.75 , 1.25), 0.1)
			tween.tween_property($Placeholder , "scale" , Vector2.ONE , 0.15)
			jumpt = 1.0
	move_and_slide()


func tdmg(amnt):
	hp -= amnt
	if hp <= 0:
		queue_free()





func _on_area_2d_body_entered(body: Node2D):
	if body.name == "Player":
		get_tree().reload_current_scene()
