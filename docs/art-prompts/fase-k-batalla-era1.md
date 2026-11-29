# Fase K: Fondo de batalla de la Era 1 (5 capas con parallax)
Estilo: sin acuarela ni toques de pincel, ilustración de cuento limpia con sombreado suave. Las capas se apilan en este orden (de atrás hacia delante) y se mueven a distinta velocidad con la cámara: **cielo 10 % → lejos 25 % → medio 50 % → suelo 100 % → frente 100 %**. El campo de batalla mide 3 pantallas de ancho; las capas son 16:9 y el juego las escala a la altura de la pantalla.
Regla de oro: las unidades pisan al **58 % de la altura**; el camino del suelo debe estar exactamente ahí, y la capa frontal no debe tapar la franja del 22 % al 80 %.
Orden de trabajo: 1) K-001 (escena); 2) adjúntala en cada capa K-002 a K-006 dentro del mismo chat; 3) sube solo las capas (y el icono) a `art-inbox/`. Si una capa sale con la línea del camino en otra altura, dilo y la ajusto por código.

### K-001 · Escena de referencia, Era 1 (no se sube al juego)
- **Tipo:** Imagen de referencia (solo para adjuntar en Gemini; NO la subas a art-inbox)
- **Descripción de la imagen:** Valle prehistórico completo con cielo, volcán, helechos y un camino de tierra horizontal al 58 % de la altura.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** imagen completa; sin personajes, texto ni interfaz
- **Dónde se usa:** Sirve para que las 5 capas siguientes salgan coherentes. Elige la mejor y guárdala en tu computadora, adjúntala en cada capa. No se usa en el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `(local) bg_era1_scene.png`

```text
A prehistoric Stone Age valley ('Dino Valley') for a side-scrolling 2D battle game, wide horizontal 16:9 composition, seen straight from the side with no perspective tilt. Layers from back to front: a warm dawn sky with a big pale sun and a few soft clouds; far away a smoking volcano and misty lilac-blue hills with tall conifer silhouettes; in the middle distance giant tree ferns, mossy boulders and the silhouette of a long-necked dinosaur grazing; a flat dirt path running horizontally across the whole image, centered at 58% of the image height and about 12% of the height thick, with grassy banks just above and below it; the lower 35% is calm grass with very little detail; a few big fern leaves frame the very bottom corners. No characters, no animals in the foreground, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-002 · Capa de cielo, Era 1
- **Tipo:** Capa de fondo (imagen completa, sin transparencia)
- **Descripción de la imagen:** Solo el cielo del amanecer prehistórico, sin tierra ni horizonte.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** sin transparencia; la imagen llena todo el lienzo
- **Dónde se usa:** Capa más lejana del fondo de batalla; se mueve al 10 % de la velocidad de la cámara. Todo lo demás se dibuja encima.
- **Referencia a adjuntar:** `bg_era1_scene.png` (K-001)
- **Archivo de salida:** `bg_era1_sky.png`

```text
Draw ONLY the sky layer of the attached reference scene. A warm Stone Age dawn sky filling the whole canvas edge to edge: a soft gradient from pale golden-yellow near the bottom through warm peach to a gentle teal-blue at the top, a big pale low sun, a few soft rounded clouds, a tiny flock of three distant pterosaur silhouettes. No ground, no hills, no volcano, no trees, no horizon line, no text. The bottom 40% is a plain soft warm haze because other layers cover it. Keep the same colors as the reference. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-003 · Capa lejana (volcán y colinas), Era 1
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Volcán humeante y colinas azuladas con coníferas, en bruma.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba de las colinas, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Segunda capa; se mueve al 25 %. Por encima de las colinas queda magenta (transparente) para ver el cielo.
- **Referencia a adjuntar:** `bg_era1_scene.png` (K-001)
- **Archivo de salida:** `bg_era1_far.png`

