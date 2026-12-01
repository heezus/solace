extends Node2D
## The sites of queued builds (scripts/build_queue.gd), drawn on the map: the building's sprite faint over an amber tile and a bar for
## how much of its price it holds. A child of the map view, so it is drawn in the map's own pixels. Attached by the flow layer, which
## also tells the town that this map lets a building wait for its goods (the bots and the headless runs never attach it).

const Data = preload("res://scripts/data.gd")
const Art = preload("res://scripts/art.gd")
const BuildQueue = preload("res://scripts/build_queue.gd")
const Overlays = preload("res://scripts/overlays.gd")
const Ui = preload("res://scripts/ui.gd")

const AMBER := Color("e9c46a")

var state
var _time := 0.0
var _drawn := false  # sites were on the map at the last redraw


static func attach(map: Node2D, s) -> void:
	s.town.queues = true
	var layer: Node2D = (load("res://scripts/queue_layer.gd") as GDScript).new()
	layer.state = s
	map.add_child(layer)


func _process(delta: float) -> void:
	var any: bool = not state.town.sites.is_empty()
	if any or _drawn:
		_time += delta
		_drawn = any
		queue_redraw()


func _draw() -> void:
	for site in state.town.sites:
		var r := Overlays.rect(site["pos"])
		var held := 0
		var price := 0
		for id in site["cost"]:
			price += int(site["cost"][id])
			held += int(site["paid"].get(id, 0))
		var share := float(held) / float(maxi(price, 1))
		draw_rect(r.grow(-2), Color(AMBER, 0.28 + 0.1 * sin(_time * 3.0)))
		var tex := Art.building_sprite(site["type"])
		if tex != null:
			draw_texture_rect(tex, r.grow(-3), false, Color(1, 1, 1, 0.45))
		draw_rect(r.grow(-2), AMBER, false, 2.0)
		var bar := Rect2(r.position + Vector2(4, r.size.y - 9), Vector2(r.size.x - 8, 5))
		draw_rect(bar, Color(Overlays.OUTLINE, 0.8))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * share, bar.size.y)), AMBER)
