extends RefCounted
## Stone Age fixes after fun playtest 8: the free first hut starts on the Fiber when it reaches any (and the food is not short), a
## Clay gathered by hand names a hut on the Clay at once, the machine line comes first in the Stone Age goal block, and the playtest tick
## logs the stock, the idle Kith and the huts by good. Run with the Goal first tests (tests/goal_first_tests.gd).

const Data = preload("res://scripts/data.gd")
const Chores = preload("res://scripts/chores.gd")
const PlaytestLog = preload("res://scripts/playtest_log.gd")
const Sim = preload("res://scripts/sim.gd")
const Snapshot = preload("res://tests/tools/ai_snapshot.gd")

var t  # the runner, tests/run_tests.gd


func run(runner) -> void:
	t = runner
	test_the_first_hut_starts_on_the_fiber()
	test_a_hand_gathered_clay_names_a_hut_on_the_clay()
	test_the_machine_line_comes_first_on_the_stone_age_page()
	test_the_tick_logs_stock_idle_kith_and_huts()


## A town with a 9 x 9 patch of bare grass and its centre ({"s", "p"}).
func _arena() -> Dictionary:
	var s: Sim = t.fresh()
	s.tech_tree.researched["gatherers_hut"] = true
	t.give(s, 100)
	var c := s.world.camp_pos
	var at := Vector2i(-1, -1)
	for off in [Vector2i(9, 0), Vector2i(-9, 0), Vector2i(0, 8), Vector2i(0, -8)]:
		var p: Vector2i = c + off
		if s.world.in_bounds(p - Vector2i(5, 5)) and s.world.in_bounds(p + Vector2i(5, 5)):
			at = p
			break
	for dy in range(-4, 5):
		for dx in range(-4, 5):
			s.world.set_tile(at + Vector2i(dx, dy), "grass")
	return {"s": s, "p": at}


func test_the_first_hut_starts_on_the_fiber() -> void:
	var a := _arena()
	var s: Sim = a["s"]
	var p: Vector2i = a["p"]
	s.world.set_tile(p + Vector2i(0, 1), "berry")  # a bush right beside it
	s.world.set_tile(p + Vector2i(2, 0), "flax")  # the flax further off, in reach
	s.economy.inv["berries"] = 100
	t.check(s.town.default_focus(p) == "fiber", "the first hut goes to the Fiber, not the nearer berries")
	t.check(s.place("gatherers_hut", p), "the free hut goes down")
	t.check(s.town.buildings[s.town.building_at[p]]["focus"] == "fiber", "and starts on Fiber")
	var q := p + Vector2i(-3, -3)
	s.world.set_tile(q + Vector2i(0, 1), "berry")
	s.world.set_tile(q + Vector2i(2, 0), "flax")
	t.check(s.town.default_focus(q) == "berries", "the second hut goes to the nearest as before")
	var b := _arena()
	var s2: Sim = b["s"]
	var p2: Vector2i = b["p"]
	s2.world.set_tile(p2 + Vector2i(0, 1), "berry")
	s2.world.set_tile(p2 + Vector2i(2, 0), "flax")
	for id in Data.FOOD_VALUE:
		s2.economy.inv[id] = 0
	t.check(s2.town.default_focus(p2) == "berries", "with the food short the first hut feeds the Kith")
	var c := _arena()
	var s3: Sim = c["s"]
	var p3: Vector2i = c["p"]
	s3.world.set_tile(p3 + Vector2i(0, 1), "berry")
	s3.economy.inv["berries"] = 100
	t.check(s3.town.default_focus(p3) == "berries", "no Fiber in reach: as before")
	var text: String = Data.GOALS.filter(func(g): return g["id"] == "hut")[0]["text"]
	t.check(text.contains("Fiber") and text.contains("Wild Flax"), "the goal line names the Fiber: " + text)


