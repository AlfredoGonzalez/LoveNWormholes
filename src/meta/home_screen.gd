class_name HomeScreen
extends Screen
## Home hub (mockup Home / HomeOffline): currency chips, Shards chip, Squirmy on the burrow, next-stage panel
## with the enemy role mix and Play, settings, daily-reward button (badge) and the bottom navigation.
## Popups (children of this screen): the offline Worm Farm claim (once per app session, only when coins are pending)
## and the Daily overlay (login reward, 3 quests, optional Bonus Capsule ad).
## Ad rewards are applied by Game's global listener (Quests.apply_reward); this screen only reacts to the
## resulting Economy / Quests signals. params.now (optional) overrides the clock, for tests.

# static background layout (fractions of the screen), tuned with the artist's mock
const COTTAGE_ID := "home_burrow_ver2"     # house + stone path picture (matted from the black/magenta pair)
const COTTAGE_HIT := Rect2(0.22, 0.15, 0.59, 0.30)   # the house, as fractions of the picture
const COTTAGE_SQUIRMY := Vector2(0.66, 0.585)         # Squirmy's feet on the path, fractions of the stage
const SQUIRMY_HIT_SIZE := Vector2(250.0, 300.0)   # tap area around Squirmy in art px (scaled with him)
const REST_FPS := 10.0
const REST_BLINK_START := 2     # frames of the "rest" sheet: blink = 2..6, the rest is breathing
const REST_BLINK_END := 6
const DOOR_POINT := Vector2(0.43, 0.365)    # where the camera dives into the house (fractions of the stage)
const ZOOM_DOOR := 2.6
const STATIC_PATH_FRAC := 0.51
const STATIC_BURROW_X := 0.06
const STATIC_BURROW_W := 0.46
const STATIC_SQUIRMY_X := 0.78
const STATIC_SQUIRMY_W := 0.20
# active tab: only its ICON rises and grows (scale about its bottom-centre) on entering; every tab icon trembles when tapped
const ACTIVE_SCALE := 1.75
const ACTIVE_RISE := 8.0
const ACTIVE_WOBBLE_DEG := 3.0
const NAV := ["squad", "upgrades", "capsules", "shop", "map"]
const NAV_ROUTES := {"squad": "squad", "upgrades": "upgrades", "capsules": "capsules", "shop": "shop", "map": "levels"}
const SKY := Color("CFE9F2")
const GROUND := Color("8FBF6A")

# --- sliding Home (parallax) tuning ---
const SCREEN := Vector2(540, 960)
const LAYER_IDS := ["home_sky", "home_far", "home_mid", "home_ground", "home_front"]
const LAYER_FACTORS := {"home_sky": 0.10, "home_far": 0.25, "home_mid": 0.50, "home_ground": 1.0, "home_front": 1.0}
const OVERSCROLL := 60.0        # px of soft edge give on each side
const DRAG_THRESHOLD := 8.0     # px before a press becomes a drag
const PATH_FRAC := 0.60         # height fraction of the ground art where the dirt path (feet line) lies
const BURROW_WIDTH_FRAC := 0.35 # house width / screen width
const BURROW_X := 160.0         # house left edge, screen px at camera 0
const BURROW_FOOT_DY := 14.0    # house bottom below the path line (its own dirt patch)
const SQUIRMY_WIDTH_FRAC := 0.15
const SQUIRMY_VISIBLE_W := 245.0  # visible width of the idle frame (px) used to scale to SQUIRMY_WIDTH_FRAC
const SQUIRMY_X := 425.0        # Squirmy feet x, screen px at camera 0
const HINT_DELAY := 0.7
const HINT_DURATION := 1.8
const HINT_PX := 100.0

var play_button: Button
var settings_button: Button
var _squirmy: Node = null
var _rest_timer: Timer
var _rest_seq: Array = []
var _rest_i := 0
var _reacting := false
var _leaving := false
var static_stage: Control    # fixed-background scene (bg, house, Squirmy), scaled to cover the screen
var daily_button: Button
var daily_badge: Label
var nav_buttons := {}          # nav id -> Button
var nav_notes := {}            # nav id -> Label (unlock note / coming soon)
var nav_icons := {}            # nav id -> its icon (trembles when tapped)
var nav_dots := {}             # nav id -> Control (alert dot)
var shards_chip: Control
var offline_popup: Control
var offline_claim_button: Button
var offline_double_button: Button
var daily_overlay: Control
var login_claim_button: Button
var quest_claim_buttons := {}  # quest id -> Button
var bonus_button: Button
var next_stage := {}
var stage_line: Label
var era_line: Label
var role_chips: Array = []
var _profile: Dictionary
var _bar_slot: HBoxContainer
var _bar: Control
var _daily_body: VBoxContainer
var _offline_pending := 0
var cam: HomeCamera            # null in the fallback scene
var layers := {}               # art id -> TextureRect (parallax layers)
var drag_area: Control
var world_width := 0.0
var hint_chevron: Label
var _press_pos := Vector2.ZERO
var _pressed := false
var _hint_t := -1.0            # < 0: not started / finished
var _hint_done := false
var _hint_done_by_user := false


func _now() -> float:
	return float(params.get("now", Time.get_unix_time_from_system()))


func _ready() -> void:
	_profile = Game.save.profile
	if Story.ending_pending(_profile):   # game_completed and the ending comic not seen yet: play it, then back here
		var r := Story.route(_profile, "ending", "home")
		Game.nav.go.call_deferred(r[0], r[1])
		return
	next_stage = Progress.next_stage(_profile)
	_build()
	_zoom_out_arrival()
	_connect_signals()
	# Offline Worm Farm: shown once per Home visit, only when something is pending.
	_offline_pending = Game.economy.offline_pending(_now(), Game.shop.offline_extra_hours())
	if _offline_pending > 0 and not Game.offline_popup_shown:
		Game.offline_popup_shown = true
		_show_offline()
	Game.mark_seen(_now())   # last_seen, and the farm timer starts on the very first visit


