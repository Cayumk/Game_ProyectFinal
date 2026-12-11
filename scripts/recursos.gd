extends Control
const UI = preload("res://scripts/ui.gd")

func _ready() -> void:
    var bg := ColorRect.new(); bg.color = Color("182b3c"); bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); add_child(bg)
    var center := CenterContainer.new(); center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); add_child(center)
    var panel := UI.panel(); panel.custom_minimum_size = Vector2(900,0); center.add_child(panel)
    var v := VBoxContainer.new(); v.add_theme_constant_override("separation",16); panel.add_child(v)
    v.add_child(UI.label("Tomás no está solo",42,Color("ffd27b")))
    v.add_child(UI.label("Acompañar empieza por escuchar sin juzgar. Si tú o alguien cercano necesita apoyo, busca ayuda de una persona de confianza o de un profesional.",20))
    v.add_child(UI.label("COLOMBIA · RECURSOS DE ORIENTACIÓN",20,Color("b9d6ff")))
    v.add_child(UI.label("Línea 106: orientación en salud mental en las ciudades donde está habilitada.\nLínea 123: emergencias.\nTambién puedes acudir a tu EPS, centro de salud o urgencias si hay riesgo inmediato.",20))
    v.add_child(UI.label("Los servicios y horarios pueden variar según el municipio. Verifica la disponibilidad local.",16,Color("c4cce0")))
    var b := UI.boton("Volver al menú",300); v.add_child(b); b.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
