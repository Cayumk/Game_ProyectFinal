extends Control
# El juego ocurre dentro de las ilustraciones: el fondo es la escena completa
# y cambia (feliz -> nostalgia -> triste) a medida que se pierden vidas.
const UI = preload("res://scripts/ui.gd")
const MAX_ERRORES := 5
const LETRAS := "QWERTYUIOPASDFGHJKLÑZXCVBNM"
# Coordenadas en píxeles de cada ilustración (generadas a partir de los dibujos).
# Los fondos "limpios" son las ilustraciones originales con las letras, guiones
# y corazones borrados: el juego dibuja encima exactamente en esos lugares.
const NIVELES := [
	{"img": "feliz", "msg": "El recuerdo conserva sus colores.", "barra": Rect2(204, 14, 104, 30),
	 "palabra": Rect2(312, 107, 163, 55), "pista": Rect2(312, 165, 163, 38),
	 "vidas": [Rect2(332, 17, 30, 29), Rect2(363, 17, 30, 29), Rect2(394, 17, 30, 29), Rect2(425, 17, 30, 29), Rect2(456, 17, 30, 29)],
	 "teclas": [Rect2(157.0, 215, 23, 23), Rect2(186.8, 215, 23, 23), Rect2(216.6, 215, 23, 23), Rect2(246.3, 215, 23, 23), Rect2(276.1, 215, 23, 23), Rect2(305.9, 215, 23, 23), Rect2(335.7, 215, 23, 23), Rect2(365.4, 215, 23, 23), Rect2(395.2, 215, 23, 23), Rect2(425.0, 215, 23, 23), Rect2(157.0, 244, 23, 23), Rect2(186.8, 244, 23, 23), Rect2(216.6, 244, 23, 23), Rect2(246.3, 244, 23, 23), Rect2(276.1, 244, 23, 23), Rect2(305.9, 244, 23, 23), Rect2(335.7, 244, 23, 23), Rect2(365.4, 244, 23, 23), Rect2(395.2, 244, 23, 23), Rect2(425.0, 244, 23, 23), Rect2(178.8, 272, 23, 23), Rect2(208.6, 272, 23, 23), Rect2(238.3, 272, 23, 23), Rect2(268.1, 272, 23, 23), Rect2(297.9, 272, 23, 23), Rect2(327.7, 272, 23, 23), Rect2(357.4, 272, 23, 23), Rect2(387.2, 272, 23, 23)]},
	{"img": "nostalgia", "msg": "La nostalgia empieza a cubrir el paisaje...", "barra": Rect2(210, 16, 96, 30),
	 "palabra": Rect2(303, 116, 157, 48), "pista": Rect2(303, 167, 157, 38),
	 "vidas": [Rect2(320.0, 17, 30, 29), Rect2(350.8, 17, 30, 29), Rect2(381.6, 17, 30, 29), Rect2(412.4, 17, 30, 29), Rect2(443.2, 17, 30, 29)],
	 "teclas": [Rect2(176.0, 216, 23, 23), Rect2(203.8, 216, 23, 23), Rect2(231.6, 216, 23, 23), Rect2(259.3, 216, 23, 23), Rect2(287.1, 216, 23, 23), Rect2(314.9, 216, 23, 23), Rect2(342.7, 216, 23, 23), Rect2(370.4, 216, 23, 23), Rect2(398.2, 216, 23, 23), Rect2(426.0, 216, 23, 23), Rect2(176.0, 244, 23, 23), Rect2(203.8, 244, 23, 23), Rect2(231.6, 244, 23, 23), Rect2(259.3, 244, 23, 23), Rect2(287.1, 244, 23, 23), Rect2(314.9, 244, 23, 23), Rect2(342.7, 244, 23, 23), Rect2(370.4, 244, 23, 23), Rect2(398.2, 244, 23, 23), Rect2(426.0, 244, 23, 23), Rect2(195.3, 273, 23, 23), Rect2(223.1, 273, 23, 23), Rect2(250.8, 273, 23, 23), Rect2(278.6, 273, 23, 23), Rect2(306.4, 273, 23, 23), Rect2(334.2, 273, 23, 23), Rect2(361.9, 273, 23, 23), Rect2(389.7, 273, 23, 23)]},
	{"img": "triste", "msg": "Todo se ha vuelto gris. No te rindas.", "barra": Rect2(210, 16, 108, 30),
	 "palabra": Rect2(313, 118, 158, 50), "pista": Rect2(313, 171, 158, 38),
	 "vidas": [Rect2(338, 18, 30, 29), Rect2(368, 18, 30, 29), Rect2(398, 18, 30, 29), Rect2(428, 18, 30, 29), Rect2(458, 18, 30, 29)],
	 "teclas": [Rect2(196.0, 216, 23, 23), Rect2(222.7, 216, 23, 23), Rect2(249.3, 216, 23, 23), Rect2(276.0, 216, 23, 23), Rect2(302.7, 216, 23, 23), Rect2(329.3, 216, 23, 23), Rect2(356.0, 216, 23, 23), Rect2(382.7, 216, 23, 23), Rect2(409.3, 216, 23, 23), Rect2(436.0, 216, 23, 23), Rect2(196.0, 244, 23, 23), Rect2(222.7, 244, 23, 23), Rect2(249.3, 244, 23, 23), Rect2(276.0, 244, 23, 23), Rect2(302.7, 244, 23, 23), Rect2(329.3, 244, 23, 23), Rect2(356.0, 244, 23, 23), Rect2(382.7, 244, 23, 23), Rect2(409.3, 244, 23, 23), Rect2(436.0, 244, 23, 23), Rect2(218.2, 273, 23, 23), Rect2(244.8, 273, 23, 23), Rect2(271.5, 273, 23, 23), Rect2(298.2, 273, 23, 23), Rect2(324.8, 273, 23, 23), Rect2(351.5, 273, 23, 23), Rect2(378.2, 273, 23, 23), Rect2(404.8, 273, 23, 23)]},
]
# Pantallas finales: zona del botón dibujado y zona para el texto extra.
const FIN_GANA := {"img": "07_pantalla_victoria", "boton": Rect2(92, 184, 128, 46), "info": Rect2(40, 4, 220, 26)}
const FIN_PIERDE := {"img": "08_pantalla_derrota", "boton": Rect2(178, 162, 112, 46), "info": Rect2(150, 212, 170, 26)}

