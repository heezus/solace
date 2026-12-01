extends RefCounted
## Fun playtest 7, part 2 (the director's calls 7 to 9): a building may be queued while its materials are short and goes up when the
## stores pay for it; a hut is named for a hand chore after the first two eras; the Skyreach's site is named and pointed to and its
## stages show goods held against goods needed with what they wait for; the Livewire gate says where its Lessons come from.
## Run from tests/goal_first_tests.gd (tests/run_tests.gd is at its line cap).

const Chain = preload("res://scripts/chain.gd")
const Chores = preload("res://scripts/chores.gd")
const Data = preload("res://scripts/data.gd")
const Land = preload("res://scripts/land.gd")
const QueuedBuild = preload("res://scripts/queued_build.gd")
const Sim = preload("res://scripts/sim.gd")
const SkyGoal = preload("res://scripts/sky_goal.gd")
const Skyreach = preload("res://scripts/skyreach.gd")

const TYPE := "kiln"

var t  # the runner, tests/run_tests.gd


func run(runner) -> void:
	t = runner
	test_a_short_building_is_queued_built_when_paid_and_taken_back_by_a_second_click()
	test_the_goal_line_names_what_the_queued_building_waits_for()
	test_a_hut_is_named_for_a_hand_chore_after_the_first_two_eras()
	test_the_site_is_named_pointed_to_and_each_stage_shows_goods_held_against_needed()
	test_the_gate_that_needs_lessons_says_where_they_come_from()


## A Sim with every good in the stores and the tech of TYPE known, and a tile TYPE can go on: [sim, tile].
func _sim() -> Array:
	var s: Sim = t.fresh()
	t.give(s, 500)
	s.tech_tree.researched[Data.BUILDINGS[TYPE]["tech"]] = true
	for r in range(2, 7):
		for dx in range(-r, r + 1):
			var p: Vector2i = s.world.camp_pos + Vector2i(dx, r)
			if s.world.in_bounds(p) and s.town.placement_error(TYPE, p) == "":
				t.give(s, 0)
				return [s, p]
	return [s, Vector2i(-1, -1)]


func test_a_short_building_is_queued_built_when_paid_and_taken_back_by_a_second_click() -> void:
	var made := _sim()
	var s: Sim = made[0]
	var p: Vector2i = made[1]
	t.check(
		p.x >= 0 and s.town.placement_error(TYPE, p) == QueuedBuild.SHORT,
		"an empty store is short of the %s's price" % TYPE
	)
	var said := QueuedBuild.click(s, TYPE, p, QueuedBuild.SHORT)
	t.check(said.begins_with("Queued the") and s.carry.plans.size() == 1, "a click while short queues it (%s)" % said)
	t.check(not s.town.building_at.has(p), "nothing is built before it is paid for")
	s.tick(0.1)
	t.check(s.carry.plans.size() == 1 and not s.town.building_at.has(p), "it waits on the stores")
	var cost: Dictionary = s.town.price(TYPE)
	for id in cost:
		s.economy.inv[id] = cost[id]
	s.tick(0.1)
	t.check(s.town.building_at.has(p) and s.carry.plans.is_empty(), "it goes up the moment the stores pay for it")
	var again := QueuedBuild.click(s, TYPE, p + Vector2i(0, 3), QueuedBuild.SHORT)
	var back := QueuedBuild.click(s, TYPE, p + Vector2i(0, 3), QueuedBuild.SHORT)
	t.check(
		again.begins_with("Queued") and back.begins_with("Took the"),
		"a second click on a queued tile takes the plan back"
	)
	t.check(s.carry.plans.is_empty(), "and the queue is empty again")
	t.check(
		QueuedBuild.queue(s, "road", p, QueuedBuild.SHORT) == "", "roads are laid by dragging a line and never queued"
	)
	t.check(
		QueuedBuild.queue(s, TYPE, p, "Something is already there") == "",
		"only a spot that fits but costs too much queues"
	)
	for i in QueuedBuild.MAX_QUEUED + 2:
		QueuedBuild.queue(s, TYPE, p + Vector2i(i + 1, 3), QueuedBuild.SHORT)
	t.check(s.carry.plans.size() == QueuedBuild.MAX_QUEUED, "the queue holds %d at most" % QueuedBuild.MAX_QUEUED)


