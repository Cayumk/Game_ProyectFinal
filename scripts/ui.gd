extends RefCounted
# Estilo cálido tipo madera/papel, igual al de las ilustraciones.
const CREMA := Color("f8ead2")
const MADERA := Color("8b5a3b")
const TINTA := Color("5b3422")

static func caja(fondo: Color = CREMA, borde: Color = MADERA, radio: int = 14, grosor: int = 3) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fondo
	s.border_color = borde
	s.set_border_width_all(grosor)
	s.set_corner_radius_all(radio)
	s.set_content_margin_all(8)
	s.shadow_color = Color(0.2, 0.1, 0.05, 0.35)
	s.shadow_size = 4
	s.shadow_offset = Vector2(0, 3)
	return s

static func label(texto: String, tam: int = 24, color: Color = Color.WHITE) -> Label:
	var l := Label.new()
	l.text = texto
	l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l

static func boton(texto: String, ancho: float = 250.0, tam: int = 22) -> Button:
	var b := Button.new()
	b.text = texto
	b.custom_minimum_size = Vector2(ancho, 50)
	b.add_theme_font_size_override("font_size", tam)
	b.add_theme_color_override("font_color", TINTA)
	b.add_theme_color_override("font_hover_color", TINTA)
	b.add_theme_color_override("font_pressed_color", TINTA)
	b.add_theme_color_override("font_focus_color", TINTA)
	b.add_theme_color_override("font_disabled_color", Color(TINTA, 0.35))
	b.add_theme_stylebox_override("normal", caja())
	b.add_theme_stylebox_override("hover", caja(Color("fff5e4"), Color("b3784f")))
	b.add_theme_stylebox_override("pressed", caja(Color("ecd3ad")))
	b.add_theme_stylebox_override("focus", caja(Color(0,0,0,0), Color("e58aa0"), 14, 3))
	b.add_theme_stylebox_override("disabled", caja(Color("d9c8b0", 0.75), Color("a98f78", 0.6)))
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	return b

static func panel(color: Color = Color(0.23, 0.14, 0.09, 0.92)) -> PanelContainer:
	var p := PanelContainer.new()
	var s := caja(color, Color("e9c48f"), 18, 3)
	s.set_content_margin_all(22)
	p.add_theme_stylebox_override("panel", s)
	return p
