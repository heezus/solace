extends RefCounted
## The queued builds on the map (scripts/queued_build.gd): each plan's building as a faint gold ghost on its tile with its place in the
## queue. Plans from laid blueprints show the same way. All static, over a CanvasItem; nothing here changes the game.

const Art = preload("res://scripts/art.gd")
const Data = preload("res://scripts/data.gd")
const Overlays = preload("res://scripts/overlays.gd")
const Ui = preload("res://scripts/ui.gd")

const GHOST := Color(0.96, 0.9, 0.65, 0.22)
const FRAME := Color(0.96, 0.9, 0.65, 0.8)
const TAG := Color(0.2, 0.17, 0.1, 0.85)


static func draw(ci: CanvasItem, s) -> void:
	var n := 0
	for q in s.carry.plans:
		n += 1
		var p := Vector2i(int(q["x"]), int(q["y"]))
		var r := Overlays.rect(p)
		ci.draw_rect(r.grow(-2), GHOST)
		var tex := Art.building_sprite(q["t"])
		if tex != null and Data.BUILDINGS[q["t"]]["kind"] not in ["road", "field"]:
			ci.draw_texture_rect(tex, r.grow(-3), false, Color(1, 1, 1, 0.45))
		ci.draw_rect(r.grow(-2), FRAME, false, 2.0)
		Art.pill(ci, Vector2(r.get_center().x, r.position.y - 2.0 * Art.ui_k), str(n), TAG, Ui.TEXT, 12)
