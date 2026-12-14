extends Node
## Autoload "SaveData": datos que sobreviven a los cambios de escena y se guardan en disco.

const SAVE_PATH: String = "user://save.cfg"
const SECTION: String = "records"
const KEY_HIGH_SCORE: String = "high_score"

var high_score: int = 0


func _ready() -> void:
	_load()


## Registra el puntaje de una partida. Si supera el récord, lo guarda en disco.
## Devuelve true si es un récord nuevo.
func submit_score(score: int) -> bool:
	if score <= high_score:
		return false
	high_score = score
	_save()
	return true


func _load() -> void:
	var config: ConfigFile = ConfigFile.new()
	var err: Error = config.load(SAVE_PATH)
	if err != OK:
		if err == ERR_FILE_NOT_FOUND:
			push_warning("El archivo %s no existe" % [SAVE_PATH])
		else:
			push_error("No se pudo leer el archivo de configuración en %s: %s" % [SAVE_PATH, error_string(err)])

		return

	var config_value: Variant = config.get_value(SECTION, KEY_HIGH_SCORE, high_score)
	if config_value is int:
		high_score = config_value
	else:
		push_warning("El valor del archivo es incompatible: %s" % [typeof(config_value)])


func _save() -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value(SECTION, KEY_HIGH_SCORE, high_score)
	var err: Error = config.save(SAVE_PATH)
	if err != OK:
		push_error("No se pudo guardar el récord en %s: %s" % [SAVE_PATH, error_string(err)])
