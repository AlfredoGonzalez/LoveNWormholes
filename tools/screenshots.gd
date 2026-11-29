extends SceneTree
## Renders the main screens to build/shots/*.png (needs a display: xvfb-run, see docs/DEV.md).
## xvfb-run -a godot --path . --rendering-method gl_compatibility --rendering-driver opengl3 --script res://tools/screenshots.gd

func _initialize() -> void:
	await process_frame
	var Game = root.get_node("Game")
	DirAccess.make_dir_recursive_absolute("res://build/shots")
	root.size = Vector2i(540, int(OS.get_environment("LNW_SHOT_H")) if OS.get_environment("LNW_SHOT_H") != "" else 960)   # LNW_SHOT_H=1170 tests a tall phone
	Game.boot("user://shots_save.json")
	Game.save.delete_all()
	Game.boot("user://shots_save.json")
	var host := Control.new()
	host.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(host)
	Game.nav.host = host
	Game.start_services()
	var shots := [
		["title", {}, 3],
		["home", {}, 60],
		["house", {}, 10],
		["home", {}, 3, "cam_mid"],
		["home", {}, 3, "cam_right"],
		["levels", {}, 3],
		["squad", {}, 3],
		["prebattle", {"era": 1, "stage": 1}, 3],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "fight"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "projectile"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "impact"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "bcam_base"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "bcam_fight"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm", "p1_dino_rider_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "bcam_enemy"],
		["upgrades", {}, 3],
		["settings", {"from": "levels"}, 3],
		["result", {"result": "win", "era": 1, "stage": 1, "time": 95.0, "base_hp_fraction": 0.7, "squad": ["p1_club_worm"], "powers": []}, 3],
		["result", {"result": "lose", "era": 1, "stage": 2, "time": 60.0, "base_hp_fraction": 0.0, "squad": ["p1_club_worm"], "powers": []}, 3],
		["shop", {"from": "home"}, 4, "progress"],
		["capsules", {"from": "home"}, 4],
		["relics", {}, 4, "relics"],
		["consent", {}, 3],
		["story", {"seq": "intro", "next": "home"}, 3],
		["story", {"seq": "era_5_open", "next": "home"}, 3],
		["credits", {"from": "home"}, 3],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "tutorial_food"],
		["battle", {"era": 1, "stage": 1, "squad": ["p1_club_worm", "p1_slinger_worm"], "powers": ["squirm_slam", "apple_rain"]}, 3, "tutorial_spawn"],
	]
	var n := 0
	for sh in shots:
		if sh.size() > 3:
			if sh[3] == "progress":   # shop / capsules need unlocked features and some currency
				for st in range(1, 11):
					Game.economy.settle_battle(1, st, true, 2, 1)
				Game.economy.add("gems", 300)
				Game.economy.add("capsules", 12)
			elif str(sh[3]).begins_with("tutorial"):   # arm the first-battle tutorial (the intro does it in the game)
				Game.save.profile["progress"]["highest_stage_cleared"] = {}   # earlier shots cleared the campaign
				Story.mark_seen(Game.save.profile, "intro")
			elif sh[3] in ["fight", "projectile", "impact"] or str(sh[3]).begins_with("cam_") or str(sh[3]).begins_with("bcam_"):
				pass
			elif sh[3] == "relics":
				Capsules.new(Game.economy).open_many(12)
				Game.economy.add("chrono_dust", 80)
		Game.nav.go(sh[0], sh[1])
		if sh.size() > 3 and str(sh[3]).begins_with("cam_"):   # sliding Home at a camera position
			var hs = Game.nav.current
			if hs.cam != null:
				hs._hint_done = true
				hs._hint_done_by_user = true
				hs.cam.x = {"cam_left": 0.0, "cam_mid": hs.cam.max_x * 0.5, "cam_right": hs.cam.max_x}[sh[3]]
		if sh[0] == "battle" and sh.size() > 3 and str(sh[3]).begins_with("tutorial"):
			var tb = Game.nav.current
			tb.step(0.0)
			tb.tutorial.overlay.advance.emit()   # welcome -> food
			tb.step(0.0)
			if sh[3] == "tutorial_spawn":
				tb.tutorial.overlay.advance.emit()
				tb.step(0.0)
		elif sh[0] == "battle" and sh.size() > 3 and str(sh[3]).begins_with("bcam_"):
			# 3-screen battlefield: camera on the own base / mid-lane fighting / at the enemy base (the follow camera drives it)
			var bb = Game.nav.current
			var want_x := {"bcam_base": 0.0, "bcam_fight": 0.45, "bcam_enemy": 0.9}[sh[3]] as float
			for k in 4000:
				if k % 40 == 0:
					bb.press_card((k / 40) % 3)
				bb.step(1.0 / 30.0)
				var lead := 0.0
				for u in bb.sim.units:
					if u.side == BattleSim.PLAYER and u.alive():
						lead = maxf(lead, u.x / bb.sim.lane)
				if sh[3] == "bcam_base" and k >= 60:
					break
				if sh[3] != "bcam_base" and lead >= want_x and (sh[3] == "bcam_enemy" or not bb.sim.alive_units(BattleSim.ENEMY).is_empty()) and k > 200:
					for j in 45:
						bb.step(1.0 / 30.0)   # let the camera settle
					break
				if bb.sim.result != "":
					break
			bb.process_mode = Node.PROCESS_MODE_DISABLED
		elif sh[0] == "battle":
			var b = Game.nav.current
			for i in 3:
				b.press_card(i)
				for k in 40:
					b.step(1.0 / 30.0)
			if sh.size() > 3 and (sh[3] == "projectile" or sh[3] == "impact"):   # run until a shot is in the air / an impact shows
				for k in 1800:
					b.step(1.0 / 30.0)
					if k % 45 == 5:
						b.press_card(k / 45 % 2 + 1)   # slinger (shooter) and the Era 1 thrower
					if sh[3] == "projectile" and not b.sim.projectiles.is_empty() and k > 200:
						break
					if sh[3] == "impact" and b.effects.count_kind("impact") > 0 and k > 200:
						break
				b.process_mode = Node.PROCESS_MODE_DISABLED   # freeze the moment (software rendering is slower than the fx)
			elif sh.size() > 3 and sh[3] == "fight":   # let the lines meet: projectiles, impacts, both bases
				for k in 330:
					b.step(1.0 / 30.0)
					if k % 60 == 20:
						b.press_card(k / 60 % 3)
		for _i in int(sh[2]):
			await process_frame
		var img := root.get_texture().get_image()
		var path := "res://build/shots/%02d_%s.png" % [n, sh[0]]
		img.save_png(path)
		print("saved ", path, " ", img.get_size())
		n += 1
	quit(0)
