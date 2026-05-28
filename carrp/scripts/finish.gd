extends Area2D

@onready var game_manager = $"../GameManager"
@onready var level_controller = $"../LevelController"

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):

	if body.has_method("move_and_slide") and body.can_score:

		if body.name == "Player":
			game_manager.add_point("Player")
			level_controller.player_finished("Player")

		elif body.name == "Player2":
			game_manager.add_point("Player2")
			level_controller.player_finished("Player2")

		body.can_score = false