func _exit_tree() -> void:
	if Game.economy != null:
		for pair in [[Game.economy.currency_changed, _on_currency], [Game.economy.offline_claimed, _on_offline_claimed],
				[Game.economy.daily_claimed, _on_daily_claimed]]:
			if (pair[0] as Signal).is_connected(pair[1]):
				(pair[0] as Signal).disconnect(pair[1])
	if Game.quests != null and Game.quests.changed.is_connected(_on_quests_changed):
		Game.quests.changed.disconnect(_on_quests_changed)
	if Game.ads != null and Game.ads.availability_changed.is_connected(_on_availability):
		Game.ads.availability_changed.disconnect(_on_availability)


func _connect_signals() -> void:
	Game.economy.currency_changed.connect(_on_currency)
	Game.economy.offline_claimed.connect(_on_offline_claimed)
	Game.economy.daily_claimed.connect(_on_daily_claimed)
	Game.quests.changed.connect(_on_quests_changed)
	Game.ads.availability_changed.connect(_on_availability)


# ------------------------------------------------------------------ scene (background, burrow, Squirmy)

func _build_legacy_scene() -> void:
	add_child(UI.background(SKY))
	var ground := ColorRect.new()
	ground.color = GROUND
	ground.set_anchors_preset(Control.PRESET_FULL_RECT)
	ground.anchor_top = 0.46
	ground.offset_top = 0
	ground.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ground)
	# Burrow and Squirmy (placeholders until real art).
	var base_tex := SpriteFactory.texture_of("base_p%d" % int(next_stage.get("era", 1)))
	var burrow: Control
	if base_tex != null:   # the player's base of the current era (base_p<era>), bottom on the ground line
		var bw := 230.0
		var bh := bw * float(base_tex.get_height()) / maxf(1.0, float(base_tex.get_width()))
		burrow = SpriteFactory.rect_of(base_tex, Vector2(bw, bh), SpriteFactory.facing_of("base_p%d" % int(next_stage.get("era", 1))) == "left")
		burrow.position = Vector2(10, 500.0 - bh)
	else:
		burrow = UI.placeholder(Game.t("hero.player_base"), Color("B07A4A"), Vector2(210, 170))
		burrow.position = Vector2(20, 330)
	burrow.name = "burrow"
	burrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(burrow)
	_spawn_squirmy(self, Vector2(390, 470), 0.5)


func _spawn_squirmy(parent: Node, feet: Vector2, sc: float) -> void:
	var squirmy := SpriteFactory.make_animated("squirmy")
	squirmy.name = "squirmy"
	squirmy.position = feet
	squirmy.scale = Vector2(sc, sc)
	parent.add_child(squirmy)
	if not squirmy.has_method("play_row"):
		return
	if squirmy.has_method("has_row") and squirmy.has_row("rest"):
		_start_rest(squirmy)
		# tap Squirmy: he waves or celebrates (random)
		var hit := Control.new()
		hit.name = "squirmy_hit"
		var w := SQUIRMY_HIT_SIZE.x * sc
		var h := SQUIRMY_HIT_SIZE.y * sc
		hit.size = Vector2(w, h)
		hit.position = feet + Vector2(-w * 0.5, -h)
		hit.mouse_filter = Control.MOUSE_FILTER_STOP
		hit.gui_input.connect(func(e: InputEvent):
			if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
				squirmy_react())
		parent.add_child(hit)
	else:
		squirmy.play_row("idle")


## Rest behaviour: a few calm breaths, then one blink, repeat. Driven frame by frame from the "rest" sheet (frames
## 2-6 are the blink, the others are breathing with open eyes).
func _start_rest(squirmy: Node) -> void:
	_squirmy = squirmy
	squirmy.play_row("rest")
	squirmy.sprite.pause()
	_rest_seq = _build_rest_sequence()
	_rest_i = 0
	squirmy.sprite.frame = int(_rest_seq[0])
	_rest_timer = Timer.new()
	_rest_timer.name = "rest_timer"
	_rest_timer.wait_time = 1.0 / REST_FPS
	_rest_timer.timeout.connect(_rest_tick)
	squirmy.add_child(_rest_timer)
	_rest_timer.start()


func _build_rest_sequence() -> Array:
	var seq: Array = []
	var breaths := randi_range(2, 3)
	for _b in breaths:
		for f in range(REST_BLINK_END + 1, 25):
			seq.append(f)
		for f in range(0, REST_BLINK_START):
			seq.append(f)
	for f in range(REST_BLINK_START, REST_BLINK_END + 1):
		seq.append(f)
	return seq


func _rest_tick() -> void:
	if _squirmy == null or not is_instance_valid(_squirmy) or _reacting:
		return
	_rest_i += 1
	if _rest_i >= _rest_seq.size():
		_rest_seq = _build_rest_sequence()
		_rest_i = 0
	_squirmy.sprite.frame = int(_rest_seq[_rest_i])


## Tap on Squirmy: wave ("idle") or celebrate, chosen at random, once; then back to resting.
func squirmy_react(row := "") -> void:
	if _squirmy == null or not is_instance_valid(_squirmy) or _reacting:
		return
	var rows: Array = []
	for r in ["idle", "celebrate"]:
		if _squirmy.has_row(r):
			rows.append(r)
	if rows.is_empty():
		return
	var pick: String = row if row != "" and rows.has(row) else str(rows[randi() % rows.size()])
	_reacting = true
	_squirmy.play_row(pick)
	var sf: SpriteFrames = _squirmy.sprite.sprite_frames
	var secs := float(sf.get_frame_count(pick)) / maxf(1.0, sf.get_animation_speed(pick))
	await get_tree().create_timer(secs).timeout
	_reacting = false
	if is_instance_valid(_squirmy) and _squirmy.is_inside_tree():
		_squirmy.play_row("rest")
		_squirmy.sprite.pause()
		_rest_seq = _build_rest_sequence()
		_rest_i = 0
		_squirmy.sprite.frame = int(_rest_seq[0])


