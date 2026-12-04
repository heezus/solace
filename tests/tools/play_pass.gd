extends SceneTree
## Plays the real main scene like a person, with the UI live, so runtime errors show up in the log:
## mouse moves and clicks over the map, the build bar tabs and buttons, the building panel, the top bar
## and the research board; keys T, Space, 1, 2, 3, X and Esc; placing, clicking and demolishing
## buildings; then the pacing bot (tests/autoplay_bronze.gd) plays on to Bronze Dawn while the UI draws, and on into the
## era it opens: the land grows east, the research board gets its second tab, and the bot makes its first Bronze.
## Run: godot --headless --fixed-fps 60 --path . -s tests/tools/play_pass.gd   (no window opens; with a display it also works)
## CI fails the step if the output has any ERROR, SCRIPT ERROR, WARNING or Parse Error line.

const Data = preload("res://scripts/data.gd")
const Autoplay = preload("res://tests/autoplay.gd")
const AutoplayBronze = preload("res://tests/autoplay_bronze.gd")
const Ranks = preload("res://scripts/ranks.gd")
const Hands = preload("res://scripts/hands.gd")
const Rules = preload("res://scripts/rules.gd")
const Scouting = preload("res://scripts/scouting.gd")
const CutscenePlayer = preload("res://scripts/cutscene_player.gd")

const BOT_STEPS_PER_FRAME := 40
const MAX_FRAMES := 6000
const ERA_FRAMES := 500  # frames the era-2 bot plays after Bronze Dawn, to its first Bronze
const SETTLE_SECONDS := 60.0  # game time the town runs on its own before the bot takes over

var main: Node
var frame := 0
var game_time := 0.0  # seconds the game has been given: the sum of the frames' deltas (see _wait_for)
var steps: Array = []  # Callables, one run per frame after the scene is up
var bot: AutoplayBronze
var problems: Array = []
var probe := {}  # what the input checks measured, between their steps
var won_at := -1  # the frame Bronze Dawn was researched


func _init() -> void:
	Engine.max_fps = 60  # a headless run has no vsync (CI passes --fixed-fps 60, which fixes each frame at 1/60 s however fast they run)
	seed(7)  # the same map every run
	CutscenePlayer.suppress = true  # the game scene plays none of its own: _cutscene_checks drives one by hand
	var scene: PackedScene = load("res://scenes/main.tscn")
	main = scene.instantiate()
	root.add_child(main)


func _process(delta: float) -> bool:
	if DisplayServer.get_name() == "headless":
		root.size = Vector2i(1280, 800)  # a headless window falls back to 64 px each frame: hold the design size
	frame += 1
	game_time += delta
	if frame == 3:
		_script()
	if frame > 3 and not steps.is_empty():
		var next: Callable = steps.pop_front()
		next.call()
	elif frame > 3 and bot != null:
		for i in BOT_STEPS_PER_FRAME:
			if main.state.won and won_at < 0:
				won_at = frame
				bot.begin_era_two()
				_era_two_script()
				break
			if won_at > 0 and (bot.made_bronze() or frame > won_at + ERA_FRAMES):
				break
			main.state.tick(Autoplay.DT)
			bot.step(false)
		if won_at > 0 and steps.is_empty() and (bot.made_bronze() or frame > won_at + ERA_FRAMES):
			_finish()
	if frame > MAX_FRAMES:
		problems.append("the bot didn't reach Bronze Dawn in %d frames" % MAX_FRAMES)
		_finish()
	return false


func _finish() -> void:
	if not main.banner_shown:
		problems.append("Bronze Dawn showed no banner")
	if bot != null and not bot.made_bronze():
		problems.append("the era-2 bot made no Bronze in %d frames" % ERA_FRAMES)
	if not main.state.world.is_grown():
		problems.append("the land didn't grow east after Bronze Dawn")
	for p in problems:
		printerr("PLAY PASS PROBLEM: " + p)
	if bot:
		for line in bot.lines:
			print("  ", line)
	print("Play pass done at frame %d, %.1f simulated minutes" % [frame, bot.clock / 60.0 if bot else 0.0])
	quit(1 if not problems.is_empty() else 0)


# --- Input helpers -------------------------------------------------------------


