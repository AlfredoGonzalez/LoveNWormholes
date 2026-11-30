class_name LevelSelectScreen
extends Screen
## World map: one painted map per era (`map_era<N>`), the ten stage medallions laid out on it from the bottom
## (stage 1) to the volcano (boss), a dotted trail between them, stars under cleared stages, Squirmy's pin on the
## current one and a heart on the Wormina echo. HUD: back, currency chips, era tabs, era line + echo hint.
## The map is a 540 x 960 design area scaled to cover the screen; the HUD is anchored to the real edges.

const SCREEN := Vector2(540, 960)
const NODE_SIZE := 62.0
const BOSS_SIZE := 84.0
# Stage positions on the map, fractions of the 540 x 960 area, stage 1 first (stage 10 = boss at the top).
const NODE_POS := [
	Vector2(0.50, 0.850), Vector2(0.33, 0.780), Vector2(0.50, 0.715), Vector2(0.68, 0.650), Vector2(0.50, 0.585),
	Vector2(0.30, 0.520), Vector2(0.48, 0.455), Vector2(0.68, 0.400), Vector2(0.50, 0.335), Vector2(0.45, 0.255),
]
const TRAIL_DOT_GAP := 15.0
const TRAIL_BEND := 18.0

var selected_era := 1
var back_button: Button
var stage_buttons := {}       # stage index -> Button (selected era)
var era_buttons := {}         # era -> Button
var echo_hint: Control
var stage: Control            # the map area (background, trail, medallions)
var _map_bg: TextureRect
var _flat_bg: ColorRect
var _hud_top: VBoxContainer
var _era_label: Label
var _profile: Dictionary


func _ready() -> void:
	_profile = Game.save.profile
	var next := Progress.next_stage(_profile)
	selected_era = int(next["era"])
	_flat_bg = UI.background()
	add_child(_flat_bg)
	stage = Control.new()
	stage.name = "stage"
	stage.size = SCREEN
	stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(stage)
	resized.connect(_fit_stage)
	_map_bg = TextureRect.new()
	_map_bg.name = "map_bg"
	_map_bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_map_bg.stretch_mode = TextureRect.STRETCH_SCALE
	_map_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(_map_bg)

	# HUD (real screen edges)
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top"]:
		m.add_theme_constant_override("margin_" + side, 12)
	m.add_theme_constant_override("margin_bottom", 12)
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(v)
	_hud_top = v
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back_button = UI.button("‹", "ghost", Vector2(46, 46), 32)
	back_button.name = "back_button"
	back_button.tooltip_text = Game.t("ui.back")
	UI.skin_button(back_button, "ui_btn_square", 14.0, Vector2(0, 0))
	back_button.add_theme_color_override("font_color", UI.INK)
	back_button.custom_minimum_size = Vector2(46, 46)
	back_button.pressed.connect(func(): Game.nav.go("home"))
	top.add_child(back_button)
	top.add_child(MetaUI.currency_bar())
	var title := UI.label(Game.t("map.title"), 28, UI.INK)   # kept for the tooltip/tests; the map speaks for itself
	title.name = "map_title"
	title.visible = false
	top.add_child(title)
	v.add_child(top)

	var tabs := HBoxContainer.new()
	tabs.add_theme_constant_override("separation", 6)
	tabs.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for era in range(1, DataDB.bal_i("campaign.eras", 5) + 1):
		var b := UI.button("", "ghost", Vector2(0, 44), 22)
		b.name = "era_%d" % era
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.pressed.connect(select_era.bind(era))
		tabs.add_child(b)
		era_buttons[era] = b
	v.add_child(tabs)
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(spacer)

	echo_hint = UI.panel()
	echo_hint.name = "echo_hint"
	var hb := VBoxContainer.new()
	hb.add_theme_constant_override("separation", 2)
	echo_hint.add_child(hb)
	_era_label = UI.label("", 20, UI.TEAL, HORIZONTAL_ALIGNMENT_CENTER)
	_era_label.name = "era_line"
	hb.add_child(_era_label)
	var eh := UI.label("♥ " + Game.t("map.echo_hint", [5]), 15, UI.RED, HORIZONTAL_ALIGNMENT_CENTER)
	hb.add_child(eh)
	v.add_child(echo_hint)
	_fit_stage()
	select_era(selected_era)


