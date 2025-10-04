extends Node2D

var speed: int = 100

func _ready() -> void:
	randomize()
	position = Vector2(randf_range(10, 230), 0)

func _process(delta: float) -> void:
	position.y += speed * delta

func _on_enemy_area_area_entered(area: Area2D) -> void:
	# Debug: show what hit the enemy
	#print("Enemy hit by:", area.name)

	# OPTION A: If bullet Area2D node is named "bullet_area"
	if area.name == "bullet_area":
		Globle.score+=1
		area.get_parent().queue_free()   # Destroy bullet
		queue_free()        # Destroy self (enemy)
		
	if area.name == "line":
		#i want game to freez
		get_tree().paused=true