## Where tile p is on screen, after scrolling the map view to it if it is out of sight.
func _screen_of(p: Vector2i) -> Vector2:
	if not main.view.grow(-main.TILE).has_point(main.screen_of(p)):
		main.center_on(p)
	return main.screen_of(p)


## Canvas coordinates (what Controls and the map use) to window coordinates (what input events carry).
func _win(at: Vector2) -> Vector2:
	return root.get_final_transform() * at


func _move(canvas_at: Vector2) -> void:
	var at := _win(canvas_at)
	Input.warp_mouse(at)  # the map reads the pointer itself, not only the events
	var e := InputEventMouseMotion.new()
	e.position = at
	e.global_position = at
	Input.parse_input_event(e)
	Input.flush_buffered_events()


func _button(canvas_at: Vector2, index: MouseButton, pressed: bool) -> void:
	var at := _win(canvas_at)
	var e := InputEventMouseButton.new()
	e.position = at
	e.global_position = at
	e.button_index = index
	e.pressed = pressed
	if pressed and index == MOUSE_BUTTON_LEFT:
		e.button_mask = MOUSE_BUTTON_MASK_LEFT
	Input.parse_input_event(e)
	Input.flush_buffered_events()


func _click(at: Vector2, index := MOUSE_BUTTON_LEFT) -> void:
	_move(at)
	_button(at, index, true)
	_button(at, index, false)


func _click_control(c: Control) -> void:
	if c == null or not c.is_visible_in_tree():
		problems.append("can't click a hidden control: %s %s, frame %d" % [c, c.text if c is Button else "", frame])
		return
	_click(c.get_global_rect().get_center())


## Click a control that may be hidden for now (a tab whose buildings are all still to be discovered).
func _click_visible(c: Control) -> void:
	if c.is_visible_in_tree():
		_click_control(c)


## Press the left button at `at` and keep it down.
func _hold_on(at: Vector2) -> void:
	_move(at)
	_button(at, MOUSE_BUTTON_LEFT, true)


func _expect(ok: bool, problem: String) -> void:
	if not ok:
		problems.append(problem)


## Hold the script until `cond` is true, for up to `ms` milliseconds of game time. Holds, cooldowns and
## the rest of the game run on frame deltas, and on a slow or busy machine Godot smooths and caps
## those, so the game runs slower than the wall clock: wall-clock limits here made CI flaky.
func _wait_for(cond: Callable, problem: String, ms: int) -> void:
	var until := [-1.0]
	var poll := func(self_ref: Callable) -> void:
		if until[0] < 0.0:
			until[0] = game_time + ms / 1000.0
		if cond.call():
			return
		if game_time > until[0]:
			problems.append(problem + " (" + _pointer_state() + ")")
			return
		steps.push_front(func(): self_ref.call(self_ref))
	steps.append(func(): poll.call(poll))


## What the pointer and the hold looked like when a wait ran out, for a log read without the machine.
func _pointer_state() -> String:
	var vp := main.get_viewport()
	return (
		"window %s, canvas xform %s, pointer %s, mouse %s, hover %s, holding %s, over control %s, hands %s, frame %d"
		% [
			root.get_window().size,
			root.get_final_transform(),
			vp.get_mouse_position(),
			Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT),
			main.hover,
			main.holding,
			vp.gui_get_hovered_control(),
			main.state.hand_counts,
			frame,
		]
	)


## Click every build tab three times over in one frame, with the button already down on the map:
## each click must switch the tab at once, and none may reach the map.
func _rapid_tabs() -> void:
	var s = main.state
	var names: Array = main.bottom_bar.tab_buttons.keys().filter(func(t): return main.bottom_bar.tab_buttons[t].visible)
	var stone: int = s.hand_counts.get("stone", 0)
	for i in 3:
		for tab_name in names:
			_click_control(main.bottom_bar.tab_buttons[tab_name])
			_expect(main.bottom_bar.tab == tab_name, "the %s tab didn't switch at once" % tab_name)
	_expect(s.hand_counts.get("stone", 0) == stone, "a tab click harvested Stone")
	_expect(main.placing == "", "a tab click started placing something")


func _key(code: Key) -> void:
	for pressed in [true, false]:
		var e := InputEventKey.new()
		e.keycode = code
		e.physical_keycode = code
		e.pressed = pressed
		Input.parse_input_event(e)
		Input.flush_buffered_events()


