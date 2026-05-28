extends CanvasLayer

@onready var label_p1_map = $Panel2/Label
@onready var label_p2_map = $Panel2/Label2

func _process(delta):

	label_p1_map.text = "Carro Azul: " + str(Global.map_score_p1)

	label_p2_map.text = "Carro Verde: " + str(Global.map_score_p2)
