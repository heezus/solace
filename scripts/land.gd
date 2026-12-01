extends RefCounted
## The land that opens with each era: at Bronze Dawn the map doubles to the east (World.grow_east), and in Ironfall it grows
## south (World.grow_south) with the first of Coal Seams and Ironstone. The blocks that follow its size take the new land in.
## It happens on the tick after the tech is researched, so the moment of Bronze Dawn itself is still the stone age's last
## state. The new land starts fogged; what already stands by the old edge lifts a little of it.
## Static, and works on the Sim passed in, like Roads and Workers.

const Data = preload("res://scripts/data.gd")
const Ruins = preload("res://scripts/ruins.gd")

const SIDES := [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]
const ORE_ORDER := ["copper_hills", "tin_stream"]  # the order the player is pointed to them
const SITE_KEY := "skyreach"  # the pointer's target kind for the Skyreach's site


## Grow the map if Bronze Dawn is researched and it has not grown east yet, and if Coal Seams or Ironstone is researched and it
## has not grown south yet.
static func grow_if_due(s) -> void:
	if s.tech_tree.researched.has("bronze_dawn") and s.world.grow_east():
		s.fog.widen(s.world.width)
		Ruins.lay(s, Rect2i(s.world.width / 2, 0, s.world.width / 2, s.world.height))  # a Cataclysm's ruins in the new land
		_took_in(s, Data.LAND_GREW_EVENT)
	if Data.SOUTH_TECHS.any(func(t): return s.tech_tree.researched.has(t)) and s.world.grow_south():
		s.fog.lengthen(s.world.height)
		var old: int = s.world.height - Data.SOUTH_ROWS
		Ruins.lay(s, Rect2i(0, old, s.world.width, Data.SOUTH_ROWS))
		_took_in(s, Data.LAND_GREW_SOUTH_EVENT)


## The new land is in: the walking grid and the haulers' road grid are as big as the map, and what stands by the old edge lifts
## a little of the fog.
static func _took_in(s, event: String) -> void:
	s.pathing.build()
	s.town.road_rev += 1
	var more: int = Data.SCOUTING_SIGHT if s.tech_tree.researched.has("scouting") else 0
	for b in s.town.buildings:
		s.fog.reveal(b["pos"], Data.SIGHT_BUILDING + more)
	for p in s.world.roads:
		s.fog.reveal(p, Data.SIGHT_KITH + more)
	s.events.append(event)


## Every tile of `tile` (an ore) in the land that grew, in row order. Empty before the land has grown.
static func ore_tiles(s, tile: String) -> Array:
	var out: Array = []
	for y in s.world.height:
		for x in s.world.width:
			if s.world.tiles[y * s.world.width + x] == tile:
				out.append(Vector2i(x, y))
	return out


## Where to point the player: {"ore": the tile id, "tile": the ore tile nearest the Hearth still under fog}. The copper
## until any of it has been seen, then the tin until any of that has. {} when both have been seen (or the land has not
## grown yet).
static func ore_target(s) -> Dictionary:
	for ore in ORE_ORDER:
		var all := ore_tiles(s, ore)
		if all.is_empty():
			return {}
		if all.any(func(p): return s.fog.is_revealed(p)):
			continue
		var best: Vector2i = all[0]
		for p in all:
			if Vector2(p).distance_to(Vector2(s.world.camp_pos)) < Vector2(best).distance_to(Vector2(s.world.camp_pos)):
				best = p
		return {"ore": ore, "tile": best}
	return {}


## Where to point the player once the era of the sky has begun: {"ore": "skyreach", "tile": the site} from the moment a Signal Tower
## has found it until the tower stands on it, {} otherwise (the same pointer as the ore's; scripts/east_pointer.gd).
static func site_target(s) -> Dictionary:
	var site: Vector2i = s.skyreach.site_pos()
	if site.x < 0 or s.town.building_at.has(site) or not s.skyreach.is_on(s):
		return {}
	return {"ore": SITE_KEY, "tile": site}


## The tile to put in the middle of the view to look at the way to `target`: halfway between the easternmost thing built
## (a building or a road, the Hearth at least) and the target, so the end of the road and the new land are both in sight.
static func look_east_at(s, target: Vector2i) -> Vector2i:
	if target == s.skyreach.site_pos():
		return target  # the Skyreach's site: the view goes to it itself
	var front: int = s.world.camp_pos.x
	for b in s.town.buildings:
		front = maxi(front, b["pos"].x)
	for p in s.world.roads:
		front = maxi(front, p.x)
	return Vector2i(mini(front, target.x) + ((target.x - mini(front, target.x)) >> 1), target.y)
