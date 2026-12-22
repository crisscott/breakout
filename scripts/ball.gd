class_name Ball
extends CharacterBody2D

enum State { SERVING, PLAYING }

@export var speed: float = 350.0
@export_range(0.0, 80.0) var max_bounce_angle_deg: float = 60.0
@export_range(0.0, 80.0) var serve_angle_deg: float = 45.0
## Distancia vertical entre el centro de la paleta y el de la pelota durante el saque.
@export var serve_offset_y: float = 20.0

var _state: State = State.SERVING
## Paleta a la que se pega la pelota mientras espera el saque.
var _paddle: Paddle


## Pega la pelota a la paleta y espera el saque. Main lo llama al empezar y al perder una vida.
func serve_on(paddle: Paddle) -> void:
	_paddle = paddle
	velocity = Vector2.ZERO
	_state = State.SERVING


func _physics_process(delta: float) -> void:
	match _state:
		State.SERVING:
			_process_serving()
		State.PLAYING:
			_process_playing(delta)


func _process_serving() -> void:
	var paddle_position: Vector2 = _paddle.global_position
	global_position = Vector2(
		paddle_position.x, 
		paddle_position.y - serve_offset_y
	)
	var launch_pressed: bool = Input.is_action_just_pressed("launch")
	if launch_pressed:
		_launch()
		_state = State.PLAYING


func _launch() -> void:
	var offset: float = signf(_paddle.velocity.x)
	_set_velocity_from_offset(offset, serve_angle_deg)


func _process_playing(delta: float) -> void:
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision == null:
		return
	var collider: Object = collision.get_collider()
	if collider is Paddle and collision.get_normal().y < 0.0:
		_bounce_off_paddle(collider as Paddle)
		Sfx.play(&"paddle")
	else:
		velocity = velocity.bounce(collision.get_normal())
		if collider is Brick:
			(collider as Brick).hit()
		else:
			Sfx.play(&"wall")


func _bounce_off_paddle(paddle: Paddle) -> void:
	var offset: float = (global_position.x - paddle.global_position.x) / paddle.half_width
	_set_velocity_from_offset(offset)


func _set_velocity_from_offset(offset: float, angle: float = max_bounce_angle_deg) -> void:
	offset = clampf(offset, -1.0, 1.0)
	var angle_rad: float = deg_to_rad(offset * angle)
	velocity = Vector2.UP.rotated(angle_rad) * speed
