extends RefCounted
## Queued builds (fun-7 call 7): on the player's map a building may be placed with the materials short. It stands as a site that takes the
## goods it lacks as they reach the stores (never more than its price) and rises, as a placed building does, the moment it is paid.
## Demolish on the site gives back what it holds. Roads, bridges and fields are never queued, and the bots and the old tests, which
## leave `town.queues` off, still meet a refusal. Static: `s` is the Sim; the sites are `s.town.sites`, saved with the town.
## A site is {type, pos, cost, paid, focus}; `cost` is the price when it was placed.

const Data = preload("res://scripts/data.gd")
const Codec = preload("res://scripts/save_codec.gd")

const MAX_SITES := 6  # sites waiting at once
const SHORT := "Not enough materials"  # what Buildings.placement_error says when goods are all that is missing
const TAKEN := "A queued %s is there"
const LOST := "The queued %s could not go up: %s"
const WAIT_NOTE := "Waits for goods · rises when paid"
const CANCEL := "Cancel the queued %s · goods back"


## Would the town queue `type` at p, given placement_error `err`: the player's map, only goods missing, room in the line.
static func would_queue(town, world, type: String, p: Vector2i, err: String) -> bool:
	if not town.queues or err != SHORT or town.sites.size() >= MAX_SITES or world.roads.has(p):
		return false
	return not Data.BUILDINGS[type]["kind"] in ["road", "bridge", "field"]


## Once a game second: every site takes what it lacks that the stores hold; one that is paid rises.
static func update(s) -> void:
	var town = s.town
	if town.sites.is_empty():
		return
	var ready: Array = []
	for site in town.sites:
		var paid: Dictionary = site["paid"]
		for id in site["cost"]:
			var take := mini(int(site["cost"][id]) - int(paid.get(id, 0)), int(s.economy.inv.get(id, 0)))
			if take > 0:
				s.economy.pay({id: take})
				paid[id] = int(paid.get(id, 0)) + take
		if lacking(site).is_empty():
			ready.append(site)
	for site in ready:
		_rise(s, site)


## The goods a site still lacks: {item: units}.
static func lacking(site: Dictionary) -> Dictionary:
	var out := {}
	for id in site["cost"]:
		var left: int = int(site["cost"][id]) - int(site["paid"].get(id, 0))
		if left > 0:
			out[id] = left
	return out


## A paid site goes up as the player's own placement. If the ground changed, the goods go back to the stores and it says why; if the
## price rose while it waited, it is queued again and takes the goods once more.
static func _rise(s, site: Dictionary) -> void:
	var town = s.town
	town.sites.erase(site)
	for id in site["paid"]:
		s.economy.give_back(id, int(site["paid"][id]))
	var type: String = site["type"]
	var why: String = town.placement_error(type, site["pos"])
	if why != "" and why != SHORT:
		s.events.append(LOST % [Data.BUILDINGS[type]["name"], why.to_lower()])
		return
	s.place(type, site["pos"], site["focus"])  # short again (the price rose): `town.queues` sends it back to the line


## The site at p, or {}.
static func site_at(town, p: Vector2i) -> Dictionary:
	for site in town.sites:
		if site["pos"] == p:
			return site
	return {}


## Take the site at p off the map and give back what it holds. Returns the building type it was, "" when none stood there.
static func cancel(s, p: Vector2i) -> String:
	var site := site_at(s.town, p)
	if site.is_empty():
		return ""
	s.town.sites.erase(site)
	for id in site["paid"]:
		s.economy.give_back(id, int(site["paid"][id]), "refund")
	s.events.append("Cancelled the queued %s" % Data.BUILDINGS[site["type"]]["name"])
	return site["type"]


static func to_list(sites: Array) -> Array:
	var out: Array = []
	for site in sites:
		var d := {"type": site["type"], "pos": Codec.vec(site["pos"]), "focus": site["focus"]}
		d["cost"] = Codec.int_dict(site["cost"])
		d["paid"] = Codec.int_dict(site["paid"])
		out.append(d)
	return out


static func from_list(saved: Array) -> Array:
	var out: Array = []
	for d in saved:
		if not Data.BUILDINGS.has(String(d["type"])):
			continue
		(
			out
			. append(
				{
					"type": String(d["type"]),
					"pos": Codec.to_vec(d["pos"]),
					"focus": String(d.get("focus", "")),
					"cost": Codec.int_dict(d["cost"]),
					"paid": Codec.int_dict(d["paid"]),
				}
			)
		)
	return out
