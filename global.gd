extends Node

var pontos = 0
var record = 0
# Called when the node enters the scene tree for the first time.
const ARQUIVO = "user://record.save"

func _ready() -> void:
	carregar_record()

func atualizar_pontos(valor) -> void:
	pontos = valor
	if pontos > record:
		record = pontos
		salvar_record()

func salvar_record() -> void:
	var arquivo = FileAccess.open(ARQUIVO, FileAccess.WRITE)
	arquivo.store_32(record)

func carregar_record() -> void:
	if FileAccess.file_exists(ARQUIVO):
		var arquivo = FileAccess.open(ARQUIVO, FileAccess.READ)
		record = arquivo.get_32()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
