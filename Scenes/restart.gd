extends Control

# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _ready() -> void:
	$ColorRect/VBoxContainer/Label2.text = "score da partida: " + str(global.pontos)
	$ColorRect/VBoxContainer/Label3.text = "record: " + str(global.record)

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/start.tscn")
