class_name HouseScreen
extends Screen
## "Mi casita": the cosy cutaway interior of Squirmy's burrow. A fixed picture with the furniture placed on it:
## the shelf shows the Chrono Core shards earned (one niche per era boss), the framed photos open large with a
## caption when tapped. Reached by tapping the house on Home; Back returns to Home.

const SCREEN := Vector2(540, 960)
const BG := "bg_house"
# Layout in screen pixels (540 x 960), measured on the artist's mock.
const LAMP_W := 144.0
const LAMP_CX := 270.0
const SHELF_CX := 270.0
const SHELF_TOP := 500.0
const SHELF_W := 333.0
const BED_X := 4.0
const BED_BOTTOM := 770.0
const BED_W := 250.0
const RUG_CX := 423.0
const RUG_BOTTOM := 920.0
const RUG_W := 360.0
const TABLE_CX := 423.0       # centred on the rug
const TABLE_BOTTOM := 832.0
const TABLE_W := 120.0
# Photos hang in the empty frame art: id, centre, frame width, tilt in degrees
const PHOTOS := [
	{"id": "photo3", "cx": 121.0, "cy": 436.0, "w": 92.0, "rot": -3.0, "caption": "house.photo3"},
	{"id": "photo4", "cx": 401.0, "cy": 372.0, "w": 92.0, "rot": 4.0, "caption": "house.photo4"},
]
const FRAME_INNER := Rect2(0.075, 0.075, 0.85, 0.85)   # where the picture sits inside house_frame (fractions)
const NICHE_X0 := 0.115      # first niche centre / shelf width
const NICHE_DX := 0.1925     # distance between niches / shelf width

var back_button: Button
var photo_nodes := {}        # photo id -> Control
var shard_icons: Array = []  # lit shards on the shelf, in niche order
var overlay: Control = null
var stage: Control          # the 540 x 960 design area, scaled to cover the real screen
var _glow: TextureRect
var _built := false


func _ready() -> void:
	ensure_built()


func ensure_built() -> void:
	if _built:
		return
	_built = true
	stage = Control.new()
	stage.name = "stage"
	stage.size = SCREEN
	stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(stage)
	resized.connect(_fit_stage)
	var t := SpriteFactory.texture_of(BG)
	if t != null:
		var sc := maxf(SCREEN.x / float(t.get_width()), SCREEN.y / float(t.get_height()))
		var size := Vector2(t.get_width(), t.get_height()) * sc
		var bg := TextureRect.new()
		bg.name = "bg_house"
		bg.texture = t
		bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		bg.stretch_mode = TextureRect.STRETCH_SCALE
		bg.size = size
		bg.position = (SCREEN - size) * 0.5
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		stage.add_child(bg)
	else:
		var flat := UI.background(Color("8B5E3C"))
		flat.size = SCREEN
		stage.add_child(flat)
	_place("house_rug", Vector2(RUG_CX, RUG_BOTTOM), RUG_W, true)
	_place("house_bed", Vector2(BED_X + BED_W * 0.5, BED_BOTTOM), BED_W, true)
	_place("house_table", Vector2(TABLE_CX, TABLE_BOTTOM), TABLE_W, true)
	_build_shelf()
	for p in PHOTOS:
		_build_photo(p)
	_build_lamp()
	_build_top()
	_fit_stage()


## The design area covers the whole screen (tall phones show more height, nothing is left grey).
func _fit_stage() -> void:
	if stage == null:
		return
	var k := UI.cover_scale(size, SCREEN)
	stage.scale = Vector2(k, k)
	stage.position = (size - SCREEN * k) * 0.5 if size.x > 0.0 and size.y > 0.0 else Vector2.ZERO


## Adds the art `id` at `anchor` (bottom-centre when `bottom`, top-centre otherwise), `w` px wide. Null when missing.
func _place(id: String, anchor: Vector2, w: float, bottom: bool) -> TextureRect:
	var tex := SpriteFactory.texture_of(id)
	if tex == null:
		return null
	var h := w * float(tex.get_height()) / float(tex.get_width())
	var r := SpriteFactory.rect_of(tex, Vector2(w, h))
	r.name = id
	r.position = Vector2(anchor.x - w * 0.5, anchor.y - (h if bottom else 0.0))
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(r)
	return r


func shards_earned() -> int:
	var n := 0
	var profile: Dictionary = Game.save.profile
	for era in range(1, DataDB.bal_i("campaign.eras", 5) + 1):
		if Progress.highest_in_era(profile, era) >= DataDB.bal_i("campaign.boss_stage", 10):
			n += 1
	return n


func _build_shelf() -> void:
	var shelf := _place("house_shelf", Vector2(SHELF_CX, SHELF_TOP), SHELF_W, false)
	if shelf == null:
		return
	shelf.name = "shelf"
	var earned := shards_earned()
	var tex := SpriteFactory.texture_of("icon_shard")
	if tex == null:
		return
	for i in DataDB.bal_i("campaign.eras", 5):
		var s := SpriteFactory.rect_of(tex, 38.0)
		s.name = "shard_%d" % (i + 1)
		var cx := shelf.position.x + shelf.size.x * (NICHE_X0 + NICHE_DX * i)
		var cy := shelf.position.y + shelf.size.y * 0.5
		s.position = Vector2(cx - 19.0, cy - 19.0)
		s.modulate = Color.WHITE if i < earned else Color(1, 1, 1, 0.16)
		stage.add_child(s)
		if i < earned:
			shard_icons.append(s)