## Fixed one-picture background (`bg_home_static`): covers the screen, burrow and Squirmy stand on its path.
## False (nothing added) when that art is missing.
func _build_static() -> bool:
	var t := SpriteFactory.texture_of("bg_home_static")
	if t == null:
		return false
	var sc := maxf(SCREEN.x / float(t.get_width()), SCREEN.y / float(t.get_height()))
	var size := Vector2(t.get_width(), t.get_height()) * sc
	var bg := TextureRect.new()
	bg.name = "bg_static"
	bg.texture = t
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.size = size
	bg.position = (SCREEN - size) * 0.5
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	# everything of the scene lives in a 540 x 960 stage scaled to cover the real (maybe taller) screen
	static_stage = Control.new()
	static_stage.name = "stage"
	static_stage.size = SCREEN
	static_stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(static_stage)
	resized.connect(_fit_static_stage)
	static_stage.add_child(bg)
	var cottage := SpriteFactory.texture_of(COTTAGE_ID)
	if cottage != null:   # the cottage + stone path picture lies over the background (same cover rect)
		var over := TextureRect.new()
		over.name = "cottage"
		over.texture = cottage
		over.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		over.stretch_mode = TextureRect.STRETCH_SCALE
		over.size = size
		over.position = bg.position
		over.mouse_filter = Control.MOUSE_FILTER_IGNORE
		static_stage.add_child(over)
		var hit := Control.new()   # tap the house: open "Mi casita"
		hit.name = "burrow"
		hit.position = bg.position + Vector2(size.x * COTTAGE_HIT.position.x, size.y * COTTAGE_HIT.position.y)
		hit.size = Vector2(size.x * COTTAGE_HIT.size.x, size.y * COTTAGE_HIT.size.y)
		hit.mouse_filter = Control.MOUSE_FILTER_STOP
		hit.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		hit.gui_input.connect(func(e: InputEvent):
			if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
				_open_house())
		static_stage.add_child(hit)
		_spawn_squirmy(static_stage, SCREEN * COTTAGE_SQUIRMY, SCREEN.x * STATIC_SQUIRMY_W / SQUIRMY_VISIBLE_W)
		_fit_static_stage()
		return true
	var path_y := SCREEN.y * STATIC_PATH_FRAC
	var bt := SpriteFactory.texture_of("home_burrow")
	var burrow: Control
	if bt != null:
		var bw := SCREEN.x * STATIC_BURROW_W
		var bh := bw * float(bt.get_height()) / float(bt.get_width())
		burrow = SpriteFactory.rect_of(bt, Vector2(bw, bh))
		burrow.position = Vector2(SCREEN.x * STATIC_BURROW_X, path_y + BURROW_FOOT_DY - bh)
	else:
		burrow = UI.placeholder(Game.t("hero.player_base"), Color("B07A4A"), Vector2(190, 150))
		burrow.position = Vector2(SCREEN.x * STATIC_BURROW_X, path_y - 150.0)
	burrow.name = "burrow"
	burrow.mouse_filter = Control.MOUSE_FILTER_STOP   # tap the house: open "Mi casita"
	burrow.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	burrow.gui_input.connect(func(e: InputEvent):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			_open_house())
	static_stage.add_child(burrow)
	_spawn_squirmy(static_stage, Vector2(SCREEN.x * STATIC_SQUIRMY_X, path_y), SCREEN.x * STATIC_SQUIRMY_W / SQUIRMY_VISIBLE_W)
	_fit_static_stage()
	return true


func _fit_static_stage() -> void:
	if static_stage == null:
		return
	var k := UI.cover_scale(size, SCREEN)
	static_stage.scale = Vector2(k, k)
	static_stage.position = (size - SCREEN * k) * 0.5 if size.x > 0.0 and size.y > 0.0 else Vector2.ZERO


func _open_house() -> void:
	if _leaving:
		return
	_leaving = true
	if static_stage == null or DisplayServer.get_name() == "headless":
		Game.nav.go("house")
		return
	var fade := _black_overlay(0.0)
	var tw := create_tween().set_parallel(true)
	tw.tween_method(_set_zoom, 1.0, ZOOM_DOOR, 0.55).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tw.tween_property(fade, "color:a", 1.0, 0.35).set_delay(0.22)
	tw.chain().tween_callback(func(): Game.nav.go("house", {"zoom": "in"}))


func _black_overlay(alpha: float) -> ColorRect:
	var fade := ColorRect.new()
	fade.name = "zoom_fade"
	fade.color = Color(0.05, 0.03, 0.02, alpha)
	fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(fade)
	return fade


## Zooms the fixed scene about the house door (z = 1 is the normal cover fit).
func _set_zoom(z: float) -> void:
	if static_stage == null:
		return
	var k := UI.cover_scale(size, SCREEN)
	var base := (size - SCREEN * k) * 0.5 if size.x > 0.0 and size.y > 0.0 else Vector2.ZERO
	var d := SCREEN * DOOR_POINT
	static_stage.scale = Vector2(k, k) * z
	static_stage.position = base + k * d * (1.0 - z)


## Coming back from "Mi casita": start zoomed on the door and settle out, fading in from dark.
func _zoom_out_arrival() -> void:
	if static_stage == null or DisplayServer.get_name() == "headless" or str(params.get("zoom", "")) != "out":
		return
	var fade := _black_overlay(1.0)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_zoom(ZOOM_DOOR)
	var tw := create_tween().set_parallel(true)
	tw.tween_method(_set_zoom, ZOOM_DOOR, 1.0, 0.55).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(fade, "color:a", 0.0, 0.45)
	tw.chain().tween_callback(fade.queue_free)


