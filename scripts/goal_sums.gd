extends RefCounted
## "At this rate" on a goal that needs goods (Step 9C-1): "Brick 34/90. At this rate: 4 min. One more Kiln: 2.5 min." The good that holds
## the goal longest is the one told. The rate is the top bar's net (made less used, over its window); "one more" adds a maker of the good
## at what a maker of its type makes now (or at its nominal rate when none stands), and counts it only when the good it eats can keep
## up: else the line names the input ("One more Kiln won't help: Clay is short."). Pure functions of the game state; changes nothing.

const BuildQueue = preload("res://scripts/build_queue.gd")
const Data = preload("res://scripts/data.gd")
const FlowView = preload("res://scripts/flow_view.gd")
const Needs = preload("res://scripts/needs.gd")
const RateData = preload("res://scripts/rate_data.gd")
const RateGate = preload("res://scripts/rate_gate.gd")

const WAIT_PHRASE := {
	"hands": "the %ss have no free Kith",
	"haulers": "the %ss wait for a hauler",
	"road": "the %ss have no road",
	"power": "the %ss have no power",
	"light": "the %ss stand in the dark",
}
const QUEUE_WAITING := "%s waiting: %s %d of %d, %s."
const NOT_RISING := "not rising"
const MIN_RATE := 0.05  # goods a minute below which a good is not rising
const KEEPS_UP := 0.5  # the share of a new maker's inputs that must be coming in for it to count


## The goods goal `g` asks for and the stock lacks: {item: still needed}, from its price now.
static func short(s, g: Dictionary) -> Dictionary:
	var cost := {}
	if g.has("tech"):
		cost = s.tech_tree.cost_of(g["tech"])
	elif g.has("building") and Data.BUILDINGS.has(g["building"]):
		cost = s.town.price(g["building"])
	var out := {}
	for id in cost:
		var lacks: int = int(cost[id]) - int(s.economy.inv.get(id, 0))
		if lacks > 0:
			out[id] = lacks
	return out


## The sum line for goal `g`, "" when it needs no goods or every one is in the stockpile.
static func line(s, g: Dictionary) -> String:
	var queued := queue_line(s)  # a build waiting for goods is told first; the goal's own building waiting says it all
	if queued != "" and g.get("building", "") == s.town.sites[0]["type"]:
		return queued
	var text := _goal_line(s, g)
	return text if queued == "" else (queued if text == "" else queued + "\n" + text)


static func _goal_line(s, g: Dictionary) -> String:
	var rate: String = RateGate.line(s, g["tech"]) if g.has("tech") and RateData.is_gate(g["tech"]) else ""  # a gate asks a rate first
	if rate != "":
		var pile := _pile_line(s, g)
		return rate if pile == "" else rate + " " + pile
	return _pile_line(s, g)


## The goal panel's line for what waits to be built ("" when nothing does), the good that takes longest to arrive told:
## "Bloomery waiting: Clay 39 of 70, about 3 min. One more hut: 2 min."
static func queue_line(s) -> String:
	var sites: Array = s.town.sites
	if sites.is_empty():
		return ""
	var site: Dictionary = sites[0]
	var left := BuildQueue.lacking(site)
	if left.is_empty():
		return ""
	var item := _slowest(s, left)
	var net := _net(s, item)
	var when := NOT_RISING if net < MIN_RATE else "about " + minutes(float(left[item]) / net)
	var name: String = Data.BUILDINGS[site["type"]]["name"]
	var text := (
		QUEUE_WAITING % [name, Data.ITEMS[item]["name"], int(site["paid"].get(item, 0)), int(site["cost"][item]), when]
	)
	text += _more(s, item, net, int(left[item]))
	if sites.size() > 1:
		text += " (%d more waiting.)" % (sites.size() - 1)
	return text


## The pile part of the sum line ("" when every good is in the stockpile).
static func _pile_line(s, g: Dictionary) -> String:
	var lacking := short(s, g)
	if lacking.is_empty():
		return ""
	var item := _slowest(s, lacking)
	var need: int = int(s.economy.inv.get(item, 0)) + int(lacking[item])
	var name: String = Data.ITEMS[item]["name"]
	var net := _net(s, item)
	var text := "%s %d/%d." % [name, int(s.economy.inv.get(item, 0)), need]
	if net < MIN_RATE:
		return text + " At this rate: it is not rising." + _more(s, item, net, lacking[item])
	return text + " At this rate: %s." % minutes(float(lacking[item]) / net) + _more(s, item, net, lacking[item])


