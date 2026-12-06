# Fase O: Fondo de batalla de la Era 3 (Reino de las Migajas, medieval) (5 capas con parallax)
Estilo: sin acuarela ni toques de pincel, ilustración de cuento limpia con sombreado suave. Las capas se apilan en este orden (de atrás hacia delante) y se mueven a distinta velocidad con la cámara: **cielo 10 % → lejos 25 % → medio 50 % → suelo 100 % → frente 100 %**. El campo de batalla mide 3 pantallas de ancho; las capas son 16:9 y el juego las escala a la altura de la pantalla.
Regla de oro: las unidades pisan al **58 % de la altura**; el camino del suelo debe estar exactamente ahí, y la capa frontal no debe tapar la franja del 22 % al 80 %.
Orden de trabajo: 1) O-001 (escena); 2) adjúntala en cada capa O-002 a O-006 dentro del mismo chat; 3) sube solo las capas a `art-inbox/`. Si una capa sale con la línea del camino en otra altura, dilo y la ajusto por código.
Tema: el Reino de las Migajas, un reino medieval hecho de comida gigante (castillo de pan tostado, colinas de galleta, río de mermelada). Evita rosa y magenta en los elementos (la mermelada va roja-granate, no rosa) para que la clave de color no los dañe.

### O-001 · Escena de referencia, Era 3 (no se sube al juego)
- **Tipo:** Imagen de referencia (solo para adjuntar en Gemini; NO la subas a art-inbox)
- **Descripción de la imagen:** Reino medieval de comida gigante completo con cielo, castillo de pan tostado, colinas de galleta y un camino de piedra horizontal al 58 % de la altura.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** imagen completa; sin personajes, texto ni interfaz
- **Dónde se usa:** Sirve para que las 5 capas siguientes salgan coherentes. Elige la mejor y guárdala en tu computadora, adjúntala en cada capa. No se usa en el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `(local) bg_era3_scene.png`

```text
A medieval fairy-tale kingdom made of giant food ('Kingdom of Crumbs') for a side-scrolling 2D battle game, wide horizontal 16:9 composition, seen straight from the side with no perspective tilt. Layers from back to front: a soft blue afternoon sky with fluffy whipped-cream clouds; far away a castle made of golden toast with little flag-topped turrets and rolling hills made of cookies and sponge cake; in the middle distance cookie boulders, sugar-cube walls, broccoli-tree groves, a windmill made of waffle and breadsticks, and wooden fences with colorful banners; a flat path of stone bricks made of crackers running horizontally across the whole image, centered at 58% of the image height and about 12% of the height thick, with grassy banks just above and below it; the lower 35% is calm smooth green meadow with very little detail; a few big green leaves and breadcrumbs frame the very bottom corners. No characters, no animals, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### O-002 · Capa de cielo, Era 3
- **Tipo:** Capa de fondo (imagen completa, sin transparencia)
- **Descripción de la imagen:** Solo el cielo azul de la tarde con nubes de crema, sin tierra ni horizonte.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** sin transparencia; la imagen llena todo el lienzo
- **Dónde se usa:** Capa más lejana del fondo de batalla; se mueve al 10 % de la velocidad de la cámara. Todo lo demás se dibuja encima.
- **Referencia a adjuntar:** `bg_era3_scene.png` (O-001)
- **Archivo de salida:** `bg_era3_sky.png`

```text
Draw ONLY the sky layer of the attached reference scene. A bright friendly afternoon sky filling the whole canvas edge to edge: a soft gradient from pale warm cream near the bottom through light sky blue to a deeper blue at the top, a pale sun, a few fluffy rounded whipped-cream clouds and a tiny flock of three distant bird silhouettes. No ground, no hills, no castle, no trees, no horizon line, no text. The bottom 40% is a plain soft light haze because other layers cover it. Keep the same colors as the reference. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### O-003 · Capa lejana (castillo de pan y colinas), Era 3
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Castillo de pan tostado lejano y colinas de galleta en bruma.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba de las colinas, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Segunda capa; se mueve al 25 %. Por encima de las colinas queda magenta (transparente) para ver el cielo.
- **Referencia a adjuntar:** `bg_era3_scene.png` (O-001)
- **Archivo de salida:** `bg_era3_far.png`

