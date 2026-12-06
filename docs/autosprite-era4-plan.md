# Plan de animaciones AutoSprite, Era 4 (pendiente de visto bueno)

**Nada de esto se ha lanzado.** Son especificaciones para revisar. El MCP de AutoSprite no tiene modo borrador: `generate_spritesheet` consume créditos en cuanto se llama. Por eso cada animación queda descrita aquí y solo se lanza cuando des el visto bueno.

## Parámetros comunes

- `kind`: **custom** en todas. `name`: `<personaje>_<animación>` (por ejemplo `spark_walk`).
- Pose de inicio: la única pose que tiene cada personaje, **"Original"** (la referencia subida). Se usa como primer frame; si la animación debe cerrar en la misma pose, también como último frame.
- Loop: idle, walk, attack, hurt y cast_power cierran en la pose inicial (`first_frame_pose_id` = `last_frame_pose_id`, `loop: true`). **defeat no tiene loop ni último frame** y termina quieta en el suelo.
- `videoTier`: turbo (5 créditos por animación), `turboMode`: first_frame (se activa solo al usar una pose), 25 frames.
- `frameSize`: **512 px en todas** (idle, walk, attack, hurt, defeat y cast_power). Los archivos se nombran con `_x2_` (`<id>_<anim>_x2_sheet.png`). En la integración las reescalo y recorto para que pesen en memoria lo mismo que antes y todas midan igual.
- `raw_prompt`: false (la pose fija la orientación y el estilo de lado).
- Sin sonido.
- No se crean poses nuevas ni se usa `pad_character`: solo la pose "Original" que ya tiene cada personaje.
- Coste: 36 animaciones x 5 = **180 créditos** más reintentos. Saldo ~2634.

## Personajes y pose usada

| Personaje | Prefijo de nombre | Orientación del arte | ID AutoSprite | Pose (Original) |
|---|---|---|---|---|
| Gear Gunner Worm | `gear_gunner_` | derecha | `cmxbh0osf0001469ezvk1gsml` | `cmxbh0ota0003469eruz2miwk` |
| Cog Roach | `cog_roach_` | izquierda | `cmxbh0km5000z7ojb7xat1k2k` | `cmxbh0kmn00117ojbbezb7ao0` |
| Boiler Tank Worm | `boiler_tank_` | derecha | `cmxbh0tf10005469ezt0brmb3` | `cmxbh0tfh0007469e6k76ppma` |
| Clank Crab | `clank_crab_` | izquierda | `cmxbh0wwq000qzgxpww2lhb8g` | `cmxbh0wxl000szgxp3zorf1fh` |
| Balloon Bomber Worm | `balloon_bomber_` | derecha | `cmxbh0zq30016zgxpeikm4evt` | `cmxbh0zr20018zgxp82aazccb` |
| Spark Fly | `spark_` | izquierda | `cmxbh12mz001azgxpyeaco39w` | `cmxbh12ni001czgxphhpntjib` |
| The Clockwork Queen (jefa) | `queen_` | izquierda | `cmxbh15s3001ezgxpc5w8g93m` | `cmxbh15sm001gzgxpud2w13p0` |

## Gear Gunner Worm

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `gear_gunner_idle` | Original | Original | sí  | 512 |
| `gear_gunner_walk` | Original | Original | sí  | 512 |
| `gear_gunner_attack` | Original | Original | sí | 512 |
| `gear_gunner_hurt` | Original | Original | sí  | 512 |
| `gear_gunner_defeat` | Original | (sin último frame) | no | 512 |

**`gear_gunner_idle`**
```text
The worm breathes slowly and sways gently, the rifle rests on the shoulder, the goggles glint once, the headband ripples. Stays in place.
```

**`gear_gunner_walk`**
```text
Steady marching steps in place, the rifle bobs on the shoulder, the body rocks with each step. Stays in place, no travel.
```

