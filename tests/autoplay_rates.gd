extends RefCounted
## What a bot asks of its machine for the rate gates (Step 9C-2): once the next gate is near, every made good it asks a rate of
## counts as short by that rate until the rate has been held, so the workshops (and the huts that feed them) go up the way a
## player builds more machine when the goal line says "Brick 34 of 40 a min" (the gates are off for now: scripts/rate_data.gd). The
## second half is the bots' use of queued builds (fun-8).

const BuildQueue = preload("res://scripts/build_queue.gd")
const Data = preload("res://scripts/data.gd")
const RateData = preload("res://scripts/rate_data.gd")
const RateGate = preload("res://scripts/rate_gate.gd")

const NEAR := 4  # the gate is near when it is among the next techs queued


## Adds to `want` (what the bot is short of, by good) the rate of every made good the next gate asks of it. `maker` maps a made
## good to its workshop. A rate already held, or a gate not yet near, asks nothing.
static func wants(s, want: Dictionary, maker: Dictionary) -> void:
	var gate := RateData.next_gate(s.tech_tree.researched)
	if gate == "" or not gate in s.tech_tree.queue.slice(0, NEAR):
		return
	var rates := RateData.rates(gate)
	for good in rates:
		if maker.has(good) and RateGate.held(s, gate, good) < RateData.HOLD:
			want[good] = maxi(int(want.get(good, 0)), int(s.economy.inv.get(good, 0)) + int(rates[good]))


## The goods `gate` asks a rate of that are not yet held: what its bot never rests the workshops of.
static func unheld(s, gate: String) -> Array:
	var out: Array = []
	var rates := RateData.rates(gate)
	for good in rates:
		if RateGate.held(s, gate, good) < RateData.HOLD:
			out.append(good)
	return out


## Once the five standing orders are written (the goal remembers it), an order that pauses a maker of a good the next gate asks a
## rate of is left without its building: a player takes it off the Board, or the rate is never made.
static func idle(s, order: Dictionary) -> bool:
	return (
		s.story.goals_done.has("orders_written")
		and order["verb"] == "pause"
		and RateData.asked(s.tech_tree.researched).has(order["item"])
	)


# --- Queued builds (fun-8): the bots use what a player can ---------------------------------------------------------


## True when the bot may put `type` down as a site now. Only from Ironfall on: in the first eras the stores are the research's (a bot
## that queued there ran the Stone Age in 31.7 min and Bronze Dawn in 19 to 20, against 15 and 17). Then: nothing else waits (one site
## at a time), it is no road, bridge or field, its price is short only of goods, and the stores hold half of every good in it.
static func may_queue(s, type: String) -> bool:
	if (
		not s.story.has_event(Data.IRONFALL_EVENT)
		or not s.town.sites.is_empty()
		or not s.town.unlocked(type)
		or Data.BUILDINGS[type]["kind"] in ["road", "bridge", "field"]
	):
		return false
	var price: Dictionary = s.town.price(type)
	if s.economy.can_afford(price):
		return false
	for id in price:
		if int(s.economy.inv.get(id, 0)) * 2 < int(price[id]):
			return false
	return true


## True when `type` may go at p: the town allows it, or, with `queue`, it is short of goods only (it waits as a site).
static func fits(s, type: String, p: Vector2i, queue: bool) -> bool:
	var err: String = s.town.placement_error(type, p)
	return err == "" or (queue and err == BuildQueue.SHORT)


## Place `type` at p: built now, or (queue) put down as a site with the hut's focus kept. True when either happened.
static func place(s, type: String, p: Vector2i, queue: bool, focus: String) -> bool:
	var before: int = s.town.sites.size()
	s.town.queues = queue
	var built: bool = s.place(type, p)
	s.town.queues = false
	if built:
		if focus != "":
			s.town.set_focus(s.town.building_at[p], focus)
		return true
	if s.town.sites.size() > before:
		s.town.sites[-1]["focus"] = focus
		return true
	return false
