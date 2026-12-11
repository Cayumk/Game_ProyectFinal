extends Control
const UI = preload("res://scripts/ui.gd")

func _ready() -> void:
    var fondo := TextureRect.new()
    fondo.texture = load("res://assets/images/reference/01_Menu.png")
    fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    fondo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    fondo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
    fondo.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(fondo)

    _zona(Rect2(710, 323, 370, 93), func(): _ir("Historia")).grab_focus()
    _zona(Rect2(750, 429, 288, 63), func(): _ir("Historia"))
    _zona(Rect2(750, 502, 288, 63), _configuracion)
    _zona(Rect2(750, 573, 288, 63), func(): get_tree().quit())

func _ir(escena: String) -> void:
    AudioManager.reproducir("click")
    get_tree().change_scene_to_file("res://scenes/%s.tscn" % escena)

func _zona(r: Rect2, accion: Callable) -> Button:
    var b := Button.new()
    b.position = r.position
    b.size = r.size
    var vacio := StyleBoxEmpty.new()
    var brillo := StyleBoxFlat.new()
    brillo.bg_color = Color(1, 1, 1, 0.18)
    brillo.set_corner_radius_all(18)
    for estado in ["normal", "pressed", "focus"]:
        b.add_theme_stylebox_override(estado, vacio)
    b.add_theme_stylebox_override("hover", brillo)
    b.add_theme_stylebox_override("focus", brillo)
    b.pressed.connect(accion)
    add_child(b)
    return b

func _configuracion() -> void:
    var velo := ColorRect.new()
    velo.color = Color(0, 0, 0, 0.6)
    velo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(velo)
    var centro := CenterContainer.new()
    centro.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    velo.add_child(centro)
    var panel := UI.panel()
    centro.add_child(panel)
    var v := VBoxContainer.new()
    v.add_theme_constant_override("separation", 14)
    panel.add_child(v)
    var sonido := UI.boton("", 300)
    var rotulo := func(): sonido.text = "Sonido: " + ("activado" if AudioManager.sonido_activado else "apagado")
    rotulo.call()
    sonido.pressed.connect(func():
        AudioManager.alternar_sonido()
        rotulo.call())
    v.add_child(sonido)
    var recursos := UI.boton("Recursos de apoyo", 300)
    recursos.pressed.connect(func(): _ir("Recursos"))
    v.add_child(recursos)
    var cerrar := UI.boton("Cerrar", 300)
    cerrar.pressed.connect(velo.queue_free)
    v.add_child(cerrar)