var palabras: Array = []
var indice_palabra := 0
var palabra := ""
var pista := ""
var descubiertas: Array[String] = []
var errores := 0
var terminado := false
var pausado := false
var botones: Dictionary = {}
var total_aciertos := 0
var total_errores := 0
var nivel := -1
var zonas: Dictionary = {}
var fondo: TextureRect
var fondo_viejo: TextureRect
var corazones: Array[TextureRect] = []
var teclas: Array[Button] = []
var tex_lleno: Texture2D
var tex_vacio: Texture2D
var label_palabra: Label
var label_pista: Label
var label_aviso: Label
var boton_pista: Button
var capa_fin: Control
var fin_borroso: TextureRect
var fin_img: TextureRect
var fin_boton: Button
var fin_info: Label
var fin_datos: Dictionary = {}
var panel_pausa: PanelContainer

func _ready() -> void:
	_cargar_palabras()
	_crear_interfaz()
	resized.connect(_colocar_todo)
	if palabras.is_empty():
		label_pista.text = "No se pudieron cargar las palabras."
		return
	_nueva_palabra()

func _cargar_palabras() -> void:
	var archivo := FileAccess.open("res://data/words.json", FileAccess.READ)
	if archivo == null:
		return
	var datos = JSON.parse_string(archivo.get_as_text())
	if datos is Array:
		for bloque in datos:
			if bloque is Dictionary:
				for item in bloque.get("palabras", []):
					if item is Dictionary:
						palabras.append(item)

func _tex(nombre: String) -> Texture2D:
	return load("res://assets/images/reference/%s.png" % nombre)

func _tex_juego(nombre: String) -> Texture2D:
	return load("res://assets/images/game/%s.png" % nombre)

