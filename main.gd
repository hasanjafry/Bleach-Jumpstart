extends Node2D
@onready var timer = $Timer 
@onready var pressed = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("hello")
	if not pressed : 
	
	
		pressed = true
		timer.start()
		timer.timeout.connect(_on_timer_timeout)
	
	
func _on_timer_timeout():
	print("Time to attack!")
	timer.stop()
	$TileMapLayer2.hide()
	$TileMapLayer2.collision_enabled = false


func _on_button_body_entered(body: Node2D) -> void:
	$TileMapLayer2.show()
	$TileMapLayer2.collision_enabled = true#
	
