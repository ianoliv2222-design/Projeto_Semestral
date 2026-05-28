extends Node

func add_point(player_name):

	if player_name == "Player":
		Global.map_score_p1 += 1

	elif player_name == "Player2":
		Global.map_score_p2 += 1