## Builds the parallax world; false (nothing added) when any layer art is missing.
func _build_parallax() -> bool:
	var texs := {}
	for id in LAYER_IDS:
		var t := SpriteFactory.texture_of(id)
		if t == null:
			return false
		texs[id] = t
	var gt: Texture2D = texs["home_ground"]
	var gscale := SCREEN.y / float(gt.get_height())
	world_width = float(gt.get_width()) * gscale - 2.0 * OVERSCROLL
	cam = HomeCamera.new(maxf(0.0, world_width - SCREEN.x), OVERSCROLL)
	var world := Control.new()
	world.name = "world"
	world.set_anchors_preset(Control.PRESET_FULL_RECT)
	world.clip_contents = true
	world.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(world)
	for id in LAYER_IDS:
		var t: Texture2D = texs[id]
		var f: float = LAYER_FACTORS[id]
		# cover vertically; wider when the slower layer needs more to span screen + travel (+ overscroll)
		var sc := maxf(SCREEN.y / float(t.get_height()), (SCREEN.x + (cam.max_x + 2.0 * OVERSCROLL) * f) / float(t.get_width()))
		var r := TextureRect.new()
		r.name = id
		r.texture = t
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_SCALE
		r.size = Vector2(t.get_width(), t.get_height()) * sc
		r.position = Vector2(0, SCREEN.y - r.size.y)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		world.add_child(r)
		layers[id] = r
	# Burrow and Squirmy ride on the ground layer, feet on the dirt path.
	var ground: TextureRect = layers["home_ground"]
	var path_y := ground.size.y * PATH_FRAC
	var bt := SpriteFactory.texture_of("home_burrow")
	var burrow: Control
	if bt != null:
		var bw := SCREEN.x * BURROW_WIDTH_FRAC
		var bh := bw * float(bt.get_height()) / float(bt.get_width())
		burrow = SpriteFactory.rect_of(bt, Vector2(bw, bh))
		burrow.position = Vector2(BURROW_X + OVERSCROLL, path_y + BURROW_FOOT_DY - bh)
	else:
		burrow = UI.placeholder(Game.t("hero.player_base"), Color("B07A4A"), Vector2(190, 150))
		burrow.position = Vector2(BURROW_X + OVERSCROLL, path_y - 150.0)
	burrow.name = "burrow"
	burrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ground.add_child(burrow)
	_spawn_squirmy(ground, Vector2(SQUIRMY_X + OVERSCROLL, path_y), SCREEN.x * SQUIRMY_WIDTH_FRAC / SQUIRMY_VISIBLE_W)
	# the front layer is drawn after (over) the characters
	world.move_child(layers["home_front"], -1)
	drag_area = Control.new()
	drag_area.name = "drag_area"
	drag_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	drag_area.mouse_filter = Control.MOUSE_FILTER_STOP
	drag_area.gui_input.connect(_on_drag_input)
	add_child(drag_area)
	hint_chevron = UI.label("\u203a", 56, Color.WHITE, HORIZONTAL_ALIGNMENT_CENTER)
	hint_chevron.name = "swipe_hint"
	hint_chevron.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	hint_chevron.offset_left = -40
	hint_chevron.offset_top = -40
	hint_chevron.offset_right = -4
	hint_chevron.offset_bottom = 40
	hint_chevron.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hint_chevron.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.5))
	hint_chevron.add_theme_constant_override("outline_size", 6)
	add_child(hint_chevron)
	_hint_t = -HINT_DELAY
	apply_camera()
	set_process(true)
	return true


## Positions every parallax layer from the camera.
func apply_camera() -> void:
	if cam == null:
		return
	for id in layers:
		(layers[id] as Control).position.x = cam.layer_x(LAYER_FACTORS[id])


func _process(delta: float) -> void:
	if cam == null:
		return
	if not _hint_done and _hint_t < HINT_DURATION and not cam.dragging:
		_hint_t += delta
		if _hint_t >= 0.0:
			var u := clampf(_hint_t / HINT_DURATION, 0.0, 1.0)
			cam.x = HINT_PX * sin(PI * u) * sin(PI * u)
			cam.vel = 0.0
			if u >= 1.0:
				_hint_done = true
				cam.x = 0.0
	else:
		cam.step(delta)
	if hint_chevron != null:   # subtle blink at the right edge until the first drag
		hint_chevron.modulate.a = (0.35 + 0.45 * absf(sin(Time.get_ticks_msec() / 400.0))) if not _hint_done_by_user else 0.0
	apply_camera()


func _on_drag_input(event: InputEvent) -> void:
	if cam == null:
		return
	if event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_pressed = true
			_press_pos = event.position
		else:
			_pressed = false
			if cam.dragging:
				cam.end_drag()
	elif event is InputEventMouseMotion and _pressed:
		if not cam.dragging:
			if (event.position - _press_pos).length() >= DRAG_THRESHOLD:
				start_drag()
				cam.drag_move(event.position.x - _press_pos.x)
		else:
			cam.drag_move(event.relative.x)


## Begins a drag (also cancels the intro hint).
func start_drag() -> void:
	_hint_done = true
	_hint_done_by_user = true
	cam.begin_drag()



# ------------------------------------------------------------------ layout

