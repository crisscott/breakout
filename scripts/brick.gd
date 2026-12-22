class_name Brick
extends StaticBody2D

## Se emite cuando el ladrillo pierde su último golpe, justo antes de desaparecer.
signal destroyed(points: int)

## Golpes que aguanta el ladrillo antes de romperse.
@export_range(1, 5) var max_hits: int = 1
## Puntos que otorga al destruirse.
@export var points: int = 100
## Duración de la animación de ruptura, en segundos.
@export_range(0.05, 1.0) var break_duration: float = 0.15

var _hits_left: int

@onready var _visual: Node2D = $Visual
@onready var _collision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	_hits_left = max_hits


## La pelota llama a esto cuando choca con el ladrillo ("call down").
func hit() -> void:
	_hits_left -= 1

	if _hits_left < 0: return

	if _hits_left == 0:
		destroyed.emit(points)
		_break()
	else:
		modulate.a = float(_hits_left) / float(max_hits)


## Animación de ruptura: el ladrillo deja de ser sólido, se anima y se libera al terminar.
func _break() -> void:
	_collision.set_deferred("disabled", true)
	var tween: Tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(_visual, "scale", Vector2.ZERO, break_duration)
	tween.tween_property(_visual, "modulate:a", 0.0, break_duration)
	tween.chain().tween_callback(queue_free)
