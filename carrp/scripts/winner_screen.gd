extends Control

@onready var winner_label = $Label

func _ready():

	if Global.map_score_p1 > Global.map_score_p2:
		winner_label.text = "CARRO AZUL VENCEU!"

	elif Global.map_score_p2 > Global.map_score_p1:
		winner_label.text = "CARRO VERDE VENCEU!"

	else:
		winner_label.text = "EMPATE!"


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		Global.map_score_p1 = 0
		Global.map_score_p2 = 0
		get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_button_pressed():

	Global.map_score_p1 = 0
	Global.map_score_p2 = 0

	get_tree().change_scene_to_file("res://scenes/Main.tscn")
