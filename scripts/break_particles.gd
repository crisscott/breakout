class_name BreakParticles
extends CPUParticles2D

## Estallido de un solo uso: emite al entrar al árbol y se libera al terminar.
## Así sobrevive al ladrillo que lo creó y no deja nodos huérfanos.


func _ready() -> void:
	one_shot = true
	finished.connect(queue_free)
	emitting = true
