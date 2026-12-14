class_name Ball
extends CharacterBody2D

@export var speed: float = 350.0
@export_range(0.0, 80.0) var max_bounce_angle_deg: float = 60.0

func _ready() -> void:
	_launch()


## Recoloca la pelota y la vuelve a lanzar. Main lo usa al perder una vida.
func reset(start_position: Vector2) -> void:
	global_position = start_position
	_launch()


func _launch() -> void:
	velocity = Vector2(1, -1).normalized() * speed

func _physics_process(delta: float) -> void:
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision == null:
		return
	var collider: Object = collision.get_collider()
	if collider is Paddle and collision.get_normal().y < 0.0:
		_bounce_off_paddle(collider as Paddle)
	else:
		velocity = velocity.bounce(collision.get_normal())
		if collider is Brick:
			(collider as Brick).hit()


func _bounce_off_paddle(paddle: Paddle) -> void:
	var offset: float = (global_position.x - paddle.global_position.x) / paddle.half_width
	offset = clampf(offset, -1.0, 1.0)
	var angle: float = deg_to_rad(offset * max_bounce_angle_deg)
	velocity = Vector2.UP.rotated(angle) * speed
