extends Node2D

const BRICK_SCENE: PackedScene = preload("res://scenes/brick.tscn")

@export_group("Cuadrícula de ladrillos")
@export_range(1, 12) var rows: int = 5
@export_range(1, 18) var columns: int = 14
## Debe coincidir con el CollisionShape2D de brick.tscn.
@export var brick_size: Vector2 = Vector2(64.0, 24.0)
## Separación entre ladrillos, en píxeles.
@export var gap: float = 8.0
## Distancia desde el borde superior de la pantalla hasta la primera fila.
@export var top_margin: float = 80.0

@export_group("Partida")
@export_range(1, 9) var starting_lives: int = 3
@export_range(0, 1000) var starting_score: int = 0

@export_group("Screen shake")
## Trauma al romper un ladrillo.
@export_range(0.0, 1.0) var brick_trauma: float = 0.25
## Trauma al perder una vida.
@export_range(0.0, 1.0) var life_lost_trauma: float = 0.6


var score: int = 0:
	set(value):
		score = value
		_hud.set_score(value)
var _bricks_left: int = 0
var _lives: int = 0:
	set(value):
		_lives = value
		_hud.set_lives(value)

@onready var _ball: Ball = $Ball
@onready var _paddle: Paddle = $Paddle
@onready var _end_screen: EndScreen = $EndScreen
@onready var _pause_menu: PauseMenu = $PauseMenu
@onready var _hud: Hud = $Hud
@onready var _camera: ShakeCamera = $Camera


func _ready() -> void:
	_lives = starting_lives
	score = starting_score
	_ball.serve_on(_paddle)
	_spawn_bricks()


func _spawn_bricks() -> void:
	var viewport_width: float = get_viewport_rect().size.x
	var max_width_size: float = (columns * brick_size.x) + (gap * (columns - 1))

	var start_x: float = (viewport_width - max_width_size) / 2.0

	for row in rows:
		for column in columns: 
			var brick: Brick = BRICK_SCENE.instantiate() as Brick

			var position_x: float = start_x + (brick_size.x * column) + (brick_size.x / 2.0) + (gap * column)
			var position_y: float = top_margin + (brick_size.y * row) + (brick_size.y / 2.0) + (gap * row)

			brick.position = Vector2(
				position_x, 
				position_y
			)

			brick.max_hits = rows - row

			brick.destroyed.connect(_on_brick_destroyed)

			_bricks_left += 1

			add_child(brick)


## Se ejecuta cada vez que un ladrillo emite `destroyed`.
func _on_brick_destroyed(points: int) -> void:
	score += points
	_bricks_left -= 1
	_camera.add_trauma(brick_trauma)

	print("Puntos: %d, Ladrillos restantes: %d" % [score, _bricks_left])

	if _bricks_left <= 0:
		_end_game("¡VICTORIA!")


## Conectada desde el editor a la señal body_entered de DeathZone.
func _on_death_zone_body_entered(body: Node2D) -> void:
	if body is Ball:
		var ball: Ball = body as Ball
		_lives -= 1
		_camera.add_trauma(life_lost_trauma)
		Sfx.play(&"life_lost")
		print("Vidas restantes: %d" % _lives)

		if _lives <= 0:
			_end_game("GAME OVER")
			ball.velocity = Vector2.ZERO
		else:
			ball.serve_on(_paddle)


## Congela la partida y muestra la pantalla final.
func _end_game(title: String) -> void:
	get_tree().paused = true
	var is_new_high_score: bool = SaveData.submit_score(score)
	var subtitle: String = "¡Nuevo récord! %d" % [score] if is_new_high_score else "Puntos: %d · Récord: %d" % [score, SaveData.high_score]
	_end_screen.show_result(title, subtitle)
	_pause_menu.process_mode = Node.PROCESS_MODE_DISABLED
