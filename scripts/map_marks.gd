extends RefCounted
## Everything drawn on the map over the buildings that is a mark and not a building: the alert badges, the queued
## builds, then the sky's marks.
## One call from the map's draw (scripts/main.gd). All static; nothing here changes the game.

const Overlays = preload("res://scripts/overlays.gd")
const PlanMarks = preload("res://scripts/plan_marks.gd")
const SkyMarks = preload("res://scripts/sky_marks.gd")


static func draw(ci: CanvasItem, s, time: float) -> void:
	Overlays.alert_badges(ci, s)
	PlanMarks.draw(ci, s)
	SkyMarks.draw(ci, s, time)
