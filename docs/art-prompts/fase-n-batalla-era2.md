# Fase N: Fondo de batalla de la Era 2 (Egipto) (5 capas con parallax)
Estilo: sin acuarela ni toques de pincel, ilustración de cuento limpia con sombreado suave. Las capas se apilan en este orden (de atrás hacia delante) y se mueven a distinta velocidad con la cámara: **cielo 10 % → lejos 25 % → medio 50 % → suelo 100 % → frente 100 %**. El campo de batalla mide 3 pantallas de ancho; las capas son 16:9 y el juego las escala a la altura de la pantalla.
Regla de oro: las unidades pisan al **58 % de la altura**; el camino del suelo debe estar exactamente ahí, y la capa frontal no debe tapar la franja del 22 % al 80 %.
Orden de trabajo: 1) N-001 (escena); 2) adjúntala en cada capa N-002 a N-006 dentro del mismo chat; 3) sube solo las capas (y el icono) a `art-inbox/`. Si una capa sale con la línea del camino en otra altura, dilo y la ajusto por código.

### N-001 · Escena de referencia, Era 2 (no se sube al juego)
- **Tipo:** Imagen de referencia (solo para adjuntar en Gemini; NO la subas a art-inbox)
- **Descripción de la imagen:** Desierto egipcio completo con cielo, pirámides, palmeras y un camino de arena horizontal al 58 % de la altura.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** imagen completa; sin personajes, texto ni interfaz
- **Dónde se usa:** Sirve para que las 5 capas siguientes salgan coherentes. Elige la mejor y guárdala en tu computadora, adjúntala en cada capa. No se usa en el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `(local) bg_era2_scene.png`

```text
An ancient Egyptian desert ('Sands of Egypt') for a side-scrolling 2D battle game, wide horizontal 16:9 composition, seen straight from the side with no perspective tilt. Layers from back to front: a golden sunset sky with a big low orange sun and a few soft clouds; far away two hazy pyramids and warm orange sand dunes; in the middle distance date palms, limestone columns, a small obelisk and the silhouette of a sphinx; a flat sandy path with sandstone slabs running horizontally across the whole image, centered at 58% of the image height and about 12% of the height thick, with sandy banks just above and below it; the lower 35% is calm smooth sand with very little detail; a few big palm leaves frame the very bottom corners. No characters, no animals in the foreground, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### N-002 · Capa de cielo, Era 2
- **Tipo:** Capa de fondo (imagen completa, sin transparencia)
- **Descripción de la imagen:** Solo el cielo del desierto al atardecer, sin tierra ni horizonte.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** sin transparencia; la imagen llena todo el lienzo
- **Dónde se usa:** Capa más lejana del fondo de batalla; se mueve al 10 % de la velocidad de la cámara. Todo lo demás se dibuja encima.
- **Referencia a adjuntar:** `bg_era2_scene.png` (N-001)
- **Archivo de salida:** `bg_era2_sky.png`

```text
Draw ONLY the sky layer of the attached reference scene. A warm Egyptian sunset sky filling the whole canvas edge to edge: a soft gradient from pale golden-yellow near the bottom through warm orange and rose to deep turquoise-blue at the top, a big low orange sun, a few soft rounded clouds, a tiny flock of three distant ibis bird silhouettes. No ground, no dunes, no pyramids, no trees, no horizon line, no text. The bottom 40% is a plain soft warm haze because other layers cover it. Keep the same colors as the reference. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### N-003 · Capa lejana (volcán y colinas), Era 2
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Pirámides lejanas y dunas anaranjadas en bruma.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba de las colinas, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Segunda capa; se mueve al 25 %. Por encima de las colinas queda magenta (transparente) para ver el cielo.
- **Referencia a adjuntar:** `bg_era2_scene.png` (N-001)
- **Archivo de salida:** `bg_era2_far.png`

```text
Draw ONLY the far-distance layer of the attached reference scene. Two hazy sandstone pyramids and misty warm orange rolling sand dunes with a few tiny palm silhouettes, all in soft atmospheric haze with low contrast. The dunes occupy the vertical band from 28% to 58% of the image height and everything below their silhouette is filled solid with the same dune color all the way down to the bottom edge. Everything above the dunes is one perfectly flat solid magenta (#FF00FF). No sky, no clouds, no sun, no path, no foreground, no text. Do not use magenta or pink anywhere on the dunes. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### N-004 · Capa media (helechos y rocas), Era 2
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Palmeras, columnas y obeliscos de piedra caliza, y la silueta lejana de una esfinge.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Tercera capa; se mueve al 50 %. Arriba, magenta (transparente).
- **Referencia a adjuntar:** `bg_era2_scene.png` (N-001)
- **Archivo de salida:** `bg_era2_mid.png`

```text
Draw ONLY the middle-distance layer of the attached reference scene. Date palms, weathered limestone columns, a small obelisk, dry bushes and the soft silhouette of a sphinx far away, in medium contrast and slightly hazy, from 38% to 62% of the image height, with the ground under them filled solid warm sand-brown all the way down to the bottom edge. Everything above the palms and above the ground is one perfectly flat solid magenta (#FF00FF). No sky, no pyramids, no sand path, no foreground, no characters, no text. Do not use magenta or pink anywhere on the palms and ruins. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### N-005 · Capa del suelo con el camino, Era 2
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Camino de arena y losas horizontal al 58 % de la altura, taludes de arena arriba y abajo, y arena lisa abajo.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba del talud (48 %), magenta plano; el camino debe quedar exactamente centrado al 58 %
- **Dónde se usa:** Cuarta capa; se mueve al 100 % (igual que las unidades). Las unidades caminan sobre el camino: su línea de pies está al 58 % de la altura. Lo de abajo lo tapan las cartas del HUD.
- **Referencia a adjuntar:** `bg_era2_scene.png` (N-001)
- **Archivo de salida:** `bg_era2_ground.png`

```text
Draw ONLY the ground layer of the attached reference scene. A flat sandy path with a few worn sandstone slabs running perfectly horizontally across the whole image, its center line exactly at 58% of the image height and about 12% of the height thick, with a few small pebbles and footprints on it; a thin sandy bank just above the path (starting at 48% of the height) and a thin sandy bank below it, then calm plain smooth sand filling solid down to the bottom edge with very little detail and a few tiny dry tufts only near the left and right edges. Everything above the sandy bank (above 48% of the height) is one perfectly flat solid magenta (#FF00FF). No sky, no trees, no palms, no rocks on the path, no characters, no text. Do not use magenta or pink anywhere on the ground. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### N-006 · Capa frontal (hojas en primer plano), Era 2
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Hojas de palmera y ramas solo en los bordes superior e inferior.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** todo lo que no sea hoja, magenta plano; la franja central, vacía
- **Dónde se usa:** Quinta capa; se mueve al 100 % y se dibuja ENCIMA de las unidades. Por eso la franja central (25-78 % de la altura) debe quedar completamente vacía.
- **Referencia a adjuntar:** `bg_era2_scene.png` (N-001)
- **Archivo de salida:** `bg_era2_front.png`

```text
Draw ONLY the foreground overlay layer of the attached reference scene. A few big date-palm leaves and dry desert plant leaves, slightly darker and bolder than the rest, hanging in from the top corners of the image (above 22% of the height) and growing up from the bottom edge (below 80% of the height), sparse and well spaced. The entire middle band of the image between 22% and 80% of the height must be completely empty. Everything that is not a leaf is one perfectly flat solid magenta (#FF00FF). No sky, no ground, no path, no characters, no text. Do not use magenta or pink anywhere on the leaves. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```
