extends CharacterBody2D

const SPEED = 150.0
var direção = Vector2(1,0)
var bala = preload("res://Scenes/bullet_2.tscn")
var timeBullet = 2.5
var timerBullet = 0.0

func _physics_process(delta: float) -> void:
		velocity = SPEED*direção
		atualizar_animacao()
		timerBullet = timerBullet+delta
		if timerBullet>=timeBullet:
			atirar()
			timerBullet = 0.0

		move_and_slide()
		for i in get_slide_collision_count():
			var corpo = get_slide_collision(i).get_collider()
			if corpo != null and corpo.has_method("contaminado"):
				corpo.contaminado()
		if get_slide_collision_count() > 0:
			var angulo = deg_to_rad(randf_range(-60, 60))
			var normal = get_slide_collision(0).get_normal()
			position = position + (normal*2)
			direção = normal.rotated(angulo)
			atualizar_animacao()

func atualizar_animacao():
	if abs(direção.x)> abs(direção.y):
		if direção.x>0:
			$Sprite2D.animation = "direita"
		else:
			$Sprite2D.animation = "esquerda"
	if abs(direção.y)> abs(direção.x):
		if direção.y>0:
			$Sprite2D.animation = "frente"
		else:
			$Sprite2D.animation = "tras"

func atirar():
	var projetil = bala.instantiate()

	get_parent().add_child(projetil)

	projetil.global_position = global_position
	projetil.direction = direção
func tomar_dano():
	get_tree().current_scene.soma_pontos(10)
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("contaminado"):
		body.contaminado()