**`gear_gunner_attack`**
```text
The rifle comes off the shoulder, aims forward with a cocky grin, fires two quick white steam puffs with a small recoil each, then lowers back to the shoulder. No bullets drawn.
```

**`gear_gunner_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`gear_gunner_defeat`**
```text
The worm collapses backward, the goggles slip off to one side and the rifle drops on the ground beside it. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. Ends lying still, tiny stars above.
```

## Cog Roach

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `cog_roach_idle` | Original | Original | sí  | 512 |
| `cog_roach_walk` | Original | Original | sí  | 512 |
| `cog_roach_attack` | Original | Original | sí | 512 |
| `cog_roach_hurt` | Original | Original | sí  | 512 |
| `cog_roach_defeat` | Original | (sin último frame) | no | 512 |

**`cog_roach_idle`**
```text
The roach shifts its weight on its legs, antennae twitching, the gears on its back turn slowly, the wrench rests on the shoulder with a cheeky grin. Stays in place.
```

**`cog_roach_walk`**
```text
A quick scuttling walk in place, legs alternating fast, the gears spin, the wrench bounces on the shoulder. Stays in place.
```

**`cog_roach_attack`**
```text
Rears back and lifts the iron wrench behind the head, coils, then swings it down and forward in a snappy arc with a small spark at the contact and hauls it back to the shoulder.
```

**`cog_roach_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`cog_roach_defeat`**
```text
The roach tips over onto its back, the wrench clatters aside and a loose gear rolls off, the legs curl up. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. Ends lying still, tiny stars above.
```

## Boiler Tank Worm

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `boiler_tank_idle` | Original | Original | sí  | 512 |
| `boiler_tank_walk` | Original | Original | sí  | 512 |
| `boiler_tank_attack` | Original | Original | sí | 512 |
| `boiler_tank_hurt` | Original | Original | sí  | 512 |
| `boiler_tank_defeat` | Original | (sin último frame) | no | 512 |

**`boiler_tank_idle`**
```text
The tank idles with a small rumble, the chimney puffs a soft cloud of steam, the driver worm peeks out of the hatch and blinks. Stays in place.
```

**`boiler_tank_walk`**
```text
The tank rolls forward on its treads in place, rocking gently, the chimney puffs in rhythm, the driver bobs. Stays in place.
```

**`boiler_tank_attack`**
```text
The tank rocks back, the cannon loads, then fires one big blast with a round smoke puff and a small shock ring at the muzzle while the whole tank rocks backward, then settles forward. No cannonball drawn.
```

**`boiler_tank_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`boiler_tank_defeat`**
```text
The tank shudders, the chimney bends and the hatch pops open, steam escapes, the driver slumps out of the hatch. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. The tank ends sitting still, tiny stars above.
```

## Clank Crab

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `clank_crab_idle` | Original | Original | sí  | 512 |
| `clank_crab_walk` | Original | Original | sí  | 512 |
| `clank_crab_attack` | Original | Original | sí | 512 |
| `clank_crab_hurt` | Original | Original | sí  | 512 |
| `clank_crab_defeat` | Original | (sin último frame) | no | 512 |

**`clank_crab_idle`**
```text
The crab breathes slowly, claws shifting, eye stalks swaying, pipes releasing small steam puffs, the flag on its back flutters. Stays in place.
```

**`clank_crab_walk`**
```text
A heavy sideways crab walk in place, the legs stomping, the shell plates rattle, steam puffs from the pipes. Stays in place.
```

**`clank_crab_attack`**
```text
Rears up and lifts both big claws high, then slams them down and forward together with a clank, sparks and a steam puff, holds a moment and pulls back to guard.
```

**`clank_crab_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`clank_crab_defeat`**
```text
The crab tips onto its back, the claws drop open, a pipe bursts with steam, the flag falls. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. Ends lying still, tiny stars above.
```

