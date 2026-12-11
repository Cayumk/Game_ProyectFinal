extends Node2D
## Tomás reutilizable en historia y partida. La raíz es Node2D; Area2D queda
## disponible para futuras interacciones, sin ser necesaria para el ahorcado.

@onready var sprite: Sprite2D = $Sprite2D
var progreso := 0.0

const TEXTURAS := [
    preload("res://assets/images/character/tomas_1.png"), # alegre
    preload("res://assets/images/character/tomas_0.png"), # tranquilo
    preload("res://assets/images/character/tomas_2.png"), # preocupado
    preload("res://assets/images/character/tomas_3.png"), # triste
    preload("res://assets/images/character/tomas_4.png"), # agotado
    preload("res://assets/images/character/tomas_5.png"), # esperanzado
    preload("res://assets/images/character/tomas_6.png"), # ojos cerrados
    preload("res://assets/images/character/tomas_7.png")  # sonrisa suave
]

func _ready() -> void:
    sprite.texture = TEXTURAS[0]
    sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

func cambiar_estado(valor: float) -> void:
    progreso = clampf(valor, 0.0, 1.0)
    var indice := 0
    if progreso >= 0.80:
        indice = 4
    elif progreso >= 0.60:
        indice = 3
    elif progreso >= 0.35:
        indice = 2
    elif progreso > 0.05:
        indice = 1
    sprite.texture = TEXTURAS[indice]
    var objetivo := 1.0 - progreso * 0.08
    var tw := create_tween()
    tw.tween_property(sprite, "scale", Vector2(0.72, 0.72) * objetivo, 0.25)

func recuperar() -> void:
    progreso = 0.0
    sprite.texture = TEXTURAS[5]
    var tw := create_tween()
    tw.tween_property(sprite, "scale", Vector2(0.78, 0.78), 0.25)