func _fit_stage() -> void:
	if stage == null:
		return
	var k := UI.cover_scale(size, SCREEN)
	stage.scale = Vector2(k, k)
	stage.position = (size - SCREEN * k) * 0.5 if size.x > 0.0 and size.y > 0.0 else Vector2.ZERO


func select_era(era: int) -> void:
	selected_era = era
	for e in era_buttons:
		var locked := not Progress.is_era_unlocked(_profile, e)
		var b: Button = era_buttons[e]
		var frame := "ui_tab_locked" if locked else ("ui_tab_active" if e == era else "ui_tab")
		if not UI.skin_button(b, frame, 14.0, Vector2(4, 2)):
			b.add_theme_stylebox_override("normal", UI.style(UI.ORANGE if e == era else (UI.LOCKED if locked else UI.PANEL)))
		for c in b.get_children():
			c.queue_free()
		b.text = str(e)
		if locked:   # padlock instead of the number
			var lock := SpriteFactory.icon("icon_lock", 24.0)
			if lock != null:
				b.text = ""
				lock.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
				lock.offset_left = -12
				lock.offset_right = 12
				lock.offset_top = -12
				lock.offset_bottom = 12
				b.add_child(lock)
			else:
				b.text = "🔒 %d" % e
		b.tooltip_text = Game.t("map.locked_era", [e - 1]) if locked else Game.t("map.era_tab", [e])
		b.add_theme_color_override("font_color", UI.LOCKED_INK if locked else UI.INK)
	_rebuild_path()


func _clear_stage_nodes() -> void:
	for c in stage.get_children():
		if c != _map_bg:
			stage.remove_child(c)
			c.queue_free()
	stage_buttons.clear()


func _rebuild_path() -> void:
	_clear_stage_nodes()
	var art := SpriteFactory.texture_of("map_era%d" % selected_era)
	_map_bg.texture = art
	_map_bg.visible = art != null
	if art != null:   # cover the 540 x 960 design area
		var sc := maxf(SCREEN.x / float(art.get_width()), SCREEN.y / float(art.get_height()))
		_map_bg.size = Vector2(art.get_width(), art.get_height()) * sc
		_map_bg.position = (SCREEN - _map_bg.size) * 0.5
	_flat_bg.visible = art == null
	_era_label.text = Game.t("home.era_line", [selected_era, Game.t("era.%d.short" % selected_era)])
	if not Progress.is_era_unlocked(_profile, selected_era):
		_add_note("era_locked_note", Game.t("map.locked_era", [selected_era - 1]))
		return
	var stages := DataDB.stages_of_era(selected_era)
	if stages.is_empty():
		_add_note("era_empty_note", Game.t("map.era_empty"))
		return
	var next := Progress.next_stage(_profile)
	var pts: Array = []
	for i in stages.size():
		pts.append(_pos_of(i))
	var trail := TrailDots.new()
	trail.name = "trail"
	trail.setup(pts, _unlocked_upto(stages))
	trail.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(trail)
	for i in stages.size():
		var idx := int(stages[i]["index"])
		var is_current: bool = int(next["era"]) == selected_era and int(next["stage"]) == idx
		stage.add_child(_make_node(idx, pts[i], is_current))


func _pos_of(i: int) -> Vector2:
	var f: Vector2 = NODE_POS[mini(i, NODE_POS.size() - 1)]
	return Vector2(SCREEN.x * f.x, SCREEN.y * f.y)


## Index (0-based) of the last stage the player may enter, for the trail colouring.
func _unlocked_upto(stages: Array) -> int:
	var last := 0
	for i in stages.size():
		if Progress.is_stage_unlocked(_profile, selected_era, int(stages[i]["index"])):
			last = i
	return last


func _add_note(note_name: String, text: String) -> void:
	var p := UI.panel()
	p.position = Vector2(60, 380)
	p.size = Vector2(SCREEN.x - 120, 140)
	var l := UI.label(text, 22, UI.LOCKED_INK, HORIZONTAL_ALIGNMENT_CENTER)
	l.name = note_name
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	p.add_child(l)
	stage.add_child(p)