func test_a_hand_gathered_clay_names_a_hut_on_the_clay() -> void:
	var s: Sim = t.fresh()
	t.check(s.story.goal_list() == Data.GOALS, "set up: the Stone Age goals")
	Chores.record(s, "clay")
	t.check(Chores.note(s) == "", "the hut is not known yet: no line")
	s.tech_tree.researched["gatherers_hut"] = true
	t.check(Chores.note(s) == Chores.CLAY_LINE, "the first Clay by hand names the hut: " + Chores.note(s))
	t.check(Chores.CLAY_LINE.begins_with("Put a hut on the Clay"), "in those words")
	var fresh_hand: Sim = t.fresh()
	fresh_hand.tech_tree.researched["gatherers_hut"] = true
	Chores.record(fresh_hand, "berries")
	t.check(Chores.note(fresh_hand) == "", "berries by hand are not a Clay chore")
	var a := _arena()
	var s2: Sim = a["s"]
	var p: Vector2i = a["p"]
	s2.world.set_tile(p + Vector2i(0, 1), "clay")
	s2.people.learned_by["clay"] = "Aro"
	s2.pathing.build()
	t.check(s2.place("gatherers_hut", p), "a hut beside the Clay")
	Chores.record(s2, "clay")
	t.check(s2.town.buildings[s2.town.building_at[p]]["focus"] == "clay", "set up: it works the Clay")
	t.check(Chores.note(s2) == "", "a hut already on the Clay: nothing to say")


func test_the_machine_line_comes_first_on_the_stone_age_page() -> void:
	var s: Sim = t.fresh()
	s.tech_tree.researched["gatherers_hut"] = true
	Chores.record(s, "clay")
	var lines := Snapshot.text(s, 1, [], []).split("\n")
	var goal_at := -1
	var machine_at := -1
	var way_at := -1
	for i in lines.size():
		if lines[i].begins_with("GOAL ") and goal_at < 0:
			goal_at = i
		if lines[i].begins_with("A MACHINE FOR IT:") and machine_at < 0:
			machine_at = i
		if lines[i].begins_with("IN THE WAY:") and way_at < 0:
			way_at = i
	t.check(
		goal_at >= 0 and machine_at == goal_at + 1,
		"the machine line is right under the goal: %d, %d" % [goal_at, machine_at]
	)
	t.check(way_at < 0 or way_at > machine_at, "and before the line of what is in the way")


func test_the_tick_logs_stock_idle_kith_and_huts() -> void:
	var a := _arena()
	var s: Sim = a["s"]
	var p: Vector2i = a["p"]
	s.world.set_tile(p + Vector2i(0, 1), "flax")
	s.economy.inv["fiber"] = 7
	s.economy.inv["clay"] = 3
	s.economy.inv["stone"] = 11
	s.people.learned_by["fiber"] = "Aro"
	s.pathing.build()
	t.check(s.place("gatherers_hut", p), "set up: a hut on the Fiber")
	var journal := PlaytestLog.new()
	journal.keep = true
	s.seasons.watcher = journal
	for i in 60:
		s.tick(0.5)
	journal.end(s, "test")
	var entries: Array = journal.lines.map(func(line): return JSON.parse_string(line))
	var ticks := entries.filter(func(e): return e["k"] == "tick")
	t.check(not ticks.is_empty(), "set up: the log has ticks")
	var last: Dictionary = ticks[ticks.size() - 1]
	t.check(
		last.has("stock") and last.has("idle") and last.has("huts"),
		"a tick has stock, idle and huts: %s" % [last.keys()]
	)
	t.check(
		last["stock"].has("fiber") and last["stock"].has("clay") and last["stock"].has("stone"),
		"the stock names the three goods"
	)
	t.check(last["huts"].get("fiber", 0) == 1, "and the huts by good: %s" % [last["huts"]])
	t.check(last["idle"] >= 0, "idle Kith is a count")
	PlaytestLog.reset()
