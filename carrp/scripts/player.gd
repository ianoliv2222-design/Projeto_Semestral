extends CharacterBody2D

@export var speed := 300.0
@export var player_id := 1

@onready var anim = $AnimatedSprite2D

var can_score = true

func _physics_process(delta):
	move()
	
	pass


func move():
	
	var direction = Vector2.ZERO

	# =========================
	# PLAYER 1
	# =========================
	if player_id == 1:

		if Input.is_action_pressed("p1_left"):
			direction.x -= 1

		if Input.is_action_pressed("p1_right"):
			direction.x += 1

		if Input.is_action_pressed("p1_up"):
			direction.y -= 1

		if Input.is_action_pressed("p1_down"):
			direction.y += 1

	# =========================
	# PLAYER 2
	# =========================
	elif player_id == 2:

		if Input.is_action_pressed("p2_left"):
			direction.x -= 1

		if Input.is_action_pressed("p2_right"):
			direction.x += 1

		if Input.is_action_pressed("p2_up"):
			direction.y -= 1

		if Input.is_action_pressed("p2_down"):
			direction.y += 1

	# NORMALIZA
	direction = direction.normalized()

	# MOVIMENTO
	velocity = direction * speed

	move_and_slide()

	# =========================
	# ANIMAÇÕES
	# =========================

	if direction == Vector2.ZERO:
		anim.play("Idle")

	elif direction.x < 0 and direction.y < 0:
		anim.play("UpLeft")

	elif direction.x > 0 and direction.y < 0:
		anim.play("UpRight")

	elif direction.x < 0 and direction.y > 0:
		anim.play("DownLeft")

	elif direction.x > 0 and direction.y > 0:
		anim.play("DownRight")

	elif direction.x < 0:
		anim.play("Left")

	elif direction.x > 0:
		anim.play("Right")

	elif direction.y < 0:
		anim.play("Idle")

	elif direction.y > 0:
		anim.play("Down")
	
	pass