## The good of `lacking` that takes longest to arrive (one that is not rising takes forever).
static func _slowest(s, lacking: Dictionary) -> String:
	var best := ""
	var best_t := -1.0
	for id in lacking:
		var net := _net(s, id)
		var t := INF if net < MIN_RATE else float(lacking[id]) / net
		if t > best_t:
			best = id
			best_t = t
	return best


static func _net(s, item: String) -> float:
	return float(s.economy.flows.rate(item)) * 60.0


## " One more Kiln: 2.5 min." or " One more Kiln won't help: Clay is short." ("" when no maker of the good can be added).
static func _more(s, item: String, net: float, lacks: int) -> String:
	var type := _maker_type(s, item)
	if type == "":
		return ""
	var def: Dictionary = Data.BUILDINGS[type]
	var name: String = "hut" if def["kind"] == "gatherer" else String(def["name"])
	var added := FlowView.added_rate(s, type, item)
	if added <= 0.0:
		return ""
	var waiting := _waiting(s, item, type)
	if waiting != "":
		return " One more %s won't help: %s." % [name, waiting]
	if s.people.idle_now < 1:
		return " One more %s won't help: no free Kith to work it." % name
	if def["kind"] == "processor":
		var short_of := _input_short(s, def, item, added)
		if short_of != "":
			return " One more %s won't help: %s is short." % [name, Data.ITEMS[short_of]["name"]]
	var total := maxf(net, 0.0) + added
	return " One more %s: %s." % [name, minutes(float(lacks) / total)]


## What the makers of `item` of `type` that stand wait on, read from their real wait state ("Clay is short", "the Kilns have no road",
## "the Kilns wait for a hauler"), "" when none waits (a maker that waits does not need another of itself).
static func _waiting(s, item: String, type: String) -> String:
	for b in FlowView.built_makers(s, item):
		if b["type"] != type:
			continue
		var why := FlowView.cause(s, b)
		var code: String = why["code"]
		if code == "working" or code == "resting" or code == "paused":
			continue
		if code == "input":
			return "%s is short" % Data.ITEMS[why["input"]]["name"]
		return WAIT_PHRASE.get(code, "the %ss are waiting") % Data.BUILDINGS[type]["name"]
	return ""


## The first maker type of `item` that can be built now (open), "" when none can.
static func _maker_type(s, item: String) -> String:
	if not Needs.makers_of(item).is_empty():
		for type in Needs.makers_of(item):
			if s.town.unlocked(type):
				return type
		return ""
	if s.town.unlocked("gatherers_hut") and _gathered(item):
		return "gatherers_hut"
	return ""


static func _gathered(item: String) -> bool:
	for t in Data.TILES:
		if Data.TILES[t]["yields"] == item:
			return true
	return false


## The input of a processor that could not keep up with one more of it making `added` a minute: its id, "" when they all can.
static func _input_short(s, def: Dictionary, item: String, added: float) -> String:
	var worst := ""
	var worst_cover := 1.0
	for id in def.get("in", {}):
		var ratio: float = float(def["in"][id]) / float(def["out"][item])
		var needed := added * ratio
		if float(FlowView.stock_of(s, id)) >= needed:
			continue  # the stores hold a minute of it and more: it is not what is short
		var coming := maxf(_net(s, id), 0.0)
		var cover := coming / needed if needed > 0.0 else 1.0
		if cover < KEEPS_UP and cover < worst_cover:
			worst = id
			worst_cover = cover
	return worst


## 4 minutes: "4 min", "2.5 min", "40 s".
static func minutes(t: float) -> String:
	if t < 1.0:
		return "%d s" % maxi(roundi(t * 60.0), 1)
	if t >= 10.0:
		return "%d min" % roundi(t)
	var shown := snappedf(t, 0.5)
	return ("%d min" % int(shown)) if is_equal_approx(shown, floorf(shown)) else "%.1f min" % shown
