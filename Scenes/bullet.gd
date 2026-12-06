extends Area2D

var speed = 500.0
var direction = Vector2.ZERO

func atualizar_animacao():
	if abs(direction.x)> abs(direction.y):
		if direction.x>0:
			$Sprite2D.animation = "direita"
		else:
			$Sprite2D.animation = "esquerda"
	if abs(direction.y)> abs(direction.x):
		if direction.y>0:
			$Sprite2D.animation = "baixo"
		else:
			$Sprite2D.animation = "cima"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	atualizar_animacao()
	position += direction * speed * delta
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		return
	if body.has_method("tomar_dano"):
		body.tomar_dano()
	queue_free()
