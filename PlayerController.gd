extends CharacterBody2D
## How fast the player can move.
@export var movement_speed : float = 1000.0
## The gravity applied to the player.
@export var gravity :=  300.0
@export var max_jumps := 2
var jumps = 2
var canJump = true
var acceleration : float = 100
var decceleration : float = 10

func _ready() -> void:
	$VelocityComponent2D.Acceleration = acceleration
	$VelocityComponent2D.DeccelerationTime = decceleration
	$VelocityComponent2D.MaxSpeed = movement_speed
	$VelocityComponent2D.CharacterBody = self

func _physics_process(delta: float) -> void:
	var input = Input.get_axis("left","right")
	if !is_on_floor():
		velocity.y += gravity * (0.9 if velocity.y > 0 else 0.7)
		velocity.y = min(velocity.y,3000)
	else:
		velocity.y = 0.0
		jumps = max_jumps
	canJump = jumps > 0
	if Input.is_action_just_pressed("jump") and canJump:
		velocity.y = -3000.0
		jumps -= 1
	

	$VelocityComponent2D._AccelerateInDir(Vector2(input,0))
	$VelocityComponent2D._Deccelerate()
	move_and_slide()
