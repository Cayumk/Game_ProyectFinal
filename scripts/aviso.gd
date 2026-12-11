extends Control
const UI = preload("res://scripts/ui.gd")

func _ready() -> void:
    var bg := ColorRect.new(); bg.color = Color("111a30"); bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); add_child(bg)
    var center := CenterContainer.new(); center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); add_child(center)
    var panel := UI.panel(); panel.custom_minimum_size = Vector2(820, 0); center.add_child(panel)
    var box := VBoxContainer.new(); box.add_theme_constant_override("separation", 18); panel.add_child(box)
    box.add_child(UI.label("Antes de comenzar", 40, Color("ffd27b")))
    box.add_child(UI.label("Esta historia aborda la salud mental y la depresión desde el respeto y la empatía. No sustituye la orientación de profesionales.", 22))
    box.add_child(UI.label("Si algo de lo que aparece aquí se parece a lo que estás viviendo, puedes hablar con alguien de confianza y buscar acompañamiento. No tienes que hacerlo a solas.", 20, Color("d5e4ff")))
    var b := UI.boton("Entiendo · Continuar", 300); box.add_child(b); b.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
    var salir := UI.boton("Salir", 300); box.add_child(salir); salir.pressed.connect(func(): get_tree().quit())