func _build() -> void:
	if not _build_static() and not _build_parallax():
		_build_legacy_scene()

	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		m.add_theme_constant_override("margin_" + side, 12)
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(v)

	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	_bar_slot = HBoxContainer.new()
	_bar_slot.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(_bar_slot)
	_refresh_bar()
	settings_button = _square_button("⚙", "icon_settings")
	settings_button.name = "settings_button"
	settings_button.pressed.connect(func(): Game.nav.go("settings"))
	top.add_child(settings_button)
	daily_button = _square_button("◉", "icon_quests")
	daily_button.name = "daily_button"
	daily_button.tooltip_text = Game.t("home.daily_badge")
	daily_button.pressed.connect(open_daily)
	top.add_child(daily_button)
	daily_badge = UI.label("", 12, Color.WHITE, HORIZONTAL_ALIGNMENT_CENTER)
	daily_badge.name = "daily_badge"
	daily_badge.autowrap_mode = TextServer.AUTOWRAP_OFF
	var badge_art := NineStyle.make("ui_badge", 9.0, Vector2(5, 0))
	daily_badge.add_theme_stylebox_override("normal", badge_art if badge_art != null else UI.style(UI.RED, UI.BORDER, 10, 2, false))
	daily_badge.add_theme_color_override("font_color", Color.WHITE)
	daily_badge.custom_minimum_size = Vector2(18, 18)
	daily_badge.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	daily_badge.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	daily_badge.offset_left = 4
	daily_badge.offset_right = 4
	daily_badge.offset_top = -6
	daily_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	daily_button.add_child(daily_badge)
	v.add_child(top)

	var row2 := HBoxContainer.new()
	shards_chip = UI.chip("◇", Game.t("home.shards", [_shards(), DataDB.bal_i("campaign.eras", 5)]), "icon_shard")
	shards_chip.custom_minimum_size.y = 40
	shards_chip.name = "shards_chip"
	row2.add_child(shards_chip)
	v.add_child(row2)

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(spacer)

	v.add_child(_build_stage_panel())
	var gap := Control.new()   # lifts the stage card clear of the (grown) active tab
	gap.name = "nav_gap"
	gap.custom_minimum_size = Vector2(0, 26)
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(gap)
	v.add_child(_build_nav())
	_refresh_alerts()


func _build_stage_panel() -> Control:
	var p := UI.panel()
	var frame := NineStyle.make("ui_panel_stage", 16.0, Vector2(18, 12))
	if frame != null:
		p.add_theme_stylebox_override("panel", frame)
	p.name = "stage_panel"
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 6)
	p.add_child(box)
	var era := int(next_stage["era"])
	var st := int(next_stage["stage"])
	era_line = UI.label(Game.t("home.era_line", [era, Game.t("era.%d.short" % era)]), 18, UI.TEAL)
	era_line.name = "era_line"
	box.add_child(era_line)
	stage_line = UI.label(_stage_text(era, st), 24, UI.INK)
	stage_line.name = "stage_line"
	box.add_child(stage_line)
	if Progress.is_stage_cleared(_profile, era, st):
		var done := UI.label(Game.t("home.all_cleared"), 14, UI.LOCKED_INK)
		done.name = "all_cleared_note"
		box.add_child(done)
	var chips := HFlowContainer.new()
	chips.name = "role_chips"
	chips.add_theme_constant_override("h_separation", 6)
	chips.add_theme_constant_override("v_separation", 4)
	var mix := _role_mix(DataDB.stage(era, st))
	for r in DataDB.ROLES:
		if mix.has(r):
			var c := UI.chip("", Game.t("home.scout_item", [Game.t("role." + r), mix[r]]))
			var tag := NineStyle.make("ui_tag", 11.0, Vector2(12, 2))
			if tag != null:
				c.add_theme_stylebox_override("panel", tag)
			c.name = "role_" + r
			chips.add_child(c)
			role_chips.append(c)
	box.add_child(chips)
	play_button = UI.button(Game.t("home.play"), "primary", Vector2(0, 72), 32)
	play_button.name = "play_button"
	if UI.skin_button(play_button, "ui_btn_play", 36.0, Vector2(16, 6)):
		play_button.add_theme_constant_override("outline_size", 0)
	play_button.pressed.connect(_on_play)
	box.add_child(play_button)
	return p


func _stage_text(era: int, st: int) -> String:
	var n := Game.t("map.stage", [st])
	var key := "stage.%d.%d.name" % [era, st]
	var def := DataDB.stage(era, st)
	var title := ""
	if bool(def.get("rewards", {}).get("boss", false)) or DataDB.is_boss_stage(DataDB.stage_number(era, st)):
		for w in def.get("waves", []):
			if w.has("boss"):
				title = Game.t(str(DataDB.boss(str(w["boss"])).get("name_key", "")))
	elif Localization.has_key(key):
		title = Game.t(key)
	if title == "":
		return n
	return Game.t("home.stage_line", [st, title])


## Enemy role mix of a stage from its waves (bosses add their role and escorts): {role: count}.
static func _role_mix(stage_def: Dictionary) -> Dictionary:
	var mix := {}
	for w in stage_def.get("waves", []):
		if w.has("enemy"):
			var e := DataDB.enemy(str(w["enemy"]))
			if not e.is_empty():
				mix[e["role"]] = int(mix.get(e["role"], 0)) + int(w.get("count", 1))
		elif w.has("boss"):
			var b := DataDB.boss(str(w["boss"]))
			if not b.is_empty():
				mix[b["role"]] = int(mix.get(b["role"], 0)) + 1
				for esc in b.get("escorts", []):
					var e2 := DataDB.enemy(str(esc.get("enemy", "")))
					if not e2.is_empty():
						mix[e2["role"]] = int(mix.get(e2["role"], 0)) + int(esc.get("count", 1))
	return mix


