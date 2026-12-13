class_name Paddle
extends CharacterBody2D

@export var speed: float = 400.0
@export var half_width: float = 60.0

func _physics_process(_delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	move_and_slide() 
