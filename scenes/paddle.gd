extends Node2D

@export var speed: float = 400.0

@onready var rect: ColorRect = $ColorRect

func _ready() -> void:
	print("Paddle is ready with position:", position)

func _process(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	position.x += direction * speed * delta
	position.x = clampf(position.x, 0.0, get_viewport_rect().size.x - rect.size.x)
