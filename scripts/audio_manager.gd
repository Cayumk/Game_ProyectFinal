extends Node

var musica: AudioStreamPlayer
var efectos: AudioStreamPlayer
var sonido_activado := true
var volumen_musica := -13.0
var volumen_efectos := -5.0

func _ready() -> void:
    musica = AudioStreamPlayer.new()
    musica.stream = load("res://assets/audio/ambiente.wav")
    musica.volume_db = volumen_musica
    add_child(musica)
    musica.finished.connect(func(): musica.play())
    musica.play()
    efectos = AudioStreamPlayer.new()
    add_child(efectos)

func reproducir(nombre: String) -> void:
    if not sonido_activado or efectos == null:
        return
    var ruta := "res://assets/audio/%s.wav" % nombre
    if ResourceLoader.exists(ruta):
        efectos.stream = load(ruta)
        efectos.volume_db = volumen_efectos
        efectos.play()

func alternar_sonido() -> void:
    sonido_activado = not sonido_activado
    if not sonido_activado and musica:
        musica.stop()
    elif sonido_activado and musica:
        musica.play()
