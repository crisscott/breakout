extends Control

const GAME_SCENE_PATH: String = "res://scenes/main.tscn"

@onready var _play_button: Button = %PlayButton
@onready var _high_score_label: Label = %HighScoreLabel


func _ready() -> void:
	# Foco inicial: permite jugar con teclado (flechas + Enter/Espacio) sin tocar el ratón.
	_play_button.grab_focus()
	_high_score_label.text = "Récord: %d" % SaveData.high_score


## Conectada desde el editor a la señal pressed de PlayButton.
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(GAME_SCENE_PATH)


## Conectada desde el editor a la señal pressed de QuitButton.
func _on_quit_button_pressed() -> void:
	get_tree().quit()
