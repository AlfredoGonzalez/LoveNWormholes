# Fase P: Fondo de batalla de la Era 4 (Ciudad de Vapor, industrial) (5 capas con parallax)
Estilo: sin acuarela ni toques de pincel, ilustración de cuento limpia con sombreado suave. Las capas se apilan en este orden (de atrás hacia delante) y se mueven a distinta velocidad con la cámara: **cielo 10 % → lejos 25 % → medio 50 % → suelo 100 % → frente 100 %**. El campo de batalla mide 3 pantallas de ancho; las capas son 16:9 y el juego las escala a la altura de la pantalla.
Regla de oro: las unidades pisan al **58 % de la altura**; el camino del suelo debe estar exactamente ahí, y la capa frontal no debe tapar la franja del 22 % al 80 %.
Orden de trabajo: 1) P-001 (escena); 2) adjúntala en cada capa P-002 a P-006 dentro del mismo chat; 3) sube solo las capas a `art-inbox/`. Si una capa sale con la línea del camino en otra altura, dilo y la ajusto por código.
Tema: la Ciudad de Vapor, una ciudad industrial de latón y cobre al anochecer. Evita rosa y magenta (el atardecer va naranja y verde azulado, no rosa) para que la clave de color no dañe los bordes.

### P-001 · Escena de referencia, Era 4 (no se sube al juego)
- **Tipo:** Imagen de referencia (solo para adjuntar en Gemini; NO la subas a art-inbox)
- **Descripción de la imagen:** Ciudad de vapor completa al anochecer con torres de latón, chimeneas, engranajes en el cielo, globos y un camino de adoquín de hierro al 58 % de la altura.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** imagen completa; sin personajes, texto ni interfaz
- **Dónde se usa:** Sirve para que las 5 capas siguientes salgan coherentes. Elige la mejor y guárdala en tu computadora, adjúntala en cada capa. No se usa en el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `(local) bg_era4_scene.png`

```text
A steampunk industrial city ('Steam City') at dusk for a side-scrolling 2D battle game, wide horizontal 16:9 composition, seen straight from the side with no perspective tilt. Layers from back to front: a dusk sky fading from warm orange near the horizon to deep teal-blue at the top, with a few big slowly turning brass gears and two small hot-air balloons; far away a hazy skyline of tall brass towers, a giant clock tower and chimneys puffing pale steam; in the middle distance factory buildings with riveted copper pipes, glowing warm orange windows, water towers, a small steam locomotive silhouette and iron gantries; a flat path of iron-plated cobblestones running horizontally across the whole image, centered at 58% of the image height and about 12% of the height thick, with metal-grate banks just above and below it; the lower 35% is calm smooth dark iron plating with very little detail; a few big pipes and gears frame the very bottom corners. No characters, no animals, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### P-002 · Capa de cielo, Era 4
- **Tipo:** Capa de fondo (imagen completa, sin transparencia)
- **Descripción de la imagen:** Solo el cielo del anochecer con engranajes grandes y globos lejanos, sin tierra ni horizonte.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** sin transparencia; la imagen llena todo el lienzo
- **Dónde se usa:** Capa más lejana del fondo de batalla; se mueve al 10 % de la velocidad de la cámara. Todo lo demás se dibuja encima.
- **Referencia a adjuntar:** `bg_era4_scene.png` (P-001)
- **Archivo de salida:** `bg_era4_sky.png`

```text
Draw ONLY the sky layer of the attached reference scene. A dusk steampunk sky filling the whole canvas edge to edge: a soft gradient from warm golden-orange near the bottom through amber to deep teal-blue at the top, a few soft smoky clouds, a few big brass gears turning high in the sky and two small distant hot-air balloons. No ground, no buildings, no towers, no chimneys, no horizon line, no text. The bottom 40% is a plain soft warm haze because other layers cover it. Keep the same colors as the reference. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### P-003 · Capa lejana (silueta de la ciudad), Era 4
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Silueta lejana de torres de latón, torre del reloj y chimeneas en bruma.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba de la silueta, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Segunda capa; se mueve al 25 %. Por encima de la silueta queda magenta (transparente) para ver el cielo.
- **Referencia a adjuntar:** `bg_era4_scene.png` (P-001)
- **Archivo de salida:** `bg_era4_far.png`

