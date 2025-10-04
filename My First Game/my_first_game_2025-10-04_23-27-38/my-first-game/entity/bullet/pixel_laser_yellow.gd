extends Node2D

var speed=300

func _process(delta: float) -> void:
	position.y-=speed*delta
	
	if position.y<-10:
		queue_free()
