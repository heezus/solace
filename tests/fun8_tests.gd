extends RefCounted
## Fun-8 fixes: a pause and the standing orders survive every era change (and a save); the Skyreach stage says have of need on its card,
## in the goal and on the table page, never a bare "Waiting for goods"; a page the clock is stopped behind says so in its head; the rate
## gates ask piles again. Run with the Goal first tests (tests/goal_first_tests.gd).

const Data = preload("res://scripts/data.gd")
const AutoplayRates = preload("res://tests/autoplay_rates.gd")
const BuildQueue = preload("res://scripts/build_queue.gd")
const GoalFirst = preload("res://scripts/goal_first.gd")
const PauseBanner = preload("res://scripts/pause_banner.gd")
const RateData = preload("res://scripts/rate_data.gd")
const RunSave = preload("res://scripts/run_save.gd")
const Sim = preload("res://scripts/sim.gd")
const Skyreach = preload("res://scripts/skyreach.gd")
const Snapshot = preload("res://tests/tools/ai_snapshot.gd")

var t  # the runner, tests/run_tests.gd


func run(runner) -> void:
	t = runner
	test_a_pause_and_the_orders_survive_every_era_change_and_a_save()
	test_the_skyreach_status_is_never_a_bare_waiting_for_goods()
	test_the_table_page_shows_the_stage_goods_and_the_pause()
	test_the_rate_gates_ask_piles_and_say_nothing_of_rates()
	test_a_bot_queues_one_build_at_a_time_when_only_goods_are_short()


func _town() -> Sim:
	var s: Sim = t.fresh()
	t.give(s, 0)
	s.economy.fire["auto"] = false
	return s


func _run(s: Sim, seconds: float) -> void:
	for i in int(seconds * 2.0):
		s.tick(0.5)


func test_a_pause_and_the_orders_survive_every_era_change_and_a_save() -> void:
	var s := _town()
	var at: Vector2i = s.world.camp_pos + Vector2i(3, 3)
	s.town.add_building("crucible", at)
	var i: int = s.town.building_at[at]
	s.set_paused(i, true)
	s.tech_tree.researched["order_board"] = true
	s.town.add_building("order_board", s.world.camp_pos + Vector2i(-3, 3))
	s.livewire.add(s)
	s.livewire.orders[0]["target"] = "crucible"
	for event in ["bronze_dawn", "star_falling", Data.IRONFALL_EVENT, Data.LIVEWIRE_BEGUN, Data.SKYREACH["begun"]]:
		s.story.record(event)
		_run(s, 5.0)
		t.check(s.town.buildings[i]["paused"], "the Crucible is still paused after %s" % event)
		t.check(
			s.livewire.orders.size() == 1 and s.livewire.orders[0]["target"] == "crucible",
			"and the order stands after %s" % event
		)
	var back: Sim = t.fresh()
	t.check(RunSave.restore(back, RunSave.from_json(RunSave.to_json(RunSave.dump(s)))), "the run is saved and loaded")
	t.check(back.town.buildings[back.town.building_at[at]]["paused"], "the pause comes back with the save")
	t.check(back.livewire.orders.size() == 1, "and so does the order")
	_run(back, 5.0)
	t.check(back.town.buildings[back.town.building_at[at]]["paused"], "and it holds after the save is played on")


func test_the_skyreach_status_is_never_a_bare_waiting_for_goods() -> void:
	var s := _town()
	var at: Vector2i = s.world.camp_pos + Vector2i(0, 9)
	s.skyreach.site = at
	s.town.add_building(Skyreach.TOWER, at)
	var b: Dictionary = s.town.buildings[s.town.building_at[at]]
	b["inbuf"] = {"steel": 12}
	s.economy.inv["steel"] = 428
	s.story.record(Data.SKYREACH["begun"])
	_run(s, 3.0)
	var status: String = b["status"]
	t.check(
		"Steel 12 of 30" in status and "Stone 0 of 400" in status,
		"the stage building's status has the goods as have of need: " + status
	)
	t.check(
		"Waiting for 18 Steel" in status and "Steel in the stores: 428" in status,
		"and what is short and what the stores hold: " + status
	)
	t.check(status != "Waiting for goods.", "never the bare line")
	var goal := {"id": "stage_1", "text": "Skyreach stage 1: deliver Steel and Stone"}
	t.check("Steel 12 of 30" in s.story.goal_text(goal, s), "the goal line carries it")