## Queue `f` to run on a frame of its own, `wait` frames later.
func _then(f: Callable, wait := 1) -> void:
	for i in wait - 1:
		steps.append(func(): pass)
	steps.append(f)


func _nearest(tile: String) -> Vector2i:
	var s = main.state
	var best := Vector2i(-1, -1)
	for y in s.world.height:
		for x in s.world.width:
			var p := Vector2i(x, y)
			if s.world.tile_at(p) == tile and s.fog.is_revealed(p) and not s.town.building_at.has(p):
				if (
					best.x < 0
					or (
						Vector2(p).distance_to(Vector2(s.world.camp_pos))
						< Vector2(best).distance_to(Vector2(s.world.camp_pos))
					)
				):
					best = p
	return best


## A free grass tile next to `near`, or (-1, -1).
func _grass_by(near: Vector2i) -> Vector2i:
	var s = main.state
	for r in range(1, 4):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var p: Vector2i = near + Vector2i(dx, dy)
				if s.town.placement_error("gatherers_hut", p) == "":
					return p
	return Vector2i(-1, -1)


# --- The script --------------------------------------------------------------


## The flow view (Step 9C-1): F opens it with a row for the goal's goods and the stock, the Flow button shuts it, and it holds no light
## on the map once it is shut.
func _flow_checks() -> void:
	var layer: Node = null
	for n in main.get_children():
		if n.get_script() != null and String(n.get_script().resource_path).ends_with("flow_layer.gd"):
			layer = n
	_expect(layer != null, "the flow view's layer is not on the map")
	if layer == null:
		return
	_then(func(): _key(KEY_F))
	_wait_for(
		func(): return layer.panel.visible and layer.box.get_child_count() > 1, "F did not open the flow view", 4000
	)
	_then(func(): _expect(not layer.panel.get_global_rect().is_equal_approx(Rect2()), "the flow view has no size"))
	_then(func(): _key(KEY_F))
	_then(func(): _expect(not layer.panel.visible, "F did not shut the flow view"), 3)


