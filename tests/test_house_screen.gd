extends TestCase
## "Mi casita": builds from the art, photos open/close, shards on the shelf follow the cleared eras, Back goes Home.

const SAVE := "user://test_house_save.json"


class RecNav extends Navigator:
	var calls: Array = []
	func can_go(_n: String) -> bool:
		return true
	func go(screen_name: String, p: Dictionary = {}) -> bool:
		calls.append([screen_name, p])
		return true


func _g():
	var ml := Engine.get_main_loop()
	if ml == null or not (ml is SceneTree) or (ml as SceneTree).root == null:
		return null
	return (ml as SceneTree).root.get_node_or_null("Game")


func _house():
	for f in [SAVE, SAVE.get_basename() + ".bak.json", SAVE + ".tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(f))
	_g().boot(SAVE)
	Localization.set_language("en")
	var nav = RecNav.new()
	_g().nav = nav
	var s = HouseScreen.new()
	s.setup({})
	Engine.get_main_loop().root.add_child(s)
	return [s, nav]


func _drop(s) -> void:
	Engine.get_main_loop().root.remove_child(s)
	s.free()


func test_builds_and_back_goes_home() -> void:
	if _g() == null:
		return
	var r = _house()
	var s: HouseScreen = r[0]
	assert_true(s.back_button != null)
	s.back_button.pressed.emit()
	assert_eq(r[1].calls[-1][0], "home")
	_drop(s)


func test_photo_overlay_opens_and_closes() -> void:
	if _g() == null:
		return
	var r = _house()
	var s: HouseScreen = r[0]
	if s.photo_nodes.is_empty():
		_drop(s)
		return   # art not imported in this environment
	s.show_photo("photo3", "house.photo3")
	assert_true(s.overlay != null and is_instance_valid(s.overlay))
	assert_eq((s.overlay.find_child("photo_caption", true, false) as Label).text, "A stroll with the castle in the background.")
	s.back()   # Back closes the photo first
	assert_true(s.overlay == null)
	assert_eq(r[1].calls.size(), 0)
	_drop(s)


func test_shards_follow_cleared_eras() -> void:
	if _g() == null:
		return
	var r = _house()
	var s: HouseScreen = r[0]
	assert_eq(s.shards_earned(), 0)
	_drop(s)
	_g().save.profile["progress"]["highest_stage_cleared"]["1"] = 10
	var s2 = HouseScreen.new()
	s2.setup({})
	Engine.get_main_loop().root.add_child(s2)
	assert_eq(s2.shards_earned(), 1)
	_drop(s2)
