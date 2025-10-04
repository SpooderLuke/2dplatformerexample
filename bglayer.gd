extends Node2D
@export var followMod = 0.5
func _process(delta: float) -> void:
	global_position = get_viewport().get_screen_transform().origin * followMod