func _script() -> void:
	var s = main.state
	_cutscene_checks()
	# Look around: hover the Hearth, the fog, the river, every resource.
	_then(func(): _move(_screen_of(s.world.camp_pos)))
	_then(func(): _move(_screen_of(Vector2i(0, 0))))
	for tile in ["tree", "rock", "gravel", "berry", "grain", "river", "grass"]:
		var p := _nearest(tile)
		if p.x >= 0:
			_then(func(): _move(_screen_of(p)))
	# Hold on trees until a Kith learns Wood; a quick click harvests nothing.
	_then(func(): _click(_screen_of(_nearest("tree"))))
	_then(func(): _expect(s.hand_counts.is_empty(), "a quick click harvested something"), 30)
	_then(func(): _hold_on(_screen_of(_nearest("tree"))))
	_wait_for(func(): return s.people.knows("wood"), "holding on a tree didn't teach Wood", 20000)
	_then(func(): _button(_screen_of(_nearest("tree")), MOUSE_BUTTON_LEFT, false))
	_then(func(): _expect(not main.holding and s.harvest_frac == 0.0, "letting go didn't empty the ring"))
	# The hold ring through the real input path: timing, letting go early, moving, holding on.
	_hold_checks()
	# UI clicks are never throttled and never harvest: tabs switch on every click, even mid-hold.
	_then(func(): _hold_on(_screen_of(_nearest("rock"))))
	_then(func(): _rapid_tabs(), 20)
	_then(func(): _button(Vector2(5, 300), MOUSE_BUTTON_LEFT, false))
	_then(
		func():
			for item in ["stone", "flint", "berries", "fiber"]:
				s.people.learned_by[item] = "Tester"
	)
	# Research the first techs and try every tab and build button, and both crafts.
	_then(
		func():
			for id in s.economy.inv:
				s.economy.inv[id] = maxi(s.economy.inv[id], 40)
			for tech in ["knapping", "foraging", "cordage", "fire", "gatherers_hut", "storytelling"]:
				s.research(tech)
			for id in s.economy.inv:
				s.economy.inv[id] = maxi(s.economy.inv[id], 40)
	)
	for tab in main.bottom_bar.tab_buttons:
		_then(func(): _click_visible(main.bottom_bar.tab_buttons[tab]))
		for type in Data.BUILD_TABS.get(tab, []):
			_then(func(): _move(main.bottom_bar.build_buttons[type]["button"].get_global_rect().get_center()))
	_then(func(): _click_control(main.bottom_bar.tab_buttons["Craft"]))
	for r in main.bottom_bar.craft_buttons:
		_then(func(): _click_control(main.bottom_bar.craft_buttons[r]))
	# Place a hut by the forest from the build bar, then send trips and open its panel.
	_then(func(): _click_control(main.bottom_bar.tab_buttons["Gathering"]))
	_then(func(): _click_control(main.bottom_bar.build_buttons["gatherers_hut"]["button"]))
	_then(func(): _click(_screen_of(_grass_by(_nearest("tree")))))
	_then(func(): _click(Vector2(5, 300), MOUSE_BUTTON_RIGHT))
	_then(func(): _hut_to_forest())
	_then(func(): _click_building("gatherers_hut", Data.TRIP_QUEUE + 1), 5)
	for key in ["pause", "pause", "collect"]:
		_then(func(): _click_panel(key), 2)
	_flow_checks()
	# Right after a harvest, the first click on the build bar and the building panel responds at once.
	_then(func(): _key(KEY_ESCAPE))
	_then(
		func():
			probe["paid"] = s.hand_counts.get("stone", 0)
			_hold_on(_screen_of(_nearest("rock")))
	)
	_wait_for(
		func(): return s.hand_counts.get("stone", 0) > probe["paid"],
		"the hold before the UI clicks never paid out",
		5000
	)
	_then(func(): _first_click_checks())
	_then(func(): _first_click_panel())
	# A workshop: place, click, pause, resume.
	_then(func(): _key(KEY_ESCAPE))
	_then(func(): _click_control(main.bottom_bar.tab_buttons["Workshops"]))
	_then(func(): _click_control(main.bottom_bar.build_buttons["charcoal_pit"]["button"]))
	_then(func(): _click(_screen_of(_grass_by(s.world.camp_pos + Vector2i(2, 2)))))
	_then(func(): _key(KEY_ESCAPE))
	_then(func(): _click_building("charcoal_pit", 3), 5)
	for key in ["pause", "pause", "collect"]:
		_then(func(): _click_panel(key), 2)
	# Speed keys and pause.
	for key in [KEY_SPACE, KEY_SPACE, KEY_2, KEY_3, KEY_1]:
		_then(func(): _key(key), 3)
	for v in main.top_bar.speed_buttons:
		_then(func(): _click_control(main.top_bar.speed_buttons[v]))
	# Hover the goods in the top bar.
	for id in main.top_bar.chips:
		_then(func(): _move(main.top_bar.chips[id]["box"].get_global_rect().get_center()))
	# The research board: open, hover and click cards, close.
	_then(func(): _key(KEY_T), 3)
	_then(func(): _tech_board(), 5)
	_then(func(): _tech_board_all(), 5)
	_then(
		func():
			_click_card("calendar")
			_click_control(main.tech_panel.strip["button"]),
		2
	)
	# Buy Knapping's rank II from its card, then from the strip's button once it's affordable again.
	_then(func(): _show_rank("knapping"), 2)
	_then(func(): _click_card("knapping"), 2)
	_then(func(): _expect(Ranks.rank(main.state, "knapping") == 2, "clicking Knapping didn't buy rank II"))
	_then(func(): _key(KEY_T))
	# Clicks on the research board and panels never reach the map.
	_board_click_through()
	# Demolish with X, then Esc.
	_then(func(): _key(KEY_X))
	_then(func(): _demolish_first_hut())
	_then(func(): _key(KEY_ESCAPE))
	_then(func(): _click_control(main.bottom_bar.demolish_button))
	_then(func(): _key(KEY_ESCAPE))
	# Right-click cancels placing; a dragged Road lays a line.
	_then(func(): _road_drag(), 2)
	_then(func(): _road_drag_check(), 3)
	# Dragging a higher tier over that Road upgrades it in place; clicking fog sends an idle Kith to look.
	_then(func(): _upgrade_drag(), 2)
	_then(func(): _upgrade_drag_check(), 3)
	_then(func(): _fog_click(), 2)
	_then(func(): _fog_click_check(), 2)
	# Let the town run a minute of game time with the UI drawing. The bot starts from whatever state the checks left,
	# and a short, fast run of them (a lighter frame) left it one that could dead-end: workshops ahead of any hut.
	_then(func(): probe["settled"] = game_time + SETTLE_SECONDS)
	_wait_for(func(): return game_time >= probe["settled"], "game time stopped", int(SETTLE_SECONDS * 1500))
	# Then the bot plays to Bronze Dawn with the UI drawing.
	_then(func(): _start_bot(), 5)


