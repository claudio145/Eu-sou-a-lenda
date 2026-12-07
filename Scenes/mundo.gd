extends Node2D

@export var paredes_cena: PackedScene
@export var inimigo_cena: PackedScene
@export var inimigo2_cena: PackedScene

var inimigosmax = 5
var inimigosmin = 3
var qtd_inimigos
var tamanho_inimigo = 81.0
var inimigosmax2 = 2
var inimigosmin2 = 1
var qtd_inimigos2
var tentativas = 0
var pontos = 0

var lar_max = 350
var lar_mim = 150

var alt_max = 45
var alt_mim = 30

var maxx = 1528
var minx = 8

var maxx2 = 1447
var minx2 = 89

var maxy = 759
var miny = 9

var maxy2 = 678
var miny2 = 90

var proibido = [Rect2(0,304,344,386),Rect2(1257,15,344,386),Rect2(1394,357,173,251)]
var area_jogo = Rect2(8,9,1520,750)
var permitido = false

const espaço:= 162.0
var aceitas: Array[Rect2] = []

func soma_pontos(valor):
	pontos = pontos + valor
	global.atualizar_pontos(pontos)

func _ready() -> void:
	global.pontos = 0
	gerar_paredes()
	gerar_inimigos()
	gerar_inimigos2()
	
func gerar_paredes() -> void:
	for i in 5:
		tentativas = 0
		var x
		var y
		var largura
		var altura
		var parede
		var retangulo: Rect2
		var girada = randf()<0.5
		
		permitido = false
		while permitido == false and tentativas <100:
			largura = randf_range(lar_max,lar_mim)
			altura = randf_range(alt_max,alt_mim)
			x = randf_range(maxx,minx)
			y = randf_range(maxy,miny)
			tentativas = tentativas+1
			if girada:
				retangulo = Rect2(x - altura / 2, y - largura / 2, altura, largura)
			else:
				retangulo = Rect2(x - largura / 2, y - altura / 2, largura, altura)
			permitido = true
			for area in proibido:
				if retangulo.intersects (area):
					permitido = false
			for outra in aceitas:
				if retangulo.grow(espaço).intersects(outra):
					permitido = false
			if not area_jogo.encloses(retangulo):
				permitido = false
		if permitido:
			aceitas.append(retangulo)		
			parede = paredes_cena.instantiate()
			$Paredes.add_child(parede)
			parede.position = Vector2(x,y)
			parede.tamanho_parede(Vector2(largura,altura))
			if girada:
				parede.rotation_degrees = 90
			
		
func gerar_inimigos() -> void:
	qtd_inimigos = randi_range(inimigosmin,inimigosmax)
	for i in qtd_inimigos:
		tentativas = 0
		var pos: Vector2
		
		permitido = false
		while permitido == false and tentativas <100:
			pos = Vector2(randf_range(minx2, maxx2), randf_range(miny2, maxy2))
			tentativas = tentativas+1
			permitido = true
			for area in proibido:
				if area.grow(tamanho_inimigo).has_point(pos):
					permitido = false
			for parede_rect in aceitas:
				if parede_rect.grow(tamanho_inimigo).has_point(pos):
					permitido = false
		if permitido:
			var inimigo = inimigo_cena.instantiate()
			$Inimigo.add_child(inimigo)	
			inimigo.position = pos	
				
func gerar_inimigos2() -> void:
	qtd_inimigos2 = randi_range(inimigosmin2,inimigosmax2)
	for i in qtd_inimigos2:
		tentativas = 0
		var pos: Vector2
		
		permitido = false
		while permitido == false and tentativas < 100:
			pos = Vector2(randf_range(minx2, maxx2), randf_range(miny2, maxy2))
			tentativas = tentativas+1
			permitido = true
			for area in proibido:
				if area.grow(tamanho_inimigo).has_point(pos):
					permitido = false
			for parede_rect in aceitas:
				if parede_rect.grow(tamanho_inimigo).has_point(pos):
					permitido = false
		if permitido:
			var inimigo2 = inimigo2_cena.instantiate()
			$Inimigo2.add_child(inimigo2)	
			inimigo2.position = pos			
func gerar_sala() -> void:
	for filho in $Paredes.get_children():
		filho.queue_free()
	for filho in $Inimigo.get_children():
		filho.queue_free()
	for filho in $Inimigo2.get_children():
		filho.queue_free()
	for r in aceitas:
		if not area_jogo.encloses(r):
			print("PAREDE FORA: ", r)
	aceitas.clear()
	gerar_paredes()
	gerar_inimigos()
	gerar_inimigos2()
	$chao.modulate = Color.from_hsv(randf(), 0.35, 1.0)
	
		
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$HUD/vidas.text = "Vidas: " + str(max($player.vidas, 0))
	$HUD2/Pontos.text = "Pontos: " + str(pontos)

func _on_porta_body_entered(body: Node2D) -> void:
	print("Porta tocada por: ", body.name)
	if body == $player:
		soma_pontos(50)
		gerar_sala()
		$player.position = Vector2(62.0, 437.0)
