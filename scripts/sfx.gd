extends Node

## Autoload "Sfx": reproduce efectos de sonido desde cualquier script con Sfx.play(&"nombre").
## Vive fuera de las escenas, así que un sonido nunca se corta porque su emisor
## se libere (ladrillos) o porque la escena se recargue (reintentar).

## Bus de mezcla de los efectos. Si no existe, Godot usa Master.
const BUS: StringName = &"SFX"
## Voces simultáneas por sonido antes de que una nueva corte a la más vieja.
const MAX_POLYPHONY: int = 4

const STREAMS: Dictionary[StringName, AudioStream] = {
	&"paddle": preload("res://assets/audio/paddle.wav"),
	&"wall": preload("res://assets/audio/wall.wav"),
	&"brick_hit": preload("res://assets/audio/brick_hit.wav"),
	&"brick_break": preload("res://assets/audio/brick_break.wav"),
	&"life_lost": preload("res://assets/audio/life_lost.wav"),
}

## Variación aleatoria de tono (±) para que los sonidos repetidos no suenen idénticos.
@export_range(0.0, 0.5) var pitch_variation: float = 0.1

var _players: Dictionary[StringName, AudioStreamPlayer] = {}


func _ready() -> void:
	# El sonido de la última vida o del último ladrillo se dispara justo
	# antes de pausar el juego: no debe cortarse con la pausa.
	process_mode = Node.PROCESS_MODE_ALWAYS
	for sound: StringName in STREAMS:
		var player: AudioStreamPlayer = AudioStreamPlayer.new()
		player.stream = STREAMS[sound]
		player.bus = BUS
		player.max_polyphony = MAX_POLYPHONY
		add_child(player)
		_players[sound] = player


## Reproduce un efecto por nombre con una ligera variación de tono.
func play(sound: StringName) -> void:
	var player: AudioStreamPlayer = _players.get(sound)
	if player == null:
		push_warning("Sfx: sonido desconocido '%s'" % sound)
		return
	player.pitch_scale = randf_range(1.0 - pitch_variation, 1.0 + pitch_variation)
	player.play()