## Click the first building of `type` n times: that selects it, so its panel opens.
## The first free hut now starts on Fiber when it reaches any (Stone Age fixes). This pass puts its hut by the forest and the bot
## carries on from the wood it brings, as it always did, so the hut is set to Wood the way the panel's Tab would.
func _hut_to_forest() -> void:
	for b in main.state.town.buildings:
		if b["type"] == "gatherers_hut" and "wood" in main.state.town.focus_options(b["pos"]):
			main.state.town.set_focus(main.state.town.building_at[b["pos"]], "wood")
			return


func _click_building(type: String, n: int) -> void:
	for b in main.state.town.buildings:
		if b["type"] == type:
			for i in n:
				_click(_screen_of(b["pos"]))
			return
	problems.append("no %s was placed from the build bar" % type)


## Click a building panel button, if the panel shows it (Collect only shows with goods held).
func _click_panel(key: String) -> void:
	var panel = main.building_panel
	if not panel.visible:
		problems.append("the building panel didn't open")
	elif panel.parts[key].visible:
		_click_control(panel.parts[key])


func _tech_board() -> void:
	var panel = main.tech_panel
	if not panel.visible:
		problems.append("T didn't open the research board")
		return
	var board = panel.board
	_expect(panel.view == "next" and not board.visible, "the board didn't open on What to learn next")
	_expect(panel.stock_row.visible, "the stock strip isn't shown while the board is open")
	for id in Data.ITEM_ORDER:  # the cards are the point here: finding items is tested in tests/discovery_tests.gd
		main.state.economy.seen[id] = true
	panel.refresh()
	_expect(not panel.next_view.cards.is_empty(), "What to learn next shows no card")
	for tech in panel.next_view.cards:
		_move(panel.next_view.cards[tech].get_global_rect().get_center())
	panel._pick_view("all")


## The whole board, once its view has been laid out: fitted, every card in reach of the mouse. Hover each one.
func _tech_board_all() -> void:
	var panel = main.tech_panel
	var board = panel.board
	_expect(board.fitted and board.visible, "the whole board didn't open fitted")
	for tech in Rules.era_techs(board.era):
		_move(board.get_global_transform() * board.card_screen_rect(tech).get_center())


func _show_rank(tech: String) -> void:
	var s = main.state
	for item in Ranks.next_cost(s, tech):
		s.economy.inv[item] = s.economy.inv.get(item, 0) + int(Ranks.next_cost(s, tech)[item])
	_expect(main.tech_panel.board.shows(tech), "%s has no card to buy a rank on" % tech)


func _click_card(tech: String) -> void:
	var board = main.tech_panel.board
	_click(board.get_global_transform() * board.card_screen_rect(tech).get_center())


func _demolish_first_hut() -> void:
	var s = main.state
	for b in s.town.buildings:
		if b["type"] == "gatherers_hut":
			_move(_screen_of(b["pos"]))
			_click(_screen_of(b["pos"]))
			return


func _start_bot() -> void:
	main.paused = true  # the bot ticks the game itself, in fixed steps
	bot = AutoplayBronze.new()
	bot.attach(main.state)


# --- The next era -------------------------------------------------------------