```text
Draw ONLY the far-distance layer of the attached reference scene. A hazy castle made of golden toast with small turrets and tiny flags, and misty rolling hills made of cookies and sponge cake in soft green and tan, all in soft atmospheric haze with low contrast. The hills occupy the vertical band from 28% to 58% of the image height and everything below their silhouette is filled solid with the same hill color all the way down to the bottom edge. Everything above the hills and castle is one perfectly flat solid magenta (#FF00FF). No sky, no clouds, no sun, no path, no foreground, no text. Do not use magenta or pink anywhere on the castle and hills. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### O-004 · Capa media (bosque de brócoli y molino), Era 3
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Galletas gigantes, muros de cubos de azúcar, arboledas de brócoli, un molino de waffle y vallas con banderines.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba, magenta plano; el relleno llega hasta el borde inferior
- **Dónde se usa:** Tercera capa; se mueve al 50 %. Arriba, magenta (transparente).
- **Referencia a adjuntar:** `bg_era3_scene.png` (O-001)
- **Archivo de salida:** `bg_era3_mid.png`

```text
Draw ONLY the middle-distance layer of the attached reference scene. Giant cookie boulders, low sugar-cube walls, groves of broccoli trees, a windmill made of waffle and breadsticks, wooden fences with small colorful pennant banners, in medium contrast and slightly hazy, from 38% to 62% of the image height, with the ground under them filled solid medium-green all the way down to the bottom edge. Everything above the objects and above the ground is one perfectly flat solid magenta (#FF00FF). No sky, no castle, no stone path, no foreground, no characters, no text. Do not use magenta or pink anywhere on the objects. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### O-005 · Capa del suelo con el camino, Era 3
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Camino de ladrillos de galleta salada horizontal al 58 % de la altura, taludes de hierba arriba y abajo y pradera lisa abajo.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** arriba del talud (48 %), magenta plano; el camino debe quedar exactamente centrado al 58 %
- **Dónde se usa:** Cuarta capa; se mueve al 100 % (igual que las unidades). Las unidades caminan sobre el camino: su línea de pies está al 58 % de la altura. Lo de abajo lo tapan las cartas del HUD.
- **Referencia a adjuntar:** `bg_era3_scene.png` (O-001)
- **Archivo de salida:** `bg_era3_ground.png`

```text
Draw ONLY the ground layer of the attached reference scene. A flat path of cracker-brick stones running perfectly horizontally across the whole image, its center line exactly at 58% of the image height and about 12% of the height thick, with a few small crumbs on it; a thin grassy bank just above the path (starting at 48% of the height) and a thin grassy bank below it, then calm plain smooth green meadow filling solid down to the bottom edge with very little detail and a few tiny clover tufts only near the left and right edges. Everything above the grassy bank (above 48% of the height) is one perfectly flat solid magenta (#FF00FF). No sky, no trees, no rocks on the path, no characters, no text. Do not use magenta or pink anywhere on the ground. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

### O-006 · Capa frontal (hojas y migajas en primer plano), Era 3
- **Tipo:** Capa con transparencia (magenta)
- **Descripción de la imagen:** Hojas grandes de lechuga y espigas solo en los bordes superior e inferior.
- **Tamaño / proporción:** 16:9 horizontal, 1920x1080 px
- **Datos técnicos:** todo lo que no sea hoja, magenta plano; la franja central, vacía
- **Dónde se usa:** Quinta capa; se mueve al 100 % y se dibuja ENCIMA de las unidades. Por eso la franja central (25-78 % de la altura) debe quedar completamente vacía.
- **Referencia a adjuntar:** `bg_era3_scene.png` (O-001)
- **Archivo de salida:** `bg_era3_front.png`

```text
Draw ONLY the foreground overlay layer of the attached reference scene. A few big lettuce leaves, wheat ears and clover leaves, slightly darker and bolder than the rest, hanging in from the top corners of the image (above 22% of the height) and growing up from the bottom edge (below 80% of the height), sparse and well spaced. The entire middle band of the image between 22% and 80% of the height must be completely empty. Everything that is not a leaf is one perfectly flat solid magenta (#FF00FF). No sky, no ground, no path, no characters, no text. Do not use magenta or pink anywhere on the leaves. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines, cute rounded shapes and friendly saturated colors. Horizontal 16:9 image.
```