func _build_nav() -> Control:
	var h := HBoxContainer.new()
	h.name = "nav"
	h.add_theme_constant_override("separation", 6)
	for f in NAV:
		var col := VBoxContainer.new()
		col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		col.add_theme_constant_override("separation", 2)
		var b := UI.button(Game.t("nav." + f), "ghost", Vector2(0, 60), 15)
		b.name = "nav_" + f
		b.clip_text = true
		col.add_child(b)
		var locked_now: bool = f != "map" and (not Progress.feature_unlocked(_profile, f) or not Game.nav.can_go(NAV_ROUTES[f]))
		var painted := _skin_tab(b, f, locked_now)
		nav_buttons[f] = b
		var dot := Panel.new()
		dot.name = "dot_" + f
		dot.add_theme_stylebox_override("panel", UI.style(UI.RED, UI.BORDER, 8, 2, false))
		dot.custom_minimum_size = Vector2(16, 16)
		dot.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		dot.offset_left = -14
		dot.offset_top = -4
		dot.offset_right = 2
		dot.offset_bottom = 12
		dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		dot.visible = false
		b.add_child(dot)
		nav_dots[f] = dot
		var note: Label
		var route: String = NAV_ROUTES[f]
		if f != "map" and not Progress.feature_unlocked(_profile, f):
			b.disabled = true
			note = UI.locked_note(Progress.feature_unlock_stage(f))
		elif f != "map" and not Game.nav.can_go(route):
			b.disabled = true
			note = UI.label(Game.t("meta.coming_soon"), 12, UI.LOCKED_INK, HORIZONTAL_ALIGNMENT_CENTER)
		else:
			b.pressed.connect(func(): _tap_tab(f, route))
			note = UI.label("", 12, UI.LOCKED_INK, HORIZONTAL_ALIGNMENT_CENTER)
		note.name = "note_" + f
		if b.disabled and not Progress.feature_unlocked(_profile, f):   # short "Lv. N" note
			note.text = Game.t("ui.level_short", [Progress.feature_unlock_stage(f)])
		if painted:   # painted tab: the unlock level sits small inside the tab, under the padlock
			note.add_theme_font_size_override("font_size", 12)
			note.add_theme_color_override("font_color", UI.INK)
			note.autowrap_mode = TextServer.AUTOWRAP_OFF
			note.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
			note.offset_top = -22
			note.offset_bottom = -8
			note.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(note)
		else:
			note.add_theme_font_size_override("font_size", 12)
			note.custom_minimum_size = Vector2(0, 30)
			col.add_child(note)
		nav_notes[f] = note
		h.add_child(col)
	return h


# ------------------------------------------------------------------ painted frames

## Square top-corner button: painted frame + icon (text symbol only when the art is missing).
func _square_button(symbol: String, icon_id: String) -> Button:
	var b := UI.button(symbol, "ghost", Vector2(52, 52), 24)
	if UI.skin_button(b, "ui_btn_square", 14.0, Vector2(0, 0)):
		b.custom_minimum_size = Vector2(46, 46)
		var art := SpriteFactory.icon(icon_id, 30.0)
		if art != null:
			b.text = ""
			art.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
			art.offset_left = -15
			art.offset_right = 15
			art.offset_top = -15
			art.offset_bottom = 15
			b.add_child(art)
	return b


## Dresses a navigation button with its tab frame (normal / active / locked) and icon. False when art is missing.
func _skin_tab(b: Button, f: String, locked: bool) -> bool:
	var id := "ui_tab_locked" if locked else ("ui_tab_active" if f == "map" else "ui_tab")
	if not UI.skin_button(b, id, 16.0, Vector2(4, 4), "ui_tab_locked"):
		return false
	b.custom_minimum_size = Vector2(0, 84)
	b.add_theme_constant_override("outline_size", 0)
	b.tooltip_text = b.text   # no printed title on the tab (icon only); kept for accessibility / hover
	b.text = ""
	var icon_id := "icon_lock" if locked else ("icon_capsule" if f == "capsules" else "icon_nav_" + f)
	var isz := 48.0 if not locked else 40.0
	var art := SpriteFactory.icon(icon_id, isz)
	if art != null:
		art.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
		art.offset_top = 14 if not locked else 10
		art.offset_bottom = art.offset_top + isz
		art.offset_left = -isz * 0.5
		art.offset_right = isz * 0.5
		b.add_child(art)
		nav_icons[f] = art
		art.pivot_offset = Vector2(isz * 0.5, isz * 0.5)
		if f == "map" and not locked:
			art.z_index = 2
			art.pivot_offset = Vector2(isz * 0.5, isz)
			if DisplayServer.get_name() != "headless":
				b.ready.connect(func(): _animate_active_tab(art), CONNECT_ONE_SHOT)
	return true