func test_the_goal_line_names_what_the_queued_building_waits_for() -> void:
	var made := _sim()
	var s: Sim = made[0]
	t.check(QueuedBuild.line(s) == "", "no line while nothing is queued")
	QueuedBuild.queue(s, TYPE, made[1], QueuedBuild.SHORT)
	var line := QueuedBuild.line(s)
	t.check(
		line.begins_with("%s waiting:" % Data.BUILDINGS[TYPE]["name"]),
		"the line names the building and what it waits for (%s)" % line
	)
	QueuedBuild.queue(s, TYPE, made[1] + Vector2i(1, 0), QueuedBuild.SHORT)
	t.check("(and 1 more queued)" in QueuedBuild.line(s), "and counts the ones behind it")


func test_a_hut_is_named_for_a_hand_chore_after_the_first_two_eras() -> void:
	var s: Sim = t.fresh()
	s.tech_tree.researched[Data.BUILDINGS["gatherers_hut"]["tech"]] = true
	for i in 6:
		Chores.record(s, "clay")
	s.story.record("star_falling")
	s.story.record(Data.IRONFALL_EVENT)
	t.check(
		s.story.goal_list() != Data.GOALS and s.story.goal_list() != Data.GOALS_ERA2,
		"the telling is past the first two eras"
	)
	t.check(
		Chores.note(s) == Chores.HUT_MAKES % "Clay",
		"a repeated hand-gather of a raw good says a hut makes it (%s)" % Chores.note(s)
	)
	var s2: Sim = t.fresh()
	for i in 6:
		Chores.record(s2, "rope")
	s2.story.record("star_falling")
	t.check(Chores.note(s2) == "", "a made good is not named after the first two eras: the Kin know the rest by then")


func test_the_site_is_named_pointed_to_and_each_stage_shows_goods_held_against_needed() -> void:
	var s: Sim = t.fresh()
	t.check(
		SkyGoal.site_line(s) == "" and Land.site_target(s).is_empty(),
		"nothing to name before a Signal Tower has found the site"
	)
	s.story.record(Data.SKYREACH["begun"])
	var site: Vector2i = s.world.camp_pos + Vector2i(12, -9)
	s.skyreach.site = site
	t.check(
		"12" not in SkyGoal.site_line(s) and "15 tiles" in SkyGoal.site_line(s),
		"the line gives its distance (%s)" % SkyGoal.site_line(s)
	)
	t.check(
		(
			str(site.x) in SkyGoal.site_line(s)
			and Skyreach.sector_name(Skyreach.sector_of(s.world.camp_pos, site)) in SkyGoal.site_line(s)
		),
		"and its place"
	)
	t.check(Land.site_target(s).get("tile", Vector2i(-1, -1)) == site, "the pointer takes it as its target")
	t.check(Land.look_east_at(s, site) == site, "and moves the view to the site itself")
	t.check(SkyGoal.stage_line(s) == "", "no stage line before the tower stands")
	s.town.add_building(Skyreach.TOWER, site)
	t.check(Land.site_target(s).is_empty(), "the pointer goes once the tower stands")
	var b: Dictionary = SkyGoal.tower(s)
	b["inbuf"]["steel"] = 12
	var line := SkyGoal.stage_line(s)
	t.check("Steel 12/30" in line and "Stone 0/400" in line, "the goods held show against the goods needed (%s)" % line)
	t.check("Stone: none in the stores." in line, "a good the stores lack says so (%s)" % line)
	s.economy.inv["stone"] = 400
	t.check("Stone: none in the stores" not in SkyGoal.stage_line(s), "a good in the stores is on its way, not missing")
	b["clock"] = 10.0
	t.check("going up" in SkyGoal.stage_line(s), "a stage being built says how long is left")


func test_the_gate_that_needs_lessons_says_where_they_come_from() -> void:
	var s: Sim = t.fresh()
	s.tech_tree.lesson_has = func(_id): return false
	var note := Chain._bench_note(s, Data.TECHS["livewire"])
	t.check(
		"Teardown Bench" in note and "Bloom patch" in note,
		"the Livewire gate names the Bench and the expedition (%s)" % note
	)
	t.check(Chain._bench_note(s, Data.TECHS["knapping"]) == "", "a tech with no Lesson says nothing")
	s.tech_tree.lesson_has = func(_id): return true
	t.check(Chain._bench_note(s, Data.TECHS["livewire"]) == "", "and nothing once the Lessons are learned")
