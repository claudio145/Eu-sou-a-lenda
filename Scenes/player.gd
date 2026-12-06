extends CharacterBody2D

const SPEED = 300.0
var direção = Vector2(1,0)
var bala = preload("res://Scenes/bullet.tscn")
var vidas = 6
var alvo = global_position 

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if Input.is_action_pressed("ir_direita"):
		velocity.x = SPEED
		velocity.y = 0
		direção = Vector2(1,0)
		atualizar_animacao()
	elif Input.is_action_pressed("ir_esquerd"):
		velocity.x = -SPEED
		velocity.y=0
		direção = Vector2(-1,0)
		atualizar_animacao()
	else:
		velocity.x=0
	if Input.is_action_pressed("ir_frente"):
		velocity.y = -SPEED
		velocity.x = 0
		direção = Vector2(0,-1)
		atualizar_animacao()
	elif Input.is_action_pressed("ir_tras"):
		velocity.y = SPEED
		velocity.x=0
		direção = Vector2(0,1)
		atualizar_animacao()
	else:
		velocity.y=0
	if Input.is_action_just_pressed("atirar"):
		atirar()
	if velocity == Vector2.ZERO:
		$Sprite2D.stop()
		$Sprite2D.frame = 0
	else:
		$Sprite2D.play()


	move_and_slide()
	
func atualizar_animacao():
	if direção == Vector2(1, 0):
		$Sprite2D.animation = "direita"
	elif direção == Vector2(-1, 0):
		$Sprite2D.animation = "esquerda"
	elif direção == Vector2(0,-1):
		$Sprite2D.animation = "tras"
	elif direção == Vector2(0,1):
		$Sprite2D.animation = "frente"

func atirar():
	var projetil = bala.instantiate()

	get_parent().add_child(projetil)

	projetil.global_position = global_position
	projetil.direction = direção
func tomar_dano():
	vidas= vidas - 1
	print("Vidas: ", vidas)
	if vidas <= 0:
		var erro = get_tree().change_scene_to_file("res://Scenes/restart.tscn")
		print("Troca de cena: ", erro)
		queue_free()
func contaminado():
	if not is_inside_tree():
		return
	vidas = vidas - vidas
	if vidas <= 0:
		var erro = get_tree().change_scene_to_file("res://Scenes/restart.tscn")
		print("Troca de cena: ", erro)
		queue_free()
