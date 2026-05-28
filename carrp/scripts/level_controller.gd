extends Node2D

@export var next_level: PackedScene

var changing_level = false

func player_finished(player_name):

	if changing_level:
		return

	changing_level = true

	if next_level:
		get_tree().call_deferred("change_scene_to_packed" , next_level)