func _fuente() -> void:
	var f := FontVariation.new()
	f.base_font = load("res://assets/fonts/Fredoka.ttf")
	f.variation_opentype = {TextServerManager.get_primary_interface().name_to_tag("wght"): 600}
	var t := Theme.new()
	t.default_font = f
	theme = t

func _estilo_tecla(tex: Texture2D, tinte: Color) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = tex
	s.modulate_color = tinte
	return s

func _hoja(alfa: float = 1.0) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", UI.caja(Color(UI.CREMA, alfa)))
	add_child(p)
	return p

func _imagen(modo: int) -> TextureRect:
	var t := TextureRect.new()
	t.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = modo
	t.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return t

func _crear_interfaz() -> void:
	fondo = _imagen(TextureRect.STRETCH_SCALE)
	add_child(fondo)
	fondo_viejo = _imagen(TextureRect.STRETCH_SCALE)
	add_child(fondo_viejo)

	_fuente()
	tex_lleno = _tex_juego("corazon_lleno")
	tex_vacio = _tex_juego("corazon_vacio")
	for i in MAX_ERRORES:
		var c := TextureRect.new()
		c.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		c.stretch_mode = TextureRect.STRETCH_SCALE
		c.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(c)
		corazones.append(c)

	var barra := HBoxContainer.new()
	barra.add_theme_constant_override("separation", 8)
	add_child(barra)
	var menu := UI.boton("Menú", 0, 16)
	menu.custom_minimum_size = Vector2(0, 0)
	menu.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
	barra.add_child(menu)
	var pausa := UI.boton("Pausa", 0, 16)
	pausa.custom_minimum_size = Vector2(0, 0)
	pausa.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	pausa.pressed.connect(_alternar_pausa)
	barra.add_child(pausa)
	zonas["barra"] = barra

	label_palabra = UI.label("", 34, UI.TINTA)
	label_palabra.autowrap_mode = TextServer.AUTOWRAP_OFF
	add_child(label_palabra)
	zonas["palabra"] = label_palabra

	label_pista = UI.label("", 13, Color("7a5440"))
	label_pista.clip_text = true
	var ep := UI.caja(Color(UI.CREMA, 0.92), UI.MADERA, 10, 2)
	ep.set_content_margin_all(4)
	label_pista.add_theme_stylebox_override("normal", ep)
	add_child(label_pista)
	zonas["pista"] = label_pista

	# 27 letras + la tecla "?" (revelar una letra), sobre las fichas del dibujo.
	for letra in LETRAS + "?":
		var b := Button.new()
		b.text = letra
		b.focus_mode = Control.FOCUS_NONE
		b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		b.add_theme_font_size_override("font_size", 30)
		for estado in ["font_color", "font_hover_color", "font_pressed_color"]:
			b.add_theme_color_override(estado, UI.TINTA)
		b.add_theme_color_override("font_disabled_color", Color(UI.TINTA, 0.45))
		add_child(b)
		teclas.append(b)
		if letra == "?":
			boton_pista = b
			b.tooltip_text = "Revelar una letra"
			b.pressed.connect(_usar_pista)
		else:
			botones[letra] = b
			b.pressed.connect(_on_letra.bind(letra))

	label_aviso = UI.label("", 26, Color.WHITE)
	label_aviso.add_theme_color_override("font_outline_color", Color("3b2418"))
	label_aviso.add_theme_constant_override("outline_size", 8)
	label_aviso.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	label_aviso.offset_left = -400; label_aviso.offset_right = 400
	label_aviso.offset_top = 150; label_aviso.offset_bottom = 195
	label_aviso.modulate.a = 0
	add_child(label_aviso)

	capa_fin = Control.new()
	capa_fin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	capa_fin.visible = false
	add_child(capa_fin)
	fin_borroso = _imagen(TextureRect.STRETCH_KEEP_ASPECT_COVERED)
	fin_borroso.modulate = Color(0.45, 0.4, 0.42)
	capa_fin.add_child(fin_borroso)
	fin_img = _imagen(TextureRect.STRETCH_KEEP_ASPECT_CENTERED)
	capa_fin.add_child(fin_img)
	fin_boton = Button.new()
	fin_boton.flat = true
	fin_boton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	fin_boton.add_theme_stylebox_override("focus", UI.caja(Color(0,0,0,0), Color("e58aa0"), 14, 3))
	fin_boton.pressed.connect(_accion_fin)
	capa_fin.add_child(fin_boton)
	fin_info = UI.label("", 20, UI.TINTA)
	fin_info.autowrap_mode = TextServer.AUTOWRAP_OFF
	fin_info.clip_text = true
	var est := UI.caja(Color(UI.CREMA, 0.95), UI.MADERA, 12, 2)
	est.set_content_margin_all(4)
	fin_info.add_theme_stylebox_override("normal", est)
	capa_fin.add_child(fin_info)

	panel_pausa = UI.panel()
	panel_pausa.set_anchors_preset(Control.PRESET_CENTER)
	panel_pausa.anchor_left = 0.3; panel_pausa.anchor_right = 0.7
	panel_pausa.anchor_top = 0.36; panel_pausa.anchor_bottom = 0.64
	panel_pausa.visible = false
	add_child(panel_pausa)
	var pb := VBoxContainer.new()
	pb.alignment = BoxContainer.ALIGNMENT_CENTER
	pb.add_theme_constant_override("separation", 14)
	panel_pausa.add_child(pb)
	pb.add_child(UI.label("Respira. Puedes continuar cuando quieras.", 22, UI.CREMA))
	var reanudar := UI.boton("Volver al recuerdo", 250)
	reanudar.pressed.connect(_alternar_pausa)
	pb.add_child(reanudar)

