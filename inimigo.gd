extends CharacterBody2D

const SPEED = 150.0
var direção = Vector2(1,0)
var bala = preload("res://Scenes/bullet_2.tscn")
var timeBullet = 1.0
var timerBullet = 0.0

func _physics_process(delta: float) -> void:
		velocity = SPEED*direção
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

func atirar():
	var projetil = bala.instantiate()

	get_parent().add_child(projetil)

	projetil.global_position = global_position
	projetil.direction = direção
func tomar_dano():
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("contaminado"):
		body.contaminado()
