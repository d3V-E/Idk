extends Node2D

@onready var marker : Marker2D = $Marker2D
@export var enemy:PackedScene


func _on_timer_timeout():
	var e = enemy.instantiate()
	e.global_position = marker.global_position
	add_child(e)