func _build_photo(p: Dictionary) -> void:
	var tex := SpriteFactory.texture_of(str(p["id"]))
	if tex == null:
		return
	var ftex := SpriteFactory.texture_of("house_frame")
	var w := float(p["w"])
	var h := w * (float(ftex.get_height()) / float(ftex.get_width()) if ftex != null else 1.3)
	var holder := Control.new()
	holder.name = str(p["id"])
	holder.size = Vector2(w, h)
	holder.position = Vector2(float(p["cx"]) - w * 0.5, float(p["cy"]) - h * 0.5)
	holder.pivot_offset = holder.size * 0.5
	holder.rotation_degrees = float(p.get("rot", 0.0))
	holder.mouse_filter = Control.MOUSE_FILTER_STOP
	holder.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	var pic := TextureRect.new()   # the picture, cropped to fill the inside of the frame
	pic.texture = tex
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	pic.position = Vector2(FRAME_INNER.position.x * w, FRAME_INNER.position.y * h)
	pic.size = Vector2(FRAME_INNER.size.x * w, FRAME_INNER.size.y * h)
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if ftex != null:   # the frame art has a solid cream inside, so it goes first and the picture over it
		var fr := SpriteFactory.rect_of(ftex, Vector2(w, h))
		fr.stretch_mode = TextureRect.STRETCH_SCALE
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		holder.add_child(fr)
	holder.add_child(pic)
	var key: String = str(p["caption"])
	var id: String = str(p["id"])
	holder.gui_input.connect(func(e: InputEvent):
		if (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT) \
				or (e is InputEventScreenTouch and e.pressed):
			show_photo(id, key))
	stage.add_child(holder)
	photo_nodes[id] = holder


## Big view of a photo with its caption; any tap closes it.
func show_photo(id: String, caption_key: String) -> void:
	if overlay != null and is_instance_valid(overlay):
		return
	var tex := SpriteFactory.texture_of(id)
	if tex == null:
		return
	overlay = Control.new()
	overlay.name = "photo_overlay"
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	var dim := ColorRect.new()
	dim.color = Color(0.08, 0.05, 0.03, 0.78)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(dim)
	var area := size if size.x > 0.0 and size.y > 0.0 else SCREEN
	var w := minf(400.0, area.x - 40.0)
	var h := w * float(tex.get_height()) / float(tex.get_width())
	var top := maxf(60.0, (area.y - h - 140.0) * 0.4)
	var big := SpriteFactory.rect_of(tex, Vector2(w, h))
	big.name = "photo_big"
	big.position = Vector2((area.x - w) * 0.5, top)
	overlay.add_child(big)
	var cap := UI.label(Game.t(caption_key), 24, Color("FFF7E6"), HORIZONTAL_ALIGNMENT_CENTER)
	cap.name = "photo_caption"
	cap.position = Vector2(40.0, top + h + 18.0)
	cap.size = Vector2(area.x - 80.0, 80.0)
	overlay.add_child(cap)
	var hint := UI.label(Game.t("house.tap_close"), 16, Color("D9CDB4"), HORIZONTAL_ALIGNMENT_CENTER)
	hint.position = Vector2(40.0, area.y - 90.0)
	hint.size = Vector2(area.x - 80.0, 30.0)
	overlay.add_child(hint)
	overlay.gui_input.connect(func(e: InputEvent):
		if (e is InputEventMouseButton and e.pressed) or (e is InputEventScreenTouch and e.pressed):
			close_photo())
	add_child(overlay)


func close_photo() -> void:
	if overlay != null and is_instance_valid(overlay):
		remove_child(overlay)
		overlay.queue_free()
	overlay = null


func _build_lamp() -> void:
	var lamp := _place("house_lamp", Vector2(LAMP_CX, -8.0), LAMP_W, false)
	if lamp == null:
		return
	lamp.name = "lamp"
	# warm glow around the lantern body (additive radial gradient), softly flickering
	var g := Gradient.new()
	g.colors = PackedColorArray([Color(1.0, 0.82, 0.45, 0.5), Color(1.0, 0.7, 0.3, 0.0)])
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.fill = GradientTexture2D.FILL_RADIAL
	gt.fill_from = Vector2(0.5, 0.5)
	gt.fill_to = Vector2(1.0, 0.5)
	gt.width = 256
	gt.height = 256
	_glow = TextureRect.new()
	_glow.name = "lamp_glow"
	_glow.texture = gt
	_glow.size = Vector2(420, 420)
	_glow.position = Vector2(LAMP_CX - 210.0, lamp.position.y + lamp.size.y * 0.62 - 210.0)
	_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_glow.pivot_offset = _glow.size * 0.5
	var mat := CanvasItemMaterial.new()
	mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	_glow.material = mat
	stage.add_child(_glow)
	stage.move_child(_glow, lamp.get_index())
	if DisplayServer.get_name() != "headless":
		var tw := _glow.create_tween().bind_node(_glow).set_loops()
		tw.tween_property(_glow, "modulate:a", 0.75, 1.3).set_trans(Tween.TRANS_SINE)
		tw.tween_property(_glow, "modulate:a", 1.0, 1.1).set_trans(Tween.TRANS_SINE)


func _build_top() -> void:
	back_button = UI.button("‹", "ghost", Vector2(46, 46), 34)
	back_button.name = "back_button"
	UI.skin_button(back_button, "ui_btn_square", 14.0, Vector2(0, 0))
	back_button.tooltip_text = Game.t("ui.back")
	back_button.position = Vector2(12, 12)
	back_button.size = Vector2(46, 46)
	back_button.add_theme_color_override("font_color", UI.INK)
	back_button.pressed.connect(back)
	add_child(back_button)
	var bar := MetaUI.currency_bar()
	bar.name = "currency_bar"
	bar.position = Vector2(68, 14)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bar)


func back() -> void:
	if overlay != null and is_instance_valid(overlay):
		close_photo()
		return
	Game.nav.go("home")
