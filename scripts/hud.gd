class_name Hud
extends CanvasLayer
## Marcador en pantalla. Solo muestra lo que Main le dice; no guarda estado de la partida.

@onready var _score_label: Label = %ScoreLabel
@onready var _lives_label: Label = %LivesLabel


func set_score(value: int) -> void:
	_score_label.text = "Puntos: %d" % value


func set_lives(value: int) -> void:
	_lives_label.text = "Vidas: %d" % value