## Balloon Bomber Worm

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `balloon_bomber_idle` | Original | Original | sí  | 512 |
| `balloon_bomber_walk` | Original | Original | sí  | 512 |
| `balloon_bomber_attack` | Original | Original | sí | 512 |
| `balloon_bomber_hurt` | Original | Original | sí  | 512 |
| `balloon_bomber_defeat` | Original | (sin último frame) | no | 512 |

**`balloon_bomber_idle`**
```text
The balloon floats and bobs gently, the basket sways on its ropes, the worm holds the bomb and the fuse sparks softly. Stays in place.
```

**`balloon_bomber_walk`**
```text
The balloon drifts forward with a slow bobbing, the basket swings, the worm leans into the motion. Stays in place.
```

**`balloon_bomber_attack`**
```text
The worm lifts the bomb over the basket edge and drops it straight down with a mischievous grin, the bomb falls out of the picture, and the balloon jumps up lighter, wobbles and settles back. No explosion.
```

**`balloon_bomber_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`balloon_bomber_defeat`**
```text
The balloon deflates and sinks, the basket tilts, the bomb rolls out, the worm slumps in the basket. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. Ends lying still on the ground, tiny stars above.
```

## Spark Fly

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `spark_idle` | Original | Original | sí  | 512 |
| `spark_walk` | Original | Original | sí  | 512 |
| `spark_attack` | Original | Original | sí | 512 |
| `spark_hurt` | Original | Original | sí  | 512 |
| `spark_defeat` | Original | (sin último frame) | no | 512 |

**`spark_idle`**
```text
The firefly hovers with blurred propellers, bobbing gently up and down, the lantern abdomen pulses with blue-white light.
```

**`spark_walk`**
```text
The firefly flies forward with a slight lean, propellers spinning, the lantern flickering. Stays in place.
```

**`spark_attack`**
```text
Curls its body back as the lantern glows brighter, then snaps forward and zaps one short zig-zag bolt of blue-white electricity forward from the lantern, the bolt flickers out and the body floats back to its hover height.
```

**`spark_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`spark_defeat`**
```text
The propellers sputter and stop, the lantern flickers out and the firefly falls and lands on the ground. The eyes become two small X shapes and the mouth is flat with the tongue slightly out; no smile. Ends lying still, tiny stars above.
```

## The Clockwork Queen (jefa)

| Nombre | Primer frame | Último frame | Loop | frameSize |
|---|---|---|---|---|
| `queen_idle` | Original | Original | sí  | 512 |
| `queen_walk` | Original | Original | sí  | 512 |
| `queen_attack` | Original | Original | sí | 512 |
| `queen_hurt` | Original | Original | sí  | 512 |
| `queen_defeat` | Original | (sin último frame) | no | 512 |
| `queen_cast_power` | Original | Original | sí | 512 |

**`queen_idle`**
```text
The Queen stands tall on her six jointed legs, the steam swirls slowly in the glass dome, the gears turn, the sash flutters and the red eyes glow. Stays in place.
```

**`queen_walk`**
```text
A slow regal stalking walk in place, the legs lift one after another, the body glides, the sash sways. Stays in place.
```

**`queen_attack`**
```text
Raises the two front legs high as the dome glows bright white-orange, squats on the rear legs, then stabs the front legs down hard while a thick burst of hot steam jets forward out of the dome, the steam thins and she returns to the starting pose.
```

**`queen_hurt`**
```text
Flinches backward from a hit with the eyes squeezed shut and a wavy grimacing mouth, a small puff of dust, then recovers to the starting pose. Nothing new appears in the picture: no extra objects.
```

**`queen_defeat`**
```text
The glow in the dome fades, the legs fold one by one, the crown rolls off and the body sinks with a puff of steam. The red eyes go dark. Ends lying still, tiny stars above.
```

**`queen_cast_power`**
```text
Phase 2 roar: rears up on the hind legs and lets out a mechanical roar while the dome glows red-orange and steam jets upward, a few small gears pop out of the body and drop to the ground beside her, then she returns to the starting pose.
```
