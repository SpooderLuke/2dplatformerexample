extends Node2D

# --- Settings ---
@export var jump_stretch: float = 1.25   # vertical stretch on jump
@export var land_squash: float = 0.8     # vertical squash on landing
@export var effect_duration: float = 0.15
@export var return_speed: float = 10.0

# --- Internal ---
var character: CharacterBody2D
var was_on_floor: bool = false
var effect_timer: float = 0.0
var target_scale: Vector2 = Vector2.ONE

func _ready() -> void:
	# Find the first CharacterBody2D parent (your player)
	character = get_parent() as CharacterBody2D
	if character == null:
		push_warning("SquashAndStretch.gd: Parent is not a CharacterBody2D!")
	

func _process(delta: float) -> void:
	if not character:
		return
	
	var on_floor := character.is_on_floor()
	
	# --- Detect jump (leaving floor while moving up) ---
	if Input.is_action_just_pressed("jump") and get_parent().canJump:
		_trigger_stretch()
		$Jump.pitch_scale = randf_range(0.9,1.1)
		$Jump.play()
	# --- Detect landing (touching ground after falling) ---
	if on_floor and not was_on_floor:
		_trigger_squash()
		$HitHurt.play()
		$CPUParticles2D.restart()
	
	# --- Timer for returning to normal ---
	if effect_timer > 0.0:
		effect_timer -= delta
		if effect_timer <= 0.0:
			target_scale = Vector2.ONE
	
	# --- Smooth interpolation to target scale ---
	scale = scale.lerp(target_scale, delta * return_speed)
	
	# --- Remember floor state ---
	was_on_floor = on_floor


func _trigger_stretch() -> void:
	var v := jump_stretch
	target_scale = Vector2(1.0 / sqrt(v), v)
	effect_timer = effect_duration


func _trigger_squash() -> void:
	var v := land_squash
	target_scale = Vector2(1.0 / sqrt(v), v)
	effect_timer = effect_duration
