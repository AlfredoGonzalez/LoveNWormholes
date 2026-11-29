# Fase L: Mapa del mundo y pantalla de resultado
Estilo: sin acuarela ni toques de pincel. Se reutilizan los marcos de Home que ya existen (`ui_panel_stage` para las tarjetas, `ui_btn_play` para el botón naranja, `ui_tag`, `ui_chip`, `ui_tab*` para las pestañas de era, `icon_lock`, `icon_coin`, `icon_gem`), así que aquí solo van las piezas nuevas. Textos, números y recompensas los pone el juego.
Mapa: se pinta **una por era** (empezamos con la Era 1). Resultado: dos fondos (victoria y derrota) y dos cintas.
Después de subirlas, haz un mock de cada pantalla (como en Home) o dime 'tú propón' y lo coloco yo y lo ajustamos.

### L-001 · Mapa de la Era 1 (fondo)
- **Tipo:** Imagen final (se usa tal cual)
- **Descripción de la imagen:** Mapa de aventura de la Edad de Piedra: valle con volcán, helechos, ríos y rocas, sobre pergamino con borde.
- **Tamaño / proporción:** 9:16 vertical, 1536x2752 px (nada importante en el 10 % lateral)
- **Datos técnicos:** imagen completa; sin texto, sin camino, sin personajes
- **Dónde se usa:** Fondo de la pantalla Mapa del mundo cuando está elegida la Era 1. Los 10 nodos de etapa y el camino punteado los dibuja el juego encima, de abajo (etapa 1) hacia arriba (etapa 10): deja el centro despejado y sin sendero dibujado.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `map_era1.png`

```text
A top-down illustrated adventure map of a prehistoric Stone Age valley on aged cream parchment with a thin ornamental border: a smoking volcano at the top, giant ferns, rocky hills, a winding blue river and small lakes, a few tiny footprints, a small compass rose in a bottom corner. The center of the map is calm open terrain with soft light colors and low detail so game markers can sit on it; no path, no trail, no road, no dotted line, no markers, no numbers, no characters, no text, no letters. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Vertical 9:16 image.
```

