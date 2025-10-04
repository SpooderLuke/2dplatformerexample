extends Node2D
@export var followMod = 0.5
func _process(delta: float) -> void:
	position = get_viewport().get_camera_2d().get_screen_center_position() * followMod
