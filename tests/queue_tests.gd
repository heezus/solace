extends RefCounted
## Queued builds (fun-7 call 7): a building placed with the goods short stands as a site on the player's map, takes what reaches the
## stores and rises when paid; Demolish on it gives the goods back; it is saved; the goal line tells what it waits for; the bots' and the
## old tests' map (`queues` off) still refuses. Run with the Goal first tests (tests/goal_first_tests.gd).

const BuildQueue = preload("res://scripts/build_queue.gd")
const Chain = preload("res://scripts/chain.gd")
const Chores = preload("res://scripts/chores.gd")
const Clearing = preload("res://scripts/clearing.gd")
const Data = preload("res://scripts/data.gd")
const GoalSums = preload("res://scripts/goal_sums.gd")
const RunSave = preload("res://scripts/run_save.gd")
const Sim = preload("res://scripts/sim.gd")
const Skyreach = preload("res://scripts/skyreach.gd")
const Snapshot = preload("res://tests/tools/ai_snapshot.gd")

var t  # the runner, tests/run_tests.gd


func run(runner) -> void:
	t = runner
	test_without_the_players_map_a_short_placement_is_still_refused()
	test_a_short_placement_waits_as_a_site_and_rises_when_it_is_paid()
	test_goods_are_counted_once_and_a_site_never_takes_more_than_its_price()
	test_demolish_on_a_site_gives_the_goods_back()
	test_roads_are_never_queued_and_a_site_holds_its_tile()
	test_a_site_is_saved_with_what_it_holds()
	test_the_goal_line_names_the_good_it_waits_for()
	test_after_the_first_eras_a_hand_chore_says_a_hut_makes_it()
	test_the_skyreach_site_is_named_in_the_goal_and_marked_on_the_map_and_in_the_legend()
	test_the_skyreach_stages_show_have_of_need_and_what_they_wait_for()
	test_the_livewire_gate_names_the_bench_and_the_expedition_for_its_lessons()


func _town(queues: bool) -> Sim:
	var s: Sim = t.fresh()
	t.give(s, 0)
	s.town.queues = queues
	s.tech_tree.researched["storehouse"] = true
	s.tech_tree.researched["haulers"] = true  # roads
	return s


## An open tile by the Hearth where a Storehouse can go when the stores allow it.
func _spot(s: Sim, skip := 0) -> Vector2i:
	var seen := 0
	for dy in range(-5, 6):
		for dx in range(-5, 6):
			var p: Vector2i = s.world.camp_pos + Vector2i(dx, dy)
			if s.world.in_bounds(p) and s.town.placement_error("storehouse", p) in ["", BuildQueue.SHORT]:
				if seen == skip:
					return p
				seen += 1
	return Vector2i(-1, -1)


func test_without_the_players_map_a_short_placement_is_still_refused() -> void:
	var s := _town(false)
	var at := _spot(s)
	t.check(at.x >= 0, "a spot for a Storehouse is found")
	t.check(not s.place("storehouse", at), "short of goods, the bots' map refuses")
	t.check(s.town.sites.is_empty() and s.town.built_type(at) == "", "and nothing waits or stands")


func test_a_short_placement_waits_as_a_site_and_rises_when_it_is_paid() -> void:
	var s := _town(true)
	var at := _spot(s)
	var cost: Dictionary = s.town.cost_here("storehouse", at)
	s.economy.inv["wood"] = 5
	s.place("storehouse", at)
	t.check(s.town.sites.size() == 1 and s.town.built_type(at) == "", "the order waits as a site, nothing stands yet")
	BuildQueue.update(s)
	t.check(
		s.economy.inv["wood"] == 0 and s.town.sites[0]["paid"]["wood"] == 5,
		"it took the 5 Wood that reached the stores"
	)
	s.economy.inv["wood"] = int(cost["wood"])
	s.economy.inv["stone"] = int(cost["stone"]) + 3
	BuildQueue.update(s)
	t.check(s.town.built_type(at) == "storehouse" and s.town.sites.is_empty(), "paid, it rises")
	t.check(s.economy.inv["stone"] == 3, "and the stores keep what was over")
	t.check(s.economy.inv["wood"] == 5, "and the Wood it held first was part of its price")


