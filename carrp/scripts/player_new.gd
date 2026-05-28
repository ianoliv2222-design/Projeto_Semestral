extends CharacterBody2D

var can_score = true

@export var left = "p1_left"
@export var right = "p1_right"
@export var down = "p1_down"
@export var up = "p1_up"


var velocidade := Vector2.ZERO

@export var direcao_giro := 8.0
@export var aceleracao := 1000.0
@export var friccao := 0.92
@export var drift := 0.8 

func _ready():
	
	can_score = true

func _physics_process(delta: float) -> void:
	moverse(delta)

func moverse(delta: float):

	
	var giro = Input.get_axis(left, right)
	var acelerando = Input.get_axis(up, down)

	
	if velocidade.length() > 20:

		
		var fator_direcao = -1 if acelerando > 0 else 1

		rotation += giro * direcao_giro * delta * (velocidade.length() / 400.0) * fator_direcao

	
	if acelerando != 0:
		velocidade += transform.x * (-acelerando * aceleracao) * delta

	
	var vel_frente = transform.x * velocidade.dot(transform.x)
	var vel_lado = transform.y * velocidade.dot(transform.y)

	velocidade = vel_frente + (vel_lado * drift)

	
	velocidade *= friccao

	
	velocity = velocidade
	move_and_slide()