## What a player does just after Bronze Dawn: the land grows, the banner shows, the research board opens on the second
## era's tab, its locked cards take no clicks, the build bar gets its Metal tab, and a Mine's card says it needs two.
func _era_two_script() -> void:
	var s = main.state
	_then(
		func():
			for i in 40:  # a few seconds on: the land grows east
				s.tick(Autoplay.DT)
				bot.step(false)
			_expect(s.world.is_grown(), "the land didn't grow east")
			_expect(main.banner_shown, "Bronze Dawn showed no banner"),
		2
	)
	_then(func(): _key(KEY_T), 3)
	_then(
		func():
			var panel = main.tech_panel
			_expect(panel.visible and panel.board.era == 2, "the board didn't open on the second era")
			_expect(not panel.era_buttons[2].disabled, "the second era's tab is still locked after Bronze Dawn")
			panel._pick_view("all")
			for tech in Rules.era_techs(2):
				_move(panel.board.get_global_transform() * panel.board.card_screen_rect(tech).get_center()),
		5
	)
	_then(
		func():
			var locked: Array = Rules.era_techs(2).filter(func(t): return not Rules.tech_enabled(t))
			_expect(locked.is_empty(), "the second board has %d locked techs, not none" % locked.size())
			_click_control(main.tech_panel.era_buttons[1])
			_expect(main.tech_panel.board.era == 1, "the stone age tab didn't show the stone age")
			_click_control(main.tech_panel.era_buttons[2])
			_expect(main.tech_panel.board.era == 2, "the second tab didn't show the second era"),
		3
	)
	_then(func(): _key(KEY_T), 3)
	_then(
		func():
			var bar = main.bottom_bar
			_expect(bar.tab_buttons.has("Metal"), "the build bar has no Metal tab")
			_click_visible(bar.tab_buttons["Metal"])
			for type in Data.BUILD_TABS["Metal"]:
				if bar.build_buttons[type]["button"].is_visible_in_tree():
					_move(bar.build_buttons[type]["button"].get_global_rect().get_center()),
		3
	)


# --- Input-path checks ---------------------------------------------------------


## Hold on a rock: the ring fills and pays out after the hold time; letting go early cancels it;
## moving to another tile starts over; holding on keeps harvesting.
func _hold_checks() -> void:
	var s = main.state
	var rock := _nearest("rock")
	var tree := _nearest("tree")
	var need: float = Hands.hold_time(s, "stone")
	# Timing: press and wait for the first Stone.
	_then(
		func():
			probe["stone"] = s.hand_counts.get("stone", 0)
			probe["t0"] = game_time
			_hold_on(_screen_of(rock))
	)
	_then(func(): _expect(main.holding, "pressing on a rock didn't start a hold"), 5)
	_then(func(): _expect(s.harvest_frac > 0.0, "the ring didn't start filling"))
	_wait_for(func(): return s.hand_counts.get("stone", 0) > probe["stone"], "holding on a rock never paid out", 5000)
	_then(
		func():
			var secs: float = game_time - probe["t0"]  # game time, like the hold itself, not the wall clock
			probe["first"] = secs
			_expect(secs >= need - 0.1 and secs <= need + 0.6, "the first Stone took %.2f s, not %.1f s" % [secs, need])
	)
	# Holding on keeps harvesting.
	_then(func(): probe["stone"] = s.hand_counts.get("stone", 0))
	_wait_for(
		func(): return s.hand_counts.get("stone", 0) >= probe["stone"] + 2, "holding on didn't keep harvesting", 6000
	)
	# Moving to another tile starts the ring over there.
	_then(func(): _move(_screen_of(tree)))
	_then(func(): _expect(s.harvest_tile == tree or s.harvest_frac < 0.5, "moving didn't reset the ring"), 2)
	_then(func(): _button(_screen_of(tree), MOUSE_BUTTON_LEFT, false))
	# Letting go early cancels: press, let go at about a third, and nothing comes.
	_then(
		func():
			probe["stone"] = s.hand_counts.get("stone", 0)
			_hold_on(_screen_of(rock))
	)
	_wait_for(func(): return s.harvest_frac > 0.2, "the ring didn't fill on the second press", 3000)
	_then(func(): _button(_screen_of(rock), MOUSE_BUTTON_LEFT, false))
	_then(func(): _expect(s.harvest_frac == 0.0 and not main.holding, "letting go early didn't empty the ring"))
	# ...but its progress waits a moment (a shaky hand is forgiven): pressing again at once carries on from there.
	_then(func(): _expect(not s.harvest_ring["aside"].is_empty(), "letting go early dropped the progress at once"))
	_then(func(): _hold_on(_screen_of(rock)))
	_then(func(): _expect(s.harvest_frac > 0.15, "pressing again at once started the ring over"), 3)
	_then(func(): _button(_screen_of(rock), MOUSE_BUTTON_LEFT, false))
	_then(func(): _expect(s.hand_counts.get("stone", 0) == probe["stone"], "letting go early still paid out"), 90)


