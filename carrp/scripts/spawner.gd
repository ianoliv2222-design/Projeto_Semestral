extends Node2D

@export var obstacle_scene: PackedScene
@export var spawn_time := 2.0

func _ready():
	spawn_loop()

func spawn_loop():
	while true:
		await get_tree().create_timer(spawn_time).timeout
		spawn_obstacle()

func spawn_obstacle():
	var obs = obstacle_scene.instantiate()
	obs.position = Vector2(800, 300) # direita da tela
	get_parent().get_node("Obstacles").add_child(obs)
