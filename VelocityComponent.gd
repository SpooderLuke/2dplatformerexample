extends Node2D
class_name VelocityComponent2D


var CharacterBody : Node2D
var Acceleration : float
var MaxSpeed : float
var DeccelerationTime : float
var velocity : Vector2

func _process(delta: float) -> void:
	if CharacterBody:
		CharacterBody.velocity.x = velocity.x

func _AccelerateAway(object,power = null,overwriteMax = false):
	var dir : Vector2
	dir = global_position - object.global_position
	dir = dir.normalized()
	if velocity.length() < MaxSpeed or overwriteMax:
		if !power:
			velocity += dir * Acceleration
		else:
			velocity += dir * power

func _AccelerateTowards(object,power = null,overwriteMax = false):
	var dir : Vector2
	dir = object.global_position - global_position
	dir = dir.normalized()
	if velocity.length() < MaxSpeed or overwriteMax:
		if !power:
			velocity += dir * Acceleration
		else:
			velocity += dir * power

func _AccelerateInDir(dir,power = null,overwriteMax = false):
	if velocity.length() < MaxSpeed or overwriteMax:
		if !power:
			velocity += dir * Acceleration
		else:
			velocity += dir * power

func _Deccelerate(time = null):
	if !time:
		velocity.x -= velocity.x / DeccelerationTime
	else:
		velocity.x -= velocity.x / time