# Posición y escala de la ilustración en pantalla. El juego se estira a toda
# la ventana (sin recortes); las pantallas finales se ven completas y centradas.
func _marco(tex: Texture2D, estirar: bool) -> Array:
	var t := tex.get_size()
	if estirar:
		return [Vector2.ZERO, size / t]
	var e: float = min(size.x / t.x, size.y / t.y)
	return [(size - t * e) / 2.0, Vector2(e, e)]

func _poner(c: Control, r: Rect2, m: Array) -> void:
	c.position = m[0] + r.position * m[1]
	c.size = r.size * m[1]

func _colocar_todo() -> void:
	if nivel >= 0:
		var n: Dictionary = NIVELES[nivel]
		var m := _marco(fondo.texture, true)
		for k in zonas:
			_poner(zonas[k], n[k], m)
		for i in corazones.size():
			_poner(corazones[i], n.vidas[i], m)
		for i in teclas.size():
			_poner(teclas[i], n.teclas[i], m)
	if capa_fin.visible and fin_img.texture:
		var m2 := _marco(fin_img.texture, false)
		_poner(fin_boton, fin_datos.boton, m2)
		_poner(fin_info, fin_datos.info, m2)

func _pintar_teclas() -> void:
	var tex := _tex_juego("tecla_" + NIVELES[nivel].img)
	for b in teclas:
		var tinte := Color.WHITE
		if b != boton_pista and descubiertas.has(b.text):
			tinte = Color("bfe6b0") if palabra.contains(b.text) else Color(0.55, 0.5, 0.5, 0.6)
		elif b == boton_pista and b.disabled:
			tinte = Color(0.55, 0.5, 0.5, 0.6)
		b.add_theme_stylebox_override("normal", _estilo_tecla(tex, tinte))
		b.add_theme_stylebox_override("hover", _estilo_tecla(tex, Color(1.08, 1.05, 0.95)))
		b.add_theme_stylebox_override("pressed", _estilo_tecla(tex, Color(0.85, 0.8, 0.72)))
		b.add_theme_stylebox_override("disabled", _estilo_tecla(tex, tinte))

func _nueva_palabra() -> void:
	if indice_palabra >= palabras.size():
		_mostrar_victoria()
		return
	var d: Dictionary = palabras[indice_palabra]
	palabra = String(d.get("palabra", "AYUDA")).to_upper()
	pista = String(d.get("pista", "Cada persona merece ser escuchada."))
	errores = 0
	terminado = false
	descubiertas.clear()
	capa_fin.visible = false
	boton_pista.disabled = false
	for letra in botones:
		botones[letra].disabled = false
	label_pista.text = pista
	_actualizar_ui()
	_actualizar_panorama()

