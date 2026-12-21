class_name EndScreen
extends CanvasLayer
## Pantalla de fin de partida (victoria o derrota). Su process_mode debe ser "Always",
## porque Main pausa el árbol al mostrarla.

const MENU_SCENE_PATH: String = "res://scenes/main_menu.tscn"

@onready var _title_label: Label = %TitleLabel
@onready var _subtitle_label: Label = %SubtitleLabel
@onready var _retry_button: Button = %RetryButton


func _ready() -> void:
	hide()


## Muestra la pantalla con un título y un subtítulo. Main la llama al ganar o al perder.
func show_result(title: String, subtitle: String) -> void:
	_title_label.text = title
	_subtitle_label.text = subtitle
	show()
	_retry_button.grab_focus()


## Conectada desde el editor a la señal pressed de RetryButton.
func _on_retry_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


## Conectada desde el editor a la señal pressed de MenuButton.
func _on_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MENU_SCENE_PATH)