```text
Draw ONLY the far-distance layer of the attached reference scene. A smoking volcano with a curl of grey smoke and misty lilac-blue rolling hills with tall conifer tree silhouettes, all in soft atmospheric haze with low contrast. The hills occupy the vertical band from 28% to 58% of the image height and everything below their silhouette is filled solid with the same hill color all the way down to the bottom edge. Everything above the hills is one perfectly flat solid magenta (#FF00FF). No sky, no clouds, no sun, no path, no foreground, no text. Do not use magenta or pink anywhere on the hills. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-004 · Capa media (helechos y rocas), Era 1
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Helechos arbóreos gigantes, rocas con musgo y la silueta lejana de un dinosaurio de cuello largo.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Tercera capa; se mueve al 50 %. Arriba, magenta (transparente).
- **Referencia a adjuntar:** `bg_era1_scene.png` (K-001)
- **Archivo de salida:** `bg_era1_mid.png`

```text
Draw ONLY the middle-distance layer of the attached reference scene. Giant tree ferns, mossy boulders, bushes and the soft silhouette of a long-necked dinosaur grazing far away, in medium contrast and slightly hazy, from 38% to 62% of the image height, with the ground under them filled solid dark green all the way down to the bottom edge. Everything above the plants and above the ground is one perfectly flat solid magenta (#FF00FF). No sky, no volcano, no dirt path, no foreground, no characters, no text. Do not use magenta or pink anywhere on the plants. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-005 · Capa del suelo con el camino, Era 1
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Camino de tierra horizontal al 58 % de la altura, taludes de hierba y pasto liso abajo.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba del talud (48 %), magenta plano; el camino debe quedar exactamente centrado al 58 %
- **Dónde se usa:** Cuarta capa; se mueve al 100 % (igual que las unidades). Las unidades caminan sobre el camino: su línea de pies está al 58 % de la altura. Lo de abajo lo tapan las cartas del HUD.
- **Referencia a adjuntar:** `bg_era1_scene.png` (K-001)
- **Archivo de salida:** `bg_era1_ground.png`

```text
Draw ONLY the ground layer of the attached reference scene. A flat dirt path running perfectly horizontally across the whole image, its center line exactly at 58% of the image height and about 12% of the height thick, with a few small pebbles and wheel-like footprints on it; a thin grassy bank just above the path (starting at 48% of the height) and a thin grassy bank below it, then calm plain grass filling solid down to the bottom edge with very little detail and a few tiny flowers only near the left and right edges. Everything above the grassy bank (above 48% of the height) is one perfectly flat solid magenta (#FF00FF). No sky, no trees, no ferns, no rocks on the path, no characters, no text. Do not use magenta or pink anywhere on the ground. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-006 · Capa frontal (hojas en primer plano), Era 1
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Hojas grandes de helecho y plantas solo en los bordes superior e inferior.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** todo lo que no sea hoja, magenta plano; la franja central, vacía
- **Dónde se usa:** Quinta capa; se mueve al 100 % y se dibuja ENCIMA de las unidades. Por eso la franja central (25-78 % de la altura) debe quedar completamente vacía.
- **Referencia a adjuntar:** `bg_era1_scene.png` (K-001)
- **Archivo de salida:** `bg_era1_front.png`

```text
Draw ONLY the foreground overlay layer of the attached reference scene. A few big fern leaves and broad prehistoric plant leaves, slightly darker and bolder than the rest, hanging in from the top corners of the image (above 22% of the height) and growing up from the bottom edge (below 80% of the height), sparse and well spaced. The entire middle band of the image between 22% and 80% of the height must be completely empty. Everything that is not a leaf is one perfectly flat solid magenta (#FF00FF). No sky, no ground, no path, no characters, no text. Do not use magenta or pink anywhere on the leaves. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### K-007 · Icono de botón centrar cámara
- **Tipo:** Sprite estático (recortado sobre fondo de color)
- **Descripción de la imagen:** Mira (punto de mira) dorada con una flecha pequeña hacia la izquierda.
- **Tamaño / proporción:** 1:1, 1024x1024 px (el pipeline deja máx. 128 px de lado)
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios
- **Dónde se usa:** Botón redondo a la derecha del carril de batalla que devuelve la cámara a la acción.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `icon_recenter.png`

```text
A single round golden crosshair icon: a ring with four short tick marks and a small dot in the center, a tiny arrow pointing left on its side, warm gold with a lighter highlight and a thin dark-brown outline. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. A single front-facing game icon, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the icon. Square 1:1 image.
```