func _make_node(idx: int, center: Vector2, is_current: bool) -> Control:
	var boss := DataDB.is_boss_stage(DataDB.stage_number(selected_era, idx))
	var unlocked := Progress.is_stage_unlocked(_profile, selected_era, idx)
	var cleared := Progress.is_stage_cleared(_profile, selected_era, idx)
	var sz := BOSS_SIZE if boss else NODE_SIZE
	var holder := Control.new()
	holder.name = "row_%d" % idx
	holder.position = center - Vector2(sz, sz) * 0.5
	holder.size = Vector2(sz, sz)
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var art_id := "ui_node_locked"
	if boss and unlocked:
		art_id = "ui_node_boss"
	elif is_current:
		art_id = "ui_node_open"
	elif cleared:
		art_id = "ui_node_done"
	elif unlocked:
		art_id = "ui_node_open"
	var medal := SpriteFactory.icon(art_id, Vector2(sz, sz))
	if medal != null:
		medal.name = "medal"
		holder.add_child(medal)
	else:   # flat fallback
		var flat := Panel.new()
		var bg := UI.GREEN if cleared else (UI.ORANGE if (is_current or unlocked) else UI.LOCKED)
		flat.add_theme_stylebox_override("panel", UI.style(bg, UI.BORDER, int(sz / 2), 3))
		flat.set_anchors_preset(Control.PRESET_FULL_RECT)
		flat.mouse_filter = Control.MOUSE_FILTER_IGNORE
		holder.add_child(flat)
	var portrait: Control = null
	if boss:   # the boss's face inside the medallion (dim while locked); the "B" / padlock only without that art
		portrait = SpriteFactory.icon("icon_boss_%d" % selected_era, sz * 0.66)
		if portrait != null:
			portrait.name = "boss_portrait"
			portrait.position = Vector2(sz * 0.17, sz * 0.14)
			portrait.modulate = Color.WHITE if unlocked else Color(0.32, 0.3, 0.3, 1.0)
			holder.add_child(portrait)
	var b := Button.new()
	b.name = "stage_%d" % idx
	b.size = Vector2(sz, sz)
	b.custom_minimum_size = Vector2(sz, sz)
	for st in ["normal", "hover", "pressed", "disabled", "focus"]:
		b.add_theme_stylebox_override(st, StyleBoxEmpty.new())
	b.add_theme_font_size_override("font_size", 26 if boss else 24)
	var fnt := UI.title_font()
	if fnt != null:
		b.add_theme_font_override("font", fnt)
	var ink := Color("FFF7E6") if (boss and unlocked) else UI.INK
	for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		b.add_theme_color_override(c, ink)
	b.add_theme_color_override("font_disabled_color", UI.LOCKED_INK)
	if boss and unlocked:
		b.add_theme_color_override("font_outline_color", Color("5B3A22"))
		b.add_theme_constant_override("outline_size", 5)
	if not unlocked:
		var lock := SpriteFactory.icon("icon_lock", sz * (0.3 if portrait != null else 0.5))
		if lock != null:
			b.text = ""
			lock.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
			var half := sz * (0.15 if portrait != null else 0.25)
			lock.offset_left = -half
			lock.offset_right = half
			lock.offset_top = -half + (sz * 0.2 if portrait != null else 0.0)
			lock.offset_bottom = half + (sz * 0.2 if portrait != null else 0.0)
			b.add_child(lock)
		else:
			b.text = "🔒"
		b.disabled = true
	else:
		b.text = "" if portrait != null else ("B" if boss else str(idx))
		b.pressed.connect(UI._tap_sound)
		b.pressed.connect(open_stage.bind(selected_era, idx))
	holder.add_child(b)
	stage_buttons[idx] = b
	if cleared:   # stars under the medallion
		var n := Progress.stage_stars(_profile, selected_era, idx)
		var row := HBoxContainer.new()
		row.name = "stars"
		row.add_theme_constant_override("separation", 1)
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		for i in 3:
			var star := SpriteFactory.icon("icon_star_on" if i < n else "icon_star_off", 20.0)
			if star != null:
				row.add_child(star)
		if row.get_child_count() == 0:
			row.add_child(UI.label(MetaUI.stars_text(n), 14, UI.INK))
		row.position = Vector2(sz * 0.5 - 31.0, sz - 2.0)
		row.size = Vector2(62, 20)
		holder.add_child(row)
	if boss:
		var bl := UI.label(Game.t("glossary.boss"), 14, UI.RED, HORIZONTAL_ALIGNMENT_CENTER)
		bl.autowrap_mode = TextServer.AUTOWRAP_OFF
		bl.add_theme_color_override("font_color", Color("C8453B"))
		bl.add_theme_color_override("font_outline_color", Color("FFF7E6"))
		bl.add_theme_constant_override("outline_size", 6)   # readable on light and dark maps
		bl.position = Vector2(sz * 0.5 - 40.0, -20.0)   # above the medallion (below it the trail arrives)
		bl.size = Vector2(80, 18)
		bl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		holder.add_child(bl)
	if is_current:   # Squirmy's pin bobs above the stage he is on
		var pin: Control = SpriteFactory.icon("icon_pin_squirmy", 46.0)
		if pin != null:
			pin.name = "you_are_here"
			pin.position = Vector2(sz * 0.5 - 23.0, -44.0)
			holder.add_child(pin)
			if DisplayServer.get_name() != "headless":
				var tw := pin.create_tween().bind_node(pin).set_loops()
				tw.tween_property(pin, "position:y", -50.0, 0.5).set_trans(Tween.TRANS_SINE)
				tw.tween_property(pin, "position:y", -42.0, 0.5).set_trans(Tween.TRANS_SINE)
		else:
			var here := UI.label(Game.t("map.current"), 14, UI.INK, HORIZONTAL_ALIGNMENT_CENTER)
			here.position = Vector2(sz * 0.5 - 40.0, sz + 2.0)
			here.size = Vector2(80, 18)
			holder.add_child(here)
	var rw: Dictionary = DataDB.stage(selected_era, idx).get("rewards", {})
	if bool(rw.get("echo", idx == 5)):
		var echo: Control = SpriteFactory.icon("icon_heart", 26.0)
		if echo == null:
			echo = UI.label("♥", 20, UI.RED, HORIZONTAL_ALIGNMENT_CENTER)
		echo.name = "echo_marker"
		echo.position = Vector2(sz - 12.0, -10.0)
		holder.add_child(echo)
	return holder