```text
Draw ONLY the far-distance layer of the attached reference scene. A hazy skyline of tall brass towers, a giant clock tower and tall chimneys puffing pale steam, all in soft atmospheric haze with low contrast in muted teal-gray and warm brass. The skyline occupies the vertical band from 25% to 58% of the image height and everything below its silhouette is filled solid with the same dark teal-gray color all the way down to the bottom edge. Everything above the skyline is one perfectly flat solid magenta (#FF00FF). No sky, no clouds, no balloons, no gears in the sky, no path, no foreground, no text. Do not use magenta or pink anywhere on the buildings. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### P-004 · Capa media (fábricas y tuberías), Era 4
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Fábricas con tuberías de cobre remachadas, torres de agua, vigas de hierro y ventanas naranjas encendidas.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Tercera capa; se mueve al 50 %. Arriba, magenta (transparente).
- **Referencia a adjuntar:** `bg_era4_scene.png` (P-001)
- **Archivo de salida:** `bg_era4_mid.png`

```text
Draw ONLY the middle-distance layer of the attached reference scene. Low factory buildings with riveted copper pipes, water towers, iron gantries, steam vents and glowing warm orange windows, in medium contrast and slightly hazy, from 38% to 62% of the image height, with the ground under them filled solid dark iron-gray all the way down to the bottom edge. Everything above the buildings and above the ground is one perfectly flat solid magenta (#FF00FF). No sky, no clock tower, no iron cobblestone path, no foreground, no characters, no text. Do not use magenta or pink anywhere on the buildings. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### P-005 · Capa del suelo con el camino, Era 4
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Camino de adoquín de hierro horizontal al 58 % de la altura, rejillas de metal arriba y abajo y placa de hierro lisa abajo.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba del talud (48 %), magenta plano; el camino debe quedar exactamente centrado al 58 %
- **Dónde se usa:** Cuarta capa; se mueve al 100 % (igual que las unidades). Las unidades caminan sobre el camino: su línea de pies está al 58 % de la altura. Lo de abajo lo tapan las cartas del HUD.
- **Referencia a adjuntar:** `bg_era4_scene.png` (P-001)
- **Archivo de salida:** `bg_era4_ground.png`

```text
Draw ONLY the ground layer of the attached reference scene. A flat path of iron-plated cobblestones with small rivets running perfectly horizontally across the whole image, its center line exactly at 58% of the image height and about 12% of the height thick, with a few small bolts on it; a thin strip of metal grate just above the path (starting at 48% of the height) and a thin strip of metal grate below it, then calm plain smooth dark iron plating filling solid down to the bottom edge with very little detail and a few tiny cogs only near the left and right edges. Everything above the grate strip (above 48% of the height) is one perfectly flat solid magenta (#FF00FF). No sky, no buildings, no rocks on the path, no characters, no text. Do not use magenta or pink anywhere on the ground. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### P-006 · Capa frontal (tuberías y engranajes en primer plano), Era 4
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Tuberías, engranajes y vapor solo en los bordes superior e inferior.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** todo lo que no sea tubería o engranaje, magenta plano; la franja central, vacía
- **Dónde se usa:** Quinta capa; se mueve al 100 % y se dibuja ENCIMA de las unidades. Por eso la franja central (25-78 % de la altura) debe quedar completamente vacía.
- **Referencia a adjuntar:** `bg_era4_scene.png` (P-001)
- **Archivo de salida:** `bg_era4_front.png`

```text
Draw ONLY the foreground overlay layer of the attached reference scene. A few big brass pipes with rivets, large cogs and small steam puffs, slightly darker and bolder than the rest, hanging in from the top corners of the image (above 22% of the height) and rising from the bottom edge (below 80% of the height), sparse and well spaced. The entire middle band of the image between 22% and 80% of the height must be completely empty. Everything that is not a pipe, cog or steam puff is one perfectly flat solid magenta (#FF00FF). No sky, no ground, no path, no characters, no text. Do not use magenta or pink anywhere on the pipes and cogs. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

