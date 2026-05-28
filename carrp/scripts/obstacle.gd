extends Area2D

@export var speed := 100

func _ready():
	#body_entered.connect(_on_body_entered)
	pass

func _process(delta):

	position.y += speed * delta

	
	if position.y > 700:
		queue_free()

func _on_body_entered(body):

	if body.name == "Player" or body.name == "Player2":

		print(body.name + " bateu!")
