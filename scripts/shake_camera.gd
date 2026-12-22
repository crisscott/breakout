class_name ShakeCamera
extends Camera2D

## Cámara con screen shake basado en "trauma": los impactos suman trauma (0..1),
## el trauma decae con el tiempo y la intensidad del temblor es trauma².

## Trauma que se pierde por segundo. 1.0 = un temblor máximo dura 1 s.
@export_range(0.1, 5.0) var decay: float = 1.5
## Desplazamiento máximo en píxeles cuando el trauma vale 1.
@export var max_offset: Vector2 = Vector2(12.0, 8.0)

var _trauma: float = 0.0


func _ready() -> void:
	# Sigue procesando en pausa: si el juego se pausa a mitad de un temblor
	# (último ladrillo, última vida), el offset decae a cero en vez de congelarse.
	process_mode = Node.PROCESS_MODE_ALWAYS


## Suma trauma (se acumula entre impactos, con tope en 1).
func add_trauma(amount: float) -> void:
	_trauma = minf(_trauma + amount, 1.0)


func _process(delta: float) -> void:
	_trauma = maxf(_trauma - decay * delta, 0.0)
	var shake: float = _trauma * _trauma
	offset = Vector2(
		max_offset.x * shake * randf_range(-1.0, 1.0),
		max_offset.y * shake * randf_range(-1.0, 1.0)
	)
