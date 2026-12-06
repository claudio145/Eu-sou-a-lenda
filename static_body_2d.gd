extends StaticBody2D

func tamanho_parede(tamanho: Vector2)->void:
	var forma: = RectangleShape2D.new()
	forma.size = tamanho
	
	$CollisionShape2D.shape = forma
	$ColorRect.size = tamanho
	$ColorRect.position = -tamanho / 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
