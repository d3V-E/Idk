extends Area2D


var speed = 700
var dir = Vector2.RIGHT
var dmg = 2


func _physics_process(delta: float):
	position += dir * delta * speed




func _on_body_entered(body):
	if body.has_method("tdmg"):
		body.tdmg(dmg)
	queue_free()