func open_stage(era: int, stage_idx: int) -> void:
	if Progress.is_stage_unlocked(_profile, era, stage_idx):
		Game.nav.go("prebattle", {"era": era, "stage": stage_idx})


## Dotted trail through the stage medallions (a gentle bend on every segment); the part the player can already
## walk is drawn darker.
class TrailDots extends Control:
	var _pts: Array = []
	var _open_upto := 0

	func setup(pts: Array, open_upto: int) -> void:
		_pts = pts
		_open_upto = open_upto

	func _draw() -> void:
		for i in range(_pts.size() - 1):
			var a: Vector2 = _pts[i]
			var b: Vector2 = _pts[i + 1]
			var mid := (a + b) * 0.5
			var perp := (b - a).orthogonal().normalized() * (LevelSelectScreen.TRAIL_BEND if i % 2 == 0 else -LevelSelectScreen.TRAIL_BEND)
			var ctrl := mid + perp
			var col := Color(0.33, 0.2, 0.1, 1.0 if i < _open_upto else 0.7)
			var rim := Color(1.0, 0.97, 0.88, 0.95 if i < _open_upto else 0.7)
			var prev := a
			var acc := 0.0
			var steps := 48
			for s in range(1, steps + 1):
				var t := float(s) / steps
				var p := a.lerp(ctrl, t).lerp(ctrl.lerp(b, t), t)
				acc += prev.distance_to(p)
				prev = p
				if acc >= LevelSelectScreen.TRAIL_DOT_GAP:
					acc = 0.0
					draw_circle(p, 5.6, rim)   # cream rim so the dots read on rivers and rocks too
					draw_circle(p, 3.9, col)
