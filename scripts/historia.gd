extends Control
const UI = preload("res://scripts/ui.gd")

var indice := 0
var laminas := [
    {"img":"res://assets/images/story/fragmentos_de_un_recuerdo_01.jpg", "titulo":"Fragmentos de un recuerdo · 01", "subtitulo":"Un mundo de colores", "texto":"A Tomás siempre le había gustado pintar. En cada dibujo encontraba una forma de contar lo que sentía y de imaginar nuevos lugares."},
    {"img":"res://assets/images/story/fragmentos_de_un_recuerdo_02.jpg", "titulo":"Fragmentos de un recuerdo · 02", "subtitulo":"Los pequeños momentos", "texto":"También disfrutaba compartir con su familia. Eran momentos sencillos que guardaba con mucho cariño."},
    {"img":"res://assets/images/story/fragmentos_de_un_recuerdo_03.jpg", "titulo":"Fragmentos de un recuerdo · 03", "subtitulo":"Algo empezó a cambiar", "texto":"Con el tiempo, algunas cosas dejaron de entusiasmarlo. Se sentía cansado y le costaba explicar lo que le pasaba."},
    {"img":"res://assets/images/story/fragmentos_de_un_recuerdo_04.jpg", "titulo":"Fragmentos de un recuerdo · 04", "subtitulo":"A veces cuesta hablar", "texto":"Tomás comenzó a aislarse. No era falta de cariño: simplemente no encontraba las palabras para pedir compañía."},
    {"img":"res://assets/images/story/fragmentos_de_un_recuerdo_05.jpg", "titulo":"Fragmentos de un recuerdo · 05", "subtitulo":"Encontrar las palabras", "texto":"Hoy vamos a acompañarlo. Cada palabra puede ayudarnos a comprender mejor lo que siente y cómo estar presentes sin juzgar."}
]
var imagen: TextureRect
var lamina: TextureRect
var subtitulo: Label
var texto: Label
var contador: Label
var siguiente: Button
var anterior: Button
var puntos: HBoxContainer

func _ready() -> void:
    imagen = TextureRect.new()
    imagen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    imagen.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    imagen.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
    imagen.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    imagen.modulate = Color(0.55, 0.5, 0.5)
    add_child(imagen)
    lamina = TextureRect.new()
    lamina.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    lamina.offset_left = 40; lamina.offset_right = -40; lamina.offset_top = 80; lamina.offset_bottom = -205
    lamina.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    lamina.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    lamina.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    add_child(lamina)
    var top := HBoxContainer.new()
    top.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
    top.offset_left = 24; top.offset_right = -24; top.offset_top = 18
    add_child(top)
    var volver := UI.boton("Menú", 120, 20)
    top.add_child(volver)
    volver.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
    top.add_child(Control.new()); top.get_child(1).size_flags_horizontal = Control.SIZE_EXPAND_FILL
    var chip := PanelContainer.new()
    chip.add_theme_stylebox_override("panel", UI.caja())
    top.add_child(chip)
    contador = UI.label("", 18, UI.TINTA)
    contador.autowrap_mode = TextServer.AUTOWRAP_OFF
    chip.add_child(contador)
    var hoja := PanelContainer.new()
    var est := UI.caja(Color(UI.CREMA, 0.96))
    est.set_content_margin_all(18)
    hoja.add_theme_stylebox_override("panel", est)
    hoja.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
    hoja.offset_left = 80; hoja.offset_right = -80; hoja.offset_bottom = -20; hoja.offset_top = -190
    add_child(hoja)
    var columna := VBoxContainer.new()
    hoja.add_child(columna)
    subtitulo = UI.label("", 26, Color("b2453f"))
    columna.add_child(subtitulo)
    texto = UI.label("", 19, UI.TINTA)
    texto.size_flags_vertical = Control.SIZE_EXPAND_FILL
    columna.add_child(texto)
    var pie := HBoxContainer.new()
    columna.add_child(pie)
    anterior = UI.boton("Anterior", 150, 18)
    anterior.custom_minimum_size.y = 40
    pie.add_child(anterior)
    anterior.pressed.connect(_retroceder)
    var hueco := Control.new()
    hueco.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    pie.add_child(hueco)
    siguiente = UI.boton("Siguiente", 190, 18)
    siguiente.custom_minimum_size.y = 40
    pie.add_child(siguiente)
    siguiente.pressed.connect(_avanzar)
    _mostrar()

func _mostrar() -> void:
    var d: Dictionary = laminas[indice]
    var textura: Texture2D = load(d.img)
    imagen.texture = textura
    lamina.texture = textura
    subtitulo.text = d.subtitulo
    texto.text = d.texto
    contador.text = "%d de %d" % [indice + 1, laminas.size()]
    anterior.disabled = indice == 0
    siguiente.text = "Comenzar la aventura" if indice == laminas.size() - 1 else "Siguiente recuerdo"

func _avanzar() -> void:
    AudioManager.reproducir("transition")
    indice += 1
    if indice >= laminas.size():
        get_tree().change_scene_to_file("res://scenes/Game.tscn")
    else:
        _mostrar()

func _retroceder() -> void:
    if indice <= 0:
        return
    AudioManager.reproducir("click")
    indice -= 1
    _mostrar()
