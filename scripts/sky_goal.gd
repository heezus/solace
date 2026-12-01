extends RefCounted
## What the Skyreach goals say (fun playtest 7, call 8): where the site is, and for each stage the goods the tower holds against the goods
## it needs, with what the rest wait for. Pure functions of the game state; they change nothing.

const Data = preload("res://scripts/data.gd")
const Roads = preload("res://scripts/roads.gd")
const Skyreach = preload("res://scripts/skyreach.gd")

const SITE := "The site: %d tiles %s of the Hearth (column %d, row %d). A gold ring marks it; the button at the map's edge goes there."
const DELIVERED := "Stage %d: %s at the tower."
const BUILDING := "Stage %d is going up: %d s to go."
const NONE := "none in the stores"
const NO_ROAD := "the tower has no road to a depot"
const COMING := "haulers are bringing it"


## The line that names the site ("" until a Signal Tower has found it).
static func site_line(s) -> String:
	var site: Vector2i = s.skyreach.site_pos()
	if site.x < 0:
		return ""
	var camp: Vector2i = s.world.camp_pos
	var tiles := roundi(Vector2(site).distance_to(Vector2(camp)))
	return SITE % [tiles, Skyreach.sector_name(Skyreach.sector_of(camp, site)), site.x, site.y]


## The tower of the Skyreach standing now: {} before it is built.
static func tower(s) -> Dictionary:
	for b in s.town.buildings:
		if b["type"] == Skyreach.TOWER:
			return b
	return {}


## "Stage 1: Steel 12/30, Stone 100/400 at the tower. Stone: none in the stores." The line of a stage goal ("" when the tower is not
## built yet, or all three stand).
static func stage_line(s) -> String:
	var b := tower(s)
	if b.is_empty() or Skyreach.stage_of(b) >= 3:
		return ""
	var stage := Skyreach.stage_of(b) + 1
	var clock: float = float(b.get("clock", -1.0))
	if clock >= 0.0:
		return BUILDING % [stage, maxi(ceili(s.skyreach.stage_seconds(s) - clock), 0)]
	var cost := Skyreach.next_cost(b)
	var have: Array = []
	var waits: Array = []
	for id in cost:
		var held: int = mini(int(b["inbuf"].get(id, 0)), int(cost[id]))
		var name: String = Data.ITEMS[id]["name"]
		have.append("%s %d/%d" % [name, held, cost[id]])
		if held < cost[id]:
			waits.append(_wait(s, b, id, name))
	return (DELIVERED % [stage, ", ".join(have)]) + (" " + " ".join(waits) if not waits.is_empty() else "")


static func _wait(s, b: Dictionary, id: String, name: String) -> String:
	if int(s.economy.inv.get(id, 0)) <= 0:
		return "%s: %s." % [name, NONE]
	if not Roads.road_linked(s, b):
		return "%s: %s." % [name, NO_ROAD]
	return "%s: %s." % [name, COMING]