### L-002 · Nodo de etapa: disponible
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Medallón redondo naranja brillante, vacío (el número lo pone el juego).
- **Tamaño / proporción:** 1:1, 1024x1024 px
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Nodo del mapa del mundo; el número de etapa y el candado van encima (candado: `icon_lock`).
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_node_open.png`

```text
a round glossy orange (#F28C28) stage medallion with a thick warm dark-brown outline, a lighter highlight on the top and a darker lower rim, and a soft golden glow ring. Completely empty inside: no number, no symbol, no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-003 · Nodo de etapa: superada
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Medallón redondo verde con borde, vacío.
- **Tamaño / proporción:** 1:1, 1024x1024 px
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Nodo del mapa del mundo; el número de etapa y el candado van encima (candado: `icon_lock`).
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_node_done.png`

```text
a round glossy leaf-green (#8FBF6A) stage medallion with a thick warm dark-brown outline, a lighter highlight on the top and a darker lower rim. Completely empty inside: no number, no symbol, no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-004 · Nodo de etapa: bloqueada
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Medallón redondo gris arena, apagado, vacío.
- **Tamaño / proporción:** 1:1, 1024x1024 px
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Nodo del mapa del mundo; el número de etapa y el candado van encima (candado: `icon_lock`).
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_node_locked.png`

```text
a round flat dusty tan-grey (#D9CDB4) stage medallion with a thick warm dark-brown outline, no highlight, dull and slightly pressed in. Completely empty inside: no number, no symbol, no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-005 · Nodo de etapa: jefe
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Medallón redondo grande rojo y dorado con corona de espinas, vacío.
- **Tamaño / proporción:** 1:1, 1024x1024 px
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Nodo del mapa del mundo; el número de etapa y el candado van encima (candado: `icon_lock`).
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_node_boss.png`

```text
a large round crimson-red (#C8453B) stage medallion with a thick golden rim studded with small spikes like a crown, a thick warm dark-brown outline and a glossy highlight. Completely empty inside: no number, no symbol, no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-006 · Estrella encendida
- **Tipo:** Sprite estático (recortado sobre fondo de color)
- **Descripción de la imagen:** Estrella dorada brillante.
- **Tamaño / proporción:** 1:1, 1024x1024 px (el pipeline deja máx. 128 px de lado)
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Estrellas de la pantalla de resultado y de las etapas del mapa.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `icon_star_on.png`

```text
A single chunky five-point golden star with rounded tips, a bright yellow center highlight, a warm orange lower edge and two tiny sparkles. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. A single front-facing game icon, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-007 · Estrella apagada
- **Tipo:** Sprite estático (recortado sobre fondo de color)
- **Descripción de la imagen:** Estrella gris hueca.
- **Tamaño / proporción:** 1:1, 1024x1024 px (el pipeline deja máx. 128 px de lado)
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Estrellas no conseguidas.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `icon_star_off.png`

```text
A single chunky five-point star with rounded tips in dusty tan-grey (#D9CDB4), hollow-looking and flat with no highlight and no sparkles. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. A single front-facing game icon, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-008 · Corazón del eco de Wormina
- **Tipo:** Sprite estático (recortado sobre fondo de color)
- **Descripción de la imagen:** Corazón rosa con brillo.
- **Tamaño / proporción:** 1:1, 1024x1024 px (el pipeline deja máx. 128 px de lado)
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Marca del 'eco de Wormina' en el mapa (etapa 5 y otras).
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `icon_heart.png`

```text
A single glossy pink-red heart with a white highlight and a tiny sparkle. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. A single front-facing game icon, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-009 · Marcador 'estás aquí'
- **Tipo:** Sprite estático (recortado sobre fondo de color)
- **Descripción de la imagen:** Chincheta redonda con la carita de Squirmy.
- **Tamaño / proporción:** 1:1, 1024x1024 px (el pipeline deja máx. 128 px de lado)
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Marca la etapa actual en el mapa.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `icon_pin_squirmy.png`

```text
A single round map pin badge with a short pointed tip at the bottom, a cream circle holding the smiling face of a bright-green earthworm with curly dark hair, big brown eyes and peach cheeks, a thick warm dark-brown outline and a red rim. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. A single front-facing game icon, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Square 1:1 image.
```

### L-010 · Cinta de victoria
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Cinta dorada con extremos doblados, vacía.
- **Tamaño / proporción:** 16:9, 1536x864 px, la cinta ocupa ~85 % del ancho
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Cabecera 'Victory!' de la pantalla de resultado; el texto lo pone el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_banner_win.png`

```text
A single empty wide ceremonial ribbon banner, glossy golden-yellow (#F2B632) with folded swallow-tail ends, a thin warm orange lower edge, a thick warm dark-brown outline and two tiny leaf decorations at the ends. Completely empty: no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Horizontal 16:9 image.
```

### L-011 · Cinta de derrota
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Cinta azul grisácea con extremos doblados, vacía.
- **Tamaño / proporción:** 16:9, 1536x864 px, la cinta ocupa ~85 % del ancho
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Cabecera 'Defeat' de la pantalla de resultado; el texto lo pone el juego.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_banner_lose.png`

```text
A single empty wide ceremonial ribbon banner, calm slate blue-grey (#7C8DA6) with folded swallow-tail ends, a darker lower edge, a thick warm dark-brown outline and a gentle matte finish. Completely empty: no text. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Horizontal 16:9 image.
```

### L-012 · Fondo de victoria
- **Tipo:** Imagen final (se usa tal cual)
- **Descripción de la imagen:** Claro del bosque soleado con rayos de luz y destellos.
- **Tamaño / proporción:** 9:16 vertical, 1536x2752 px
- **Datos técnicos:** imagen completa; sin texto ni personajes
- **Dónde se usa:** Fondo de la pantalla de resultado al ganar. Las tarjetas de recompensa y los botones van encima (centro-bajo); arriba, la cinta y las estrellas.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `bg_result_win.png`

```text
A joyful sunlit storybook forest clearing in a vertical 9:16 composition: golden sunbeams falling through the tree canopy, floating sparkles and a few drifting leaves, clovers and daisies in the grass, bright warm colors. The center and the lower half are soft and uncluttered. No characters, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Vertical 9:16 image.
```

### L-013 · Fondo de derrota
- **Tipo:** Imagen final (se usa tal cual)
- **Descripción de la imagen:** El mismo claro al atardecer, con bruma suave y colores apagados.
- **Tamaño / proporción:** 9:16 vertical, 1536x2752 px
- **Datos técnicos:** imagen completa; sin texto ni personajes
- **Dónde se usa:** Fondo de la pantalla de resultado al perder.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `bg_result_lose.png`

```text
A calm dusk storybook forest clearing in a vertical 9:16 composition: soft blue-purple evening light, a gentle mist near the ground, a few fireflies, muted greens, clovers and daisies closing for the night. The center and the lower half are soft and uncluttered. No characters, no text, no interface. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Vertical 9:16 image.
```

### L-014 · Botón ancho secundario
- **Tipo:** Marco de interfaz (recortado sobre magenta)
- **Descripción de la imagen:** Píldora ancha crema con borde marrón, vacía.
- **Tamaño / proporción:** 16:9, 1536x864 px, el botón ocupa ~80 % del ancho
- **Datos técnicos:** fondo magenta plano #FF00FF; sin sombras; bordes limpios; el pipeline recorta al contenido
- **Dónde se usa:** Botones secundarios (Inicio, Volver, Cerrar) junto al botón naranja principal.
- **Referencia a adjuntar:** ninguna
- **Archivo de salida:** `ui_btn_wide.png`

```text
A single empty wide horizontal game button, about 4 times wider than tall, warm cream (#FFF7E6) with a soft lighter top half, a thick warm dark-brown outline (#5B3A22) and a slightly darker cream bottom edge to look raised. Completely empty: no text, no icon. Clean polished storybook cartoon illustration with smooth soft shading, thin warm dark-brown ink outlines (#5B3A22), cute rounded shapes and friendly saturated colors. Front view, centered with a wide empty margin, drawn on a perfectly flat solid magenta background (#FF00FF) with no shadow, no ground, no gradient, no text. Crisp clean edges. Do not use magenta or pink anywhere on the object. Horizontal 16:9 image.
```
