extends Node2D

var spawn=preload("res://entity/enemy/pixel_ship_yellow.tscn")

var timer= 0
var spawn_time= 1.5

func create_enemy():
	var enemy=spawn.instantiate()
	get_node("enemy_group").add_child(enemy)
	
func _process(delta: float) -> void:
	#$"CanvasLayer/ScoreLabel".text = "Score: " + str(Global.score)
	get_node("CanvasLayer").get_child(0).text="Score "+str(Globle.score)
	timer+=delta
	if timer>spawn_time:
		create_enemy()
		timer=0
	