func test_goods_are_counted_once_and_a_site_never_takes_more_than_its_price() -> void:
	var s := _town(true)
	var at := _spot(s)
	var cost: Dictionary = s.town.cost_here("storehouse", at)
	s.economy.inv["wood"] = 500
	s.place("storehouse", at)
	BuildQueue.update(s)
	t.check(s.town.sites[0]["paid"]["wood"] == int(cost["wood"]), "it takes its price of Wood, no more")
	t.check(s.economy.inv["wood"] == 500 - int(cost["wood"]), "the rest stays in the stores")
	s.economy.inv["stone"] = int(cost["stone"])
	BuildQueue.update(s)
	var spent: Dictionary = s.economy.paid.get("build", {})
	t.check(int(spent.get("wood", 0)) == int(cost["wood"]), "the ledger counts the Wood paid for it once")


func test_demolish_on_a_site_gives_the_goods_back() -> void:
	var s := _town(true)
	var at := _spot(s)
	s.economy.inv["wood"] = 8
	s.place("storehouse", at)
	BuildQueue.update(s)
	t.check(s.economy.inv["wood"] == 0, "the site holds the Wood")
	t.check(Clearing.check(s, at)["ok"], "Demolish on it is offered")
	Clearing.clear(s, at)
	t.check(s.town.sites.is_empty() and s.economy.inv["wood"] == 8, "cancelled, all of it comes back")
	t.check(s.town.placement_error("storehouse", at) == BuildQueue.SHORT, "and the tile is free again")


func test_roads_are_never_queued_and_a_site_holds_its_tile() -> void:
	var s := _town(true)
	var at := _spot(s)
	t.check(not s.place("road", at + Vector2i(1, 0)) or s.town.sites.is_empty(), "a Road short of Wood is not queued")
	t.check(s.town.sites.is_empty(), "no site for a road")
	s.place("storehouse", at)
	t.check(s.town.placement_error("storehouse", at).begins_with("A queued"), "a site holds its tile")
	t.check(s.town.placement_error("road", at).begins_with("A queued"), "from a road too")


func test_a_site_is_saved_with_what_it_holds() -> void:
	var s := _town(true)
	var at := _spot(s)
	s.economy.inv["wood"] = 7
	s.place("storehouse", at)
	BuildQueue.update(s)
	var back := _town(true)
	back.town.from_dict(JSON.parse_string(JSON.stringify(s.town.to_dict())))
	t.check(back.town.sites.size() == 1 and back.town.sites[0]["pos"] == at, "the site is back where it stood")
	t.check(
		back.town.sites[0]["paid"]["wood"] == 7 and back.town.sites[0]["type"] == "storehouse", "holding what it held"
	)
	var old := _town(true)
	var d: Dictionary = s.town.to_dict()
	d.erase("sites")
	old.town.from_dict(d)
	t.check(old.town.sites.is_empty(), "a save from before queued builds has no sites")


func test_the_goal_line_names_the_good_it_waits_for() -> void:
	var s := _town(true)
	var at := _spot(s)
	t.check(GoalSums.queue_line(s) == "", "nothing waits, nothing is said")
	s.economy.inv["wood"] = 4
	s.place("storehouse", at)
	BuildQueue.update(s)
	var line := GoalSums.queue_line(s)
	t.check(line.begins_with("Storehouse waiting: "), "the line names the building: " + line)
	t.check("Wood 4 of" in line or "Stone 0 of" in line, "and the good with its have and need: " + line)
	t.check(GoalSums.line(s, {"building": "storehouse"}) == line, "a goal for that building says only this")


