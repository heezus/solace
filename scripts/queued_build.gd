extends RefCounted
## Queued builds (fun playtest 7, call 7): a building may be placed while its materials are short. It joins the plan queue that laid
## blueprints use (scripts/blueprints.gd), goes up the moment the stores pay for it, and the goal line says what it waits for
## ("Bloomery waiting: Clay 39/70. At this rate: 3 min. One more Clay Hut: 2 min."). Placing on a tile already queued takes the plan
## back. Buildings only: roads, bridges and fields are laid by dragging a line and are never queued. Pure functions of the game state.

const Blueprints = preload("res://scripts/blueprints.gd")
const CardText = preload("res://scripts/card_text.gd")
const Data = preload("res://scripts/data.gd")
const GoalSums = preload("res://scripts/goal_sums.gd")
const SoundCues = preload("res://scripts/sound_cues.gd")

const SHORT := "Not enough materials"  # what placement_error says of a spot that fits but costs more than the stores hold
const MAX_QUEUED := 8
const QUEUED := "Queued the %s: it goes up when the stores hold %s"
const TAKEN_BACK := "Took the %s off the queue"
const FULL := "The queue is full (%d): let one go up first"
const WAITING := "%s waiting: %s"
const TURN := "%s waits its turn in the queue"
const MORE := " (and %d more queued)"
const OVER_CAP := " The stores hold only %d %s: a Storehouse makes room."


## What a click on `p` with `type` in hand says when the spot won't do. Short of materials, the building is queued (or a queued plan at
## the tile is taken back); every other refusal says why, as it always did.
static func click(s, type: String, p: Vector2i, err: String) -> String:
	var text := queue(s, type, p, err)
	SoundCues.add("refuse" if text == "" else "place", p)
	return text if text != "" else CardText.refusal(s, type, err)


## Queue (or take back) the plan; "" when this is no queued build.
static func queue(s, type: String, p: Vector2i, err: String) -> String:
	if err != SHORT or Data.BUILDINGS[type]["kind"] in Blueprints.NOT_BUILDINGS:
		return ""
	var name: String = Data.BUILDINGS[type]["name"]
	for q in s.carry.plans:
		if Vector2i(int(q["x"]), int(q["y"])) == p and q["t"] == type:
			s.carry.plans.erase(q)
			return TAKEN_BACK % name
	if s.carry.plans.size() >= MAX_QUEUED:
		return FULL % MAX_QUEUED
	s.carry.plans.append({"t": type, "x": p.x, "y": p.y, "b": false})
	var cost: Dictionary = s.town.price(type)
	var parts: Array = []
	for id in cost:
		parts.append("%d %s" % [cost[id], Data.ITEMS[id]["name"]])
	return QUEUED % [name, ", ".join(parts)]


## The goal line for the head of the queue ("" when nothing is queued).
static func line(s) -> String:
	if s.carry.plans.is_empty():
		return ""
	var q: Dictionary = s.carry.plans[0]
	var type: String = q["t"]
	var name: String = Data.BUILDINGS[type]["name"]
	var more: int = s.carry.plans.size() - 1
	var tail: String = MORE % more if more > 0 else ""
	var pile := GoalSums.pile_line(s, {"building": type})
	if pile == "":
		return (TURN % name) + tail
	return (WAITING % [name, pile]) + _cap_note(s, s.town.price(type)) + tail


## " The stores hold only 60 Clay: a Storehouse makes room." when the price is more of a good than the stores can ever hold.
static func _cap_note(s, cost: Dictionary) -> String:
	for id in cost:
		var cap: int = s.economy.caps.get(id, 1 << 30)
		if cost[id] > cap:
			return OVER_CAP % [cap, Data.ITEMS[id]["name"]]
	return ""