## Selected-tab feel: the icon pops up and grows with a bounce.
func _animate_active_tab(art: Control) -> void:
	if not is_instance_valid(art) or not art.is_inside_tree():
		return
	var t := art.create_tween().bind_node(art)
	t.set_parallel(true)
	t.tween_property(art, "scale", Vector2.ONE * ACTIVE_SCALE, 0.45).from(Vector2.ONE).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	for prop in ["offset_top", "offset_bottom"]:
		t.tween_property(art, prop, float(art.get(prop)) - ACTIVE_RISE, 0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


## A quick tremble of a tab icon (played when the tab is tapped).
func _wobble_once(art: Control) -> void:
	if art == null or not is_instance_valid(art) or not art.is_inside_tree():
		return
	var t := art.create_tween().bind_node(art)
	for i in 3:
		t.tween_property(art, "rotation_degrees", ACTIVE_WOBBLE_DEG * 2.0, 0.05)
		t.tween_property(art, "rotation_degrees", -ACTIVE_WOBBLE_DEG * 2.0, 0.05)
	t.tween_property(art, "rotation_degrees", 0.0, 0.05)


## Tab tapped: the icon trembles, then we go (immediately in headless / tests).
func _tap_tab(f: String, route: String) -> void:
	var art: Control = nav_icons.get(f)
	if art != null and DisplayServer.get_name() != "headless":
		_wobble_once(art)
		await get_tree().create_timer(0.28).timeout
		if not is_inside_tree():
			return
	Game.nav.go(route)


# ------------------------------------------------------------------ chips, alerts

func _shards() -> int:
	var n := 0
	for era in range(1, DataDB.bal_i("campaign.eras", 5) + 1):
		if Progress.highest_in_era(_profile, era) >= DataDB.bal_i("campaign.boss_stage", 10):
			n += 1
	return n


func _refresh_bar() -> void:
	if _bar != null and is_instance_valid(_bar):
		_bar_slot.remove_child(_bar)
		_bar.queue_free()
	_bar = MetaUI.currency_bar()
	_bar_slot.add_child(_bar)


func _daily_alerts() -> int:
	var n := 1 if Game.economy.can_claim_daily(_now()) else 0
	return n + Game.quests.claimable_count(_now())


func _can_upgrade_something() -> bool:
	var e: Economy = Game.economy
	var coins := e.get_amount("coins")
	for era in range(1, DataDB.bal_i("campaign.eras", 5) + 1):
		if not Progress.is_era_unlocked(_profile, era):
			continue
		for u in DataDB.units_of_era(era):
			var cost := e.unit_upgrade_cost(e.unit_level(str(u["id"])) + 1)
			if cost >= 0 and coins >= cost:
				return true
	for cost in [e.burrow_cost(e.burrow_level() + 1), e.base_cost(e.base_level() + 1)]:
		if cost >= 0 and coins >= cost:
			return true
	return false


func _refresh_alerts() -> void:
	var n := _daily_alerts()
	daily_badge.text = str(n)
	daily_badge.visible = n > 0
	var up: Control = nav_dots["upgrades"]
	up.visible = Progress.feature_unlocked(_profile, "upgrades") and _can_upgrade_something()


func has_alert(nav_id: String) -> bool:
	return nav_dots.has(nav_id) and (nav_dots[nav_id] as Control).visible


func _on_currency(_c: String, _v: int, _d: int) -> void:
	_refresh_bar()
	_refresh_alerts()


func _on_quests_changed() -> void:
	_refresh_alerts()
	_rebuild_daily()


func _on_availability(placement: String) -> void:
	if placement == "double_farm" and offline_double_button != null and is_instance_valid(offline_double_button):
		_refresh_double_farm()
	elif placement == "bonus_capsule":
		_rebuild_daily()


# ------------------------------------------------------------------ navigation

func _on_play() -> void:
	Game.nav.go("prebattle", {"era": int(next_stage["era"]), "stage": int(next_stage["stage"])})


func _toast(text: String) -> void:
	var p := UI.panel(UI.GOLD)
	p.name = "toast"
	p.add_child(UI.label(text, 18, UI.INK, HORIZONTAL_ALIGNMENT_CENTER))
	p.set_anchors_preset(Control.PRESET_CENTER_TOP)
	p.offset_top = 120
	p.offset_left = -150
	p.offset_right = 150
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(p)
	if is_inside_tree():
		get_tree().create_timer(2.5).timeout.connect(p.queue_free)


func _popup_shell(popup_name: String) -> Array:
	## Returns [overlay, content VBox] (dim background + centered panel).
	var overlay := Control.new()
	overlay.name = popup_name
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.55)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(center)
	var panel := UI.panel()
	panel.custom_minimum_size = Vector2(470, 0)
	center.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	panel.add_child(box)
	add_child(overlay)
	return [overlay, box]


# ------------------------------------------------------------------ offline Worm Farm popup

func _show_offline() -> void:
	var shell := _popup_shell("offline_popup")
	offline_popup = shell[0]
	var box: VBoxContainer = shell[1]
	var e: Economy = Game.economy
	var cap := e.offline_cap_hours(Game.shop.offline_extra_hours())
	var last := float(_profile["timestamps"].get("offline_farm", 0))
	var minutes := int(minf((_now() - last) / 60.0, cap * 60.0))
	box.add_child(UI.label(Game.t("offline.title"), 28, UI.INK, HORIZONTAL_ALIGNMENT_CENTER))
	box.add_child(UI.label(Game.t("offline.body"), 18, UI.INK, HORIZONTAL_ALIGNMENT_CENTER))
	var away := UI.label(Game.t("ui.hours_minutes", [minutes / 60, minutes % 60]), 34, UI.TEAL, HORIZONTAL_ALIGNMENT_CENTER)
	away.name = "offline_away"
	box.add_child(away)
	var coin_art := SpriteFactory.icon("icon_coin", 44.0)
	var coins := UI.label(("%d" if coin_art != null else "● %d") % _offline_pending, 40, UI.INK, HORIZONTAL_ALIGNMENT_CENTER)
	coins.name = "offline_coins"
	if coin_art != null:
		var crow := HBoxContainer.new()
		crow.alignment = BoxContainer.ALIGNMENT_CENTER
		crow.add_child(coin_art)
		crow.add_child(coins)
		box.add_child(crow)
	else:
		box.add_child(coins)
	var capl := UI.label(Game.t("offline.cap", [int(round(cap))]), 14, UI.LOCKED_INK, HORIZONTAL_ALIGNMENT_CENTER)
	capl.name = "offline_cap"
	box.add_child(capl)
	offline_claim_button = UI.button(Game.t("offline.claim", [_offline_pending]), "primary", Vector2(0, 64), 24)
	offline_claim_button.name = "offline_claim"
	offline_claim_button.pressed.connect(_on_offline_claim)
	box.add_child(offline_claim_button)
	offline_double_button = UI.button("", "teal", Vector2(0, 60), 18)
	offline_double_button.name = "offline_double"
	offline_double_button.pressed.connect(_on_offline_double)
	box.add_child(offline_double_button)
	_refresh_double_farm()


func _double_mult() -> int:
	return maxi(DataDB.bal_i("ads.double_farm_mult", 2), 1)


func _refresh_double_farm() -> void:
	MetaUI.refresh_ad_button(offline_double_button, "double_farm", Game.t("offline.double", [_offline_pending * _double_mult()]))


func _on_offline_claim() -> void:
	offline_claim_button.disabled = true   # one tap, one payment
	Game.economy.claim_offline(_now(), Game.shop.offline_extra_hours())


## The reward is granted ONLY from Game.ads.reward_granted (applied by the global listener).
func _on_offline_double() -> void:
	Game.claim_bonus("double_farm", {"coins": _offline_pending, "multiplier": _double_mult(), "extra_hours": Game.shop.offline_extra_hours()})


func _on_offline_claimed(_coins: int) -> void:
	if offline_popup != null and is_instance_valid(offline_popup):
		offline_popup.queue_free()
		offline_popup = null
		offline_claim_button = null
		offline_double_button = null
		_toast(Game.t("meta.reward_received"))
	_refresh_bar()


# ------------------------------------------------------------------ Daily overlay