## Just after a harvest pays out, a build button and a building panel button work on the first click.
func _first_click_checks() -> void:
	var s = main.state
	_click_control(main.bottom_bar.tab_buttons["Gathering"])
	_click_control(main.bottom_bar.build_buttons["gatherers_hut"]["button"])
	_expect(main.placing == "gatherers_hut", "the build button needed more than one click")
	_click(Vector2(5, 300), MOUSE_BUTTON_RIGHT)
	_expect(main.placing == "", "right-click didn't cancel placing")
	for b in s.town.buildings:
		if b["type"] == "gatherers_hut":
			_click(_screen_of(b["pos"]))
			break
	var panel = main.building_panel
	_expect(panel.visible, "clicking a hut didn't open its panel at once")


## The docked panel lays out on the next frame, so its buttons are clicked on a frame of their own.
func _first_click_panel() -> void:
	var s = main.state
	var panel = main.building_panel
	if panel.visible and panel.parts["pause"].visible:
		var b: Dictionary = panel.selected()
		var was: bool = b["paused"]
		var counts: Dictionary = s.hand_counts.duplicate()
		var pause: Button = panel.parts["pause"]
		_click_control(pause)
		var hit: Control = main.get_viewport().gui_get_hovered_control()
		_expect(
			b["paused"] != was,
			(
				"the panel's Pause needed more than one click (button %s, panel %s, over %s, frame %d)"
				% [pause.get_global_rect(), panel.get_global_rect(), hit, frame]
			)
		)
		_click_control(panel.parts["pause"])
		_expect(s.hand_counts == counts, "a panel click harvested the tile under it")


## With the research board open over the map, a click or a held press on it harvests nothing, places
## nothing and demolishes nothing; clicking a ready card researches it at once.
func _board_click_through() -> void:
	var s = main.state
	var panel = main.tech_panel
	var over := func() -> Vector2: return _screen_of(_nearest("tree"))  # looked up when used: the map may scroll
	_then(
		func():
			if not panel.visible:
				_key(KEY_T)
			main.placing = ""
			probe["counts"] = s.hand_counts.duplicate()
			probe["built"] = s.town.buildings.size(),
		2
	)
	_then(
		func():
			_expect(panel.visible, "T didn't open the research board")
			_hold_on(over.call())
	)
	_then(func(): _button(over.call(), MOUSE_BUTTON_LEFT, false), 90)
	_then(
		func():
			_expect(s.hand_counts == probe["counts"], "holding on the research board harvested the map under it")
			_expect(s.town.buildings.size() == probe["built"], "a board click placed or tore down a building")
			_expect(not main.holding, "the board press started a hold on the map")
			var ready: Array = s.tech_tree.ready_list()
			if not ready.is_empty():
				var tech: String = ready[0]
				probe["tech"] = tech
	)
	_then(
		func():
			if probe.has("tech"):
				for item in Data.TECHS[probe["tech"]]["cost"]:
					s.economy.inv[item] = maxi(s.economy.inv.get(item, 0), Data.TECHS[probe["tech"]]["cost"][item])
				_click_card(probe["tech"])
				_expect(s.tech_tree.researched.has(probe["tech"]), "clicking a ready card didn't research it at once")
			_key(KEY_T),
		3
	)
	# The same hold with the board shut does harvest, so the check above means something.
	_then(func(): _hold_on(over.call()), 2)
	_then(func(): _button(over.call(), MOUSE_BUTTON_LEFT, false), 90)
	_then(func(): _expect(s.hand_counts != probe["counts"], "holding on the map with the board shut harvested nothing"))


## Place Road by dragging from one tile to another three to the side.
func _road_drag() -> void:
	var s = main.state
	s.tech_tree.researched["haulers"] = true
	for id in Data.BUILDINGS["road"]["cost"]:  # whatever a Road costs, enough for the drag whatever else is held
		s.economy.inv[id] = maxi(s.economy.inv.get(id, 0), 40)
	var start := Vector2i(-1, -1)
	for y in range(2, s.world.height - 2):
		for x in range(2, s.world.width - 6):
			var ok := start.x < 0
			for i in 4:
				ok = ok and s.town.placement_error("road", Vector2i(x + i, y)) == ""
			if ok:
				start = Vector2i(x, y)
	probe["road_from"] = start
	probe["roads"] = s.world.roads.size()
	main.placing = "road"
	_move(_screen_of(start))
	_button(_screen_of(start), MOUSE_BUTTON_LEFT, true)