func test_after_the_first_eras_a_hand_chore_says_a_hut_makes_it() -> void:
	var s := _town(true)
	s.tech_tree.researched["gatherers_hut"] = true
	for i in Chores.CHORE_REPEATS:
		Chores.record(s, "clay")
	t.check(Chores.note(s).begins_with("A Gatherer's Hut beside the Clay"), "in the first eras the machine line stands")
	s.story.events.append("star_falling")  # the Starfall: the machine is known by now
	t.check(Chores.note(s) == "A hut makes this for you: Clay.", "later it says what makes it: " + Chores.note(s))
	var fresh_hand := _town(true)
	fresh_hand.tech_tree.researched["gatherers_hut"] = true
	fresh_hand.story.events.append("star_falling")
	t.check(Chores.note(fresh_hand) == "", "and says nothing before the chore repeats")


func test_the_skyreach_site_is_named_in_the_goal_and_marked_on_the_map_and_in_the_legend() -> void:
	var s := _town(true)
	var goal := {
		"id": "sky_site", "text": "Build the Skyreach on the site the Signal Tower found", "building": "skyreach_tower"
	}
	t.check(
		s.story.goal_text(goal, s) == goal["text"], "before a Signal Tower has found it the goal only says to find it"
	)
	var at: Vector2i = s.world.camp_pos + Vector2i(9, -4)
	s.skyreach.site = at
	var words: String = s.story.goal_text(goal, s)
	t.check("x %d, y %d" % [at.x, at.y] in words and "tiles" in words, "found, the goal names the tile: " + words)
	var map: String = Snapshot._map(s)
	t.check("skyreach_site" in map and "(" in map, "the page's map marks it and its legend says what it is")
	s.town.add_building(Skyreach.TOWER, at)
	t.check(not "skyreach_site" in Snapshot._map(s), "once the tower stands the mark gives way to it")


func test_the_skyreach_stages_show_have_of_need_and_what_they_wait_for() -> void:
	var s := _town(true)
	var tower := {"type": Skyreach.TOWER, "stage": 0, "inbuf": {"steel": 12, "stone": 0}}
	var line: String = Skyreach.note(tower, {"stone": 90})
	t.check(line.begins_with("Stage 1 needs Steel 12 of 30, Stone 0 of 400"), "the goods show as have of need: " + line)
	t.check("Waiting for 18 Steel, 400 Stone" in line, "and the waiting line says how much is short: " + line)
	t.check("Steel in the stores: 0" in line, "and what the stores hold of the first: " + line)
	tower["inbuf"] = {"steel": 30, "stone": 400}
	t.check(Skyreach.note(tower).ends_with("nothing more"), "a paid stage waits for nothing more")
	s.town.add_building(Skyreach.TOWER, s.world.camp_pos + Vector2i(0, 9))
	var built: Dictionary = s.town.buildings[s.town.building_at[s.world.camp_pos + Vector2i(0, 9)]]
	built["inbuf"] = {"steel": 5}
	var goal := {"id": "stage_1", "text": "Skyreach stage 1: deliver Steel and Stone"}
	t.check(
		"Steel 5 of 30" in s.story.goal_text(goal, s),
		"the stage goal carries the same line: " + s.story.goal_text(goal, s)
	)


func test_the_livewire_gate_names_the_bench_and_the_expedition_for_its_lessons() -> void:
	var s := _town(true)
	var line: String = Chain._lesson_how(s, Data.TECHS["livewire"])
	t.check("Teardown Bench (build one first)" in line, "the line names the Bench, not built yet: " + line)
	t.check("expedition" in line and "Spore Sample" in line, "the expedition, and where a part comes from: " + line)
	s.tech_tree.researched["teardown"] = true
	s.town.add_building("teardown_bench", s.world.camp_pos + Vector2i(3, 3))
	t.check(
		not "build one first" in Chain._lesson_how(s, Data.TECHS["livewire"]),
		"with a Bench standing it does not say so"
	)
	for id in ["spore", "root", "sap"]:
		s.teardown.lessons.append(id)
	t.check(Chain._lesson_how(s, Data.TECHS["livewire"]) == "", "with the Lessons learned there is nothing to say")