func open_daily() -> void:
	if daily_overlay != null and is_instance_valid(daily_overlay):
		return
	var shell := _popup_shell("daily_overlay")
	daily_overlay = shell[0]
	var box: VBoxContainer = shell[1]
	box.add_child(UI.label(Game.t("daily.title"), 28, UI.INK, HORIZONTAL_ALIGNMENT_CENTER))
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(0, 520)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	box.add_child(scroll)
	_daily_body = VBoxContainer.new()
	_daily_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_daily_body.add_theme_constant_override("separation", 10)
	scroll.add_child(_daily_body)
	var close := UI.button(Game.t("ui.close"), "ghost", Vector2(0, 56), 20)
	close.name = "daily_close"
	close.pressed.connect(close_daily)
	box.add_child(close)
	_rebuild_daily()


func close_daily() -> void:
	if daily_overlay != null and is_instance_valid(daily_overlay):
		daily_overlay.queue_free()
	daily_overlay = null
	_daily_body = null
	login_claim_button = null
	bonus_button = null
	quest_claim_buttons.clear()
	_refresh_alerts()


func _rebuild_daily() -> void:
	if _daily_body == null or not is_instance_valid(_daily_body):
		return
	for c in _daily_body.get_children():
		_daily_body.remove_child(c)
		c.queue_free()
	quest_claim_buttons.clear()
	login_claim_button = null
	bonus_button = null
	var now := _now()
	var e: Economy = Game.economy
	# (a) daily login
	var lp := UI.panel()
	lp.name = "login_panel"
	var lb := VBoxContainer.new()
	lb.add_theme_constant_override("separation", 6)
	lp.add_child(lb)
	lb.add_child(UI.label(Game.t("daily.login_title"), 20, UI.TEAL))
	lb.add_child(UI.label(Game.t("home.daily_login", [DataDB.bal_i("daily.login_gems", 10), DataDB.bal_i("daily.login_capsules", 1)]), 16))
	var streak := int(_profile["timestamps"].get("daily_streak", 0))
	if streak > 0:
		var sl := UI.label(Game.t("home.streak", [streak]), 16, UI.ORANGE)
		sl.name = "streak_label"
		lb.add_child(sl)
	lb.add_child(UI.label(Game.t("daily.streak_next", [DataDB.bal_i("daily.streak_day", 7)]), 14, UI.LOCKED_INK))
	if e.can_claim_daily(now):
		login_claim_button = UI.button(Game.t("ui.claim"), "primary", Vector2(0, 56), 22)
		login_claim_button.name = "login_claim"
		login_claim_button.pressed.connect(_on_login_claim)
		lb.add_child(login_claim_button)
	else:
		var done := UI.label(Game.t("daily.login_claimed"), 16, UI.LOCKED_INK)
		done.name = "login_claimed_note"
		lb.add_child(done)
	_daily_body.add_child(lp)
	# (b) quests
	_daily_body.add_child(UI.label(Game.t("home.daily_quests"), 20, UI.TEAL))
	for it in Game.quests.items(now):
		_daily_body.add_child(_quest_row(it))
	# (c) Bonus Capsule ad (max 1 per day)
	bonus_button = UI.button("", "teal", Vector2(0, 60), 18)
	bonus_button.name = "bonus_capsule"
	bonus_button.pressed.connect(_on_bonus_pressed)
	var text := Game.t("ads.bonus_capsule.desc", [DataDB.bal_i("ads.bonus_capsule_count", 1)])
	if Game.quests.bonus_capsule_available(now):
		MetaUI.refresh_ad_button(bonus_button, "bonus_capsule", text)
	else:
		MetaUI.refresh_ad_button(bonus_button, "bonus_capsule", text, Game.t("daily.bonus_used"))
	_daily_body.add_child(bonus_button)


func _quest_row(it: Dictionary) -> Control:
	var id := str(it["id"])
	var def := Quests.quest_def(id)
	var target := Game.quests.target_of(id)
	var prog := mini(int(it["progress"]), target)
	var p := UI.panel()
	p.name = "quest_" + id
	var b := VBoxContainer.new()
	b.add_theme_constant_override("separation", 4)
	p.add_child(b)
	b.add_child(UI.label(Game.t(str(def.get("name_key", "")), [target]), 18))
	var bar := ProgressBar.new()
	bar.name = "bar_" + id
	bar.min_value = 0
	bar.max_value = target
	bar.value = prog
	bar.show_percentage = false
	bar.custom_minimum_size = Vector2(0, 16)
	b.add_child(bar)
	var rw: Dictionary = def.get("reward", {})
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	var info := UI.label("%s\n%s" % [Game.t("quest.progress", [prog, target]),
			Game.t("quest.reward", [int(rw.get("coins", 0)), int(rw.get("gems", 0))])], 14, UI.LOCKED_INK)
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(info)
	var btn := UI.button(Game.t("quest.claimed") if bool(it["claimed"]) else Game.t("ui.claim"), "primary", Vector2(120, 52), 18)
	btn.name = "claim_" + id
	btn.disabled = bool(it["claimed"]) or prog < target
	btn.pressed.connect(_on_quest_claim.bind(id))
	row.add_child(btn)
	quest_claim_buttons[id] = btn
	b.add_child(row)
	return p


func _on_login_claim() -> void:
	login_claim_button.disabled = true
	var r := Game.economy.claim_daily(_now())
	if bool(r.get("claimed", false)):
		_toast(Game.t("home.streak_bonus", [int(r["streak"])]) if bool(r.get("streak_bonus", false)) else Game.t("meta.reward_received"))


func _on_daily_claimed(_r: Dictionary) -> void:
	_refresh_alerts()
	_rebuild_daily.call_deferred()


func _on_quest_claim(id: String) -> void:
	if Game.quests.claim(id, _now()):
		_toast(Game.t("meta.reward_received"))


func _on_bonus_pressed() -> void:
	if Game.quests.bonus_capsule_available(_now()):
		Game.claim_bonus("bonus_capsule", {"capsules": DataDB.bal_i("ads.bonus_capsule_count", 1)})