## Drag Gravel Road back over the four Road tiles just laid.
func _upgrade_drag() -> void:
	var s = main.state
	for id in Data.BUILDINGS["gravel_road"]["cost"]:
		s.economy.inv[id] = maxi(s.economy.inv.get(id, 0), 40)
	var start: Vector2i = probe["road_from"]
	main.placing = "gravel_road"
	_move(_screen_of(start))
	_button(_screen_of(start), MOUSE_BUTTON_LEFT, true)


func _upgrade_drag_check() -> void:
	var s = main.state
	var start: Vector2i = probe["road_from"]
	var end := start + Vector2i(3, 0)
	_move(_screen_of(end))
	_button(_screen_of(end), MOUSE_BUTTON_LEFT, false)
	var gravel := 0
	for i in 4:
		gravel += 1 if s.world.road_tier(start + Vector2i(i, 0)) == 1 else 0
	_expect(gravel == 4, "dragging Gravel Road over a Road upgraded %d of 4 tiles" % gravel)
	_expect(s.world.roads.size() == probe["roads"] + 4, "the upgrade laid new tiles instead of changing the old")
	_click(_screen_of(end + Vector2i(0, 1)), MOUSE_BUTTON_RIGHT)
	_expect(main.placing == "", "right-click didn't stop laying Gravel Road")


## Click a fogged tile that can be walked to.
func _fog_click() -> void:
	var s = main.state
	probe["scouts"] = 0
	var idle: Array = s.people.kith.filter(func(k): return Scouting.available(k))
	probe["idle"] = idle.size()
	var camp: Vector2i = s.world.camp_pos
	var best := Vector2i(-1, -1)
	var best_d := INF
	for y in s.world.height:
		for x in s.world.width:
			var p := Vector2i(x, y)
			var d := Vector2(p).distance_to(Vector2(camp))
			if not s.fog.is_revealed(p) and d < best_d and not s.pathing.path(camp, p).is_empty():
				best = p
				best_d = d
	probe["fog_at"] = best
	if best.x >= 0 and not idle.is_empty():
		_click(_screen_of(best))


func _fog_click_check() -> void:
	var s = main.state
	if probe["idle"] > 0 and probe["fog_at"].x >= 0:
		_expect(Scouting.count(s) >= 1, "clicking fog sent no scout")


func _road_drag_check() -> void:
	var s = main.state
	var end: Vector2i = probe["road_from"] + Vector2i(3, 0)
	_move(_screen_of(end))
	_button(_screen_of(end), MOUSE_BUTTON_LEFT, false)
	_expect(
		s.world.roads.size() == probe["roads"] + 4,
		"dragging Road laid %d tiles, not 4" % (s.world.roads.size() - probe["roads"])
	)
	_click(_screen_of(end + Vector2i(0, 1)), MOUSE_BUTTON_RIGHT)
	_expect(main.placing == "", "right-click didn't stop laying Road")


## A cutscene player over the live scene: a fresh run opens with its cutscene, which holds the game paused and draws a painted
## still; Esc skips it and puts everything back; a story moment starts the next (Ironfall, painted).
func _cutscene_checks() -> void:
	var layer := CanvasLayer.new()
	root.add_child(layer)
	var player = CutscenePlayer.new()
	layer.add_child(player)
	player.setup(main.state, main, [])
	_then(
		func():
			_expect(player.active and player.current == "opening", "a fresh run did not open with its cutscene")
			_expect(main.paused, "a cutscene left the game running")
	)
	_then(func(): _expect(player.texture("opening_1") != null, "the first still did not load"), 6)
	_then(func(): _key(KEY_ESCAPE))
	_then(func(): _expect(not player.active and not main.paused, "Esc did not skip the cutscene and free the game"), 2)
	_then(func(): player.enqueue("falling_star"))
	_then(func(): _expect(player.active and player.current == "falling_star", "a queued sequence did not start"), 2)
	_then(func(): player.skip())
	_then(func(): player.enqueue("ironfall"))
	_then(func(): _expect(player.active and player.texture("ironfall_1") != null, "the Ironfall still did not load"), 4)
	_then(func(): player.skip())
	_then(func(): _expect(not player.active and not main.paused, "the Ironfall cutscene did not end"))
	_then(func(): layer.queue_free())  # the run goes on without it: the later sequences are not this check's business
