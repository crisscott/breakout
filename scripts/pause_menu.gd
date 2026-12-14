class_name PauseMenu
extends CanvasLayer
## Menú de pausa. Su process_mode debe ser "Always" para seguir recibiendo input con el árbol pausado.


func _ready() -> void:
	hide()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause"):
		return
	
	visible = not visible
	get_tree().paused = visible
	get_viewport().set_input_as_handled()