func test_the_table_page_shows_the_stage_goods_and_the_pause() -> void:
	var s := _town()
	var at: Vector2i = s.world.camp_pos + Vector2i(0, 9)
	s.skyreach.site = at
	s.town.add_building(Skyreach.TOWER, at)
	s.town.buildings[s.town.building_at[at]]["inbuf"] = {"steel": 12}
	s.story.record(Data.SKYREACH["begun"])
	for event in ["bronze_dawn", "star_falling", Data.IRONFALL_EVENT, Data.LIVEWIRE_BEGUN]:
		s.story.record(event)
	for id in ["signal_tower", "survey_three", "sky_site"]:
		s.story.goals_done[id] = true
	_run(s, 3.0)
	var page := Snapshot.text(s, 5, [], [])
	t.check("Steel 12 of 30" in page, "the table page has the stage goods as have of need")
	t.check(not page.contains("PAUSED"), "an open page does not say paused")
	s.seasons.kind = Data.SEASONS.keys()[0]
	s.seasons.phase = "pending"
	t.check(
		Snapshot.text(s, 6, [], []).begins_with(Snapshot.PAUSED_HEAD + "DECISION 6"),
		"a page behind a card says so first of all"
	)
	s.seasons.phase = "idle"
	t.check(PauseBanner.TEXT == "PAUSED: a card is waiting", "the game's band says the same words")


func test_the_rate_gates_ask_piles_and_say_nothing_of_rates() -> void:
	var s := _town()
	t.check(not RateData.live, "the gates are off")
	for tech in ["bronze_dawn", "falling_star", "livewire", "skyward"]:
		t.check(
			s.tech_tree.cost_of(tech) == Data.TECHS[tech]["cost"], "%s asks its whole pile again, not a quarter" % tech
		)
		t.check(not RateData.is_gate(tech) and RateData.rates(tech).is_empty(), "%s asks no rate" % tech)
	t.check(RateData.next_gate(s.tech_tree.researched) == "", "no machine is built for a rate")


func test_a_bot_queues_one_build_at_a_time_when_only_goods_are_short() -> void:
	var s := _town()
	s.tech_tree.researched["storehouse"] = true
	var spot := Vector2i(-1, -1)
	for dy in range(-5, 6):
		for dx in range(-5, 6):
			var p: Vector2i = s.world.camp_pos + Vector2i(dx, dy)
			if spot.x < 0 and s.world.in_bounds(p) and s.town.placement_error("storehouse", p) == BuildQueue.SHORT:
				spot = p
	t.check(spot.x >= 0, "a spot is found")
	t.check(
		not AutoplayRates.may_queue(s, "storehouse"),
		"with empty stores the bot does not queue (it would hold back what research needs)"
	)
	s.economy.inv["wood"] = 10
	s.economy.inv["stone"] = 5
	t.check(not AutoplayRates.may_queue(s, "storehouse"), "before Ironfall the bot never queues")
	s.story.record(Data.IRONFALL_EVENT)
	t.check(AutoplayRates.may_queue(s, "storehouse"), "with half the price in the stores it may queue it")
	t.check(not AutoplayRates.fits(s, "storehouse", spot, false), "without the queue the spot is refused")
	t.check(AutoplayRates.place(s, "storehouse", spot, true, ""), "it is queued")
	t.check(
		s.town.sites.size() == 1 and not s.town.queues,
		"as one site, and the map leaves the queue off for the bot's other calls"
	)
	t.check(not AutoplayRates.may_queue(s, "storehouse"), "and the bot queues no second one while it waits")
	s.economy.inv["wood"] = 50
	s.economy.inv["stone"] = 50
	BuildQueue.update(s)
	t.check(s.town.built_type(spot) == "storehouse", "the goods arrive and it rises")
	t.check(not AutoplayRates.may_queue(s, "road"), "a road is never queued")
