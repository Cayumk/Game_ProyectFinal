# Fragmentos de un recuerdo

Proyecto de videojuego 2D desarrollado para Godot 4.x. Es una experiencia de palabras y pistas sobre salud mental, depresión, escucha y acompañamiento. La propuesta evita representar la pérdida como muerte: al llegar al límite de errores, Tomás necesita una pausa y el jugador puede volver a intentarlo.

## Cómo abrir y jugar

1. Descomprime `Palabras_para_Tomas.zip` en una carpeta.
2. Abre Godot 4.x.
3. Selecciona **Importar** y abre el archivo `project.godot` de esta carpeta.
4. Espera a que Godot importe las imágenes y los sonidos.
5. Pulsa **F6** para ejecutar la escena actual o **F5** para iniciar el juego completo.

## Controles

- Ratón: seleccionar las letras y los botones.
- Teclado: escribir letras, incluida la Ñ.
- `Esc`: abrir o cerrar la pausa durante la partida.

## Contenido

- Aviso inicial sobre el contenido.
- Menú principal con control de sonido.
- Historia introductoria en viñetas.
- Juego de palabras organizado en tres capítulos y pistas educativas.
- Tomás como escena reutilizable: raíz `Node2D`, `Sprite2D` y `Area2D` con `CollisionShape2D` opcional.
- Cambios de expresión de Tomás según los errores.
- Música ambiental y efectos de interacción, acierto, error y transición.
- Pausa, estadísticas de partida, reintento y pantalla final de recursos.

## Personalización

- `data/words.json`: agrega capítulos, palabras y pistas.
- `scripts/game.gd`: lógica de la partida.
- `scripts/personaje.gd`: estados visuales de Tomás.
- `scripts/historia.gd`: textos y orden de las viñetas.
- `scripts/audio_manager.gd`: música, volumen y efectos.
- `assets/images/`: ilustraciones y sprites.
- `assets/audio/`: sonidos WAV incluidos.

## Nota de verificación

El proyecto se preparó como proyecto editable de Godot 4.x. En este entorno no está instalado el ejecutable de Godot, por lo que no fue posible abrirlo ni ejecutar una prueba de juego dentro del editor. Al abrirlo por primera vez, deja que Godot importe los recursos y revisa la pestaña **Errores**. Los datos de recursos de apoyo pueden variar por municipio; verifica los servicios disponibles en tu localidad antes de publicar el juego.


## Actualización: flujo continuo y panoramas dinámicos

- La aventura ya no presenta niveles ni selección de niveles. Las palabras de todos los bloques de `data/words.json` se recorren como una sola secuencia.
- Cada palabra permite hasta seis errores. Con 0–1 errores se muestra el panorama feliz; con 2–3, el de nostalgia; con 4–6, el panorama triste.
- Al completar una palabra se continúa con la siguiente. Al agotar los intentos aparece la pantalla de derrota y se puede reintentar esa palabra.
- Al completar todas las palabras aparece la pantalla de victoria y después se accede a los recursos de apoyo.
- Las pantallas de referencia proporcionadas se encuentran en `assets/images/reference/`.
- El menú usa anclajes proporcionales para que sus botones se adapten mejor al tamaño de ventana.