func _usar_pista() -> void:
	if terminado or pausado or boton_pista.disabled:
		return
	for letra in palabra:
		if not descubiertas.has(letra):
			descubiertas.append(letra)
			if botones.has(letra):
				botones[letra].disabled = true
			boton_pista.disabled = true
			AudioManager.reproducir("correct")
			_actualizar_ui()
			_revisar_fin()
			return
	boton_pista.disabled = true

func _on_letra(letra: String) -> void:
	if terminado or pausado or descubiertas.has(letra):
		return
	descubiertas.append(letra)
	botones[letra].disabled = true
	if not palabra.contains(letra):
		errores += 1
		total_errores += 1
		AudioManager.reproducir("wrong")
	else:
		AudioManager.reproducir("correct")
	_actualizar_ui()
	_actualizar_panorama()
	_revisar_fin()

func _unhandled_key_input(event: InputEvent) -> void:
	if not (event is InputEventKey) or not event.pressed or event.echo:
		return
	if event.keycode == KEY_ESCAPE:
		_alternar_pausa()
		return
	if pausado or terminado:
		return
	if event.unicode > 0:
		var c := String.chr(event.unicode).to_upper()
		if botones.has(c) and not botones[c].disabled:
			_on_letra(c)

func _actualizar_ui() -> void:
	var texto := ""
	for c in palabra:
		texto += (c if descubiertas.has(c) else "_") + " "
	label_palabra.text = texto.strip_edges()
	label_palabra.add_theme_font_size_override("font_size", 36 if palabra.length() <= 8 else 28)
	for i in corazones.size():
		corazones[i].texture = tex_lleno if i < MAX_ERRORES - errores else tex_vacio
	if nivel >= 0:
		_pintar_teclas()

func _actualizar_panorama() -> void:
	var nuevo := 0 if errores < 2 else (1 if errores < 4 else 2)
	if nuevo == nivel:
		_pintar_teclas()
		return
	if nivel >= 0:
		# Fundido suave entre un ambiente y el siguiente.
		fondo_viejo.texture = fondo.texture
		fondo_viejo.modulate.a = 1.0
		create_tween().tween_property(fondo_viejo, "modulate:a", 0.0, 1.2)
		_aviso(NIVELES[nuevo].msg)
		AudioManager.reproducir("transition")
	nivel = nuevo
	fondo.texture = _tex_juego(NIVELES[nivel].img + "_limpio")
	_pintar_teclas()
	_colocar_todo()

func _aviso(t: String) -> void:
	label_aviso.text = t
	var tw := create_tween()
	tw.tween_property(label_aviso, "modulate:a", 1.0, 0.4)
	tw.tween_interval(2.0)
	tw.tween_property(label_aviso, "modulate:a", 0.0, 0.6)

func _mostrar_fin(datos: Dictionary, info: String) -> void:
	fin_datos = datos
	var t := _tex(datos.img)
	fin_img.texture = t
	fin_borroso.texture = t
	fin_info.text = info
	capa_fin.visible = true
	_colocar_todo()

func _revisar_fin() -> void:
	for c in palabra:
		if not descubiertas.has(c):
			if errores >= MAX_ERRORES:
				terminado = true
				AudioManager.reproducir("wrong")
				_mostrar_fin(FIN_PIERDE, "La palabra era: %s" % palabra)
			return
	terminado = true
	total_aciertos += 1
	AudioManager.reproducir("success")
	_mostrar_fin(FIN_GANA, "Encontraste: %s" % palabra)

func _mostrar_victoria() -> void:
	terminado = true
	_mostrar_fin(FIN_GANA, "¡Recuperaste todos los recuerdos!")

func _accion_fin() -> void:
	if indice_palabra >= palabras.size():
		get_tree().change_scene_to_file("res://scenes/Recursos.tscn")
		return
	if errores < MAX_ERRORES:
		indice_palabra += 1
	_nueva_palabra()

func _alternar_pausa() -> void:
	pausado = not pausado
	panel_pausa.visible = pausado
