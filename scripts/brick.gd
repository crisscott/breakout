class_name Brick
extends StaticBody2D

## Se emite cuando el ladrillo pierde su último golpe, justo antes de desaparecer.
signal destroyed(points: int)

## Golpes que aguanta el ladrillo antes de romperse.
@export_range(1, 5) var max_hits: int = 1
## Puntos que otorga al destruirse.
@export var points: int = 100

var _hits_left: int


func _ready() -> void:
	_hits_left = max_hits


## La pelota llama a esto cuando choca con el ladrillo ("call down").
func hit() -> void:
	_hits_left -= 1

	modulate.a = float(_hits_left) / float(max_hits)

	if _hits_left <= 0:
		destroyed.emit(points)
		queue_free()
