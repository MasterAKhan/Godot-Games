extends Sprite2D

var direction:int = 0
var speed:int = 200

#for bullets
var bullet_scene=preload("res://entity/bullet/pixel_laser_yellow.tscn")
var bullet_time_count=0
var min_bullet_spawn_time:=0.5

func _ready() -> void:
	position.x=125
	position.y=340
	

func _process(delta: float) -> void:
	if Input.is_action_pressed("move_left"):
		direction=-1;
	elif Input.is_action_pressed("move_right"):
		direction=1
	else :
		direction=0
		
	bullet_time_count+=delta
		
	if Input.is_action_pressed("shoot") and bullet_time_count>min_bullet_spawn_time:
		bullet_time_count=0
		var bullet_instance=bullet_scene.instantiate()
		bullet_instance.position.x=position.x
		bullet_instance.position.y=position.y-20
		get_node("/root/main scene/bullet_group").add_child(bullet_instance)
		
		
	#if(position.x>235):
		#direction=0
		#position.x=230
	#if(position.x<20):
		#direction=0
		#position.x=25
		
	position.x=clamp(position.x,20,230)
	
	position.x+=direction*speed*delta
	
