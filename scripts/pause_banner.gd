extends Node
## "PAUSED: a card is waiting" (fun-8 call 3): while a card holds the clock, a red band under the top bar says so in capitals, so a page
## that is stopped never looks alive. The existing sticky toast stays; this is the line that cannot be missed. Attached by the flow layer
## on the UI layer; reads the map view's cards (era, moment, notice) and shows nothing when none is up.

const Ui = preload("res://scripts/ui.gd")

const TEXT := "PAUSED: a card is waiting"

var map: Node
var top_bar: Control
var band: ColorRect
var label: Label


static func attach(m: Node2D, ui: CanvasLayer, bar: Control) -> void:
	var node: Node = (load("res://scripts/pause_banner.gd") as GDScript).new()
	node.map = m
	node.top_bar = bar
	node.band = ColorRect.new()
	node.band.color = Color(0.55, 0.1, 0.1, 0.92)
	node.band.visible = false
	node.band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	node.label = Ui.label(TEXT, Ui.LABEL_TEXT)
	node.label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	node.label.add_theme_color_override("font_color", Color.WHITE)
	node.band.add_child(node.label)
	ui.add_child(node.band)
	ui.add_child(node)


## True while a card of the map view is up (the clock is stopped for it).
static func card_up(m: Node) -> bool:
	for card_name in ["era_card", "moment_card", "notice_card"]:
		var card = m.get(card_name)
		if card != null and card.visible:
			return true
	return false


func _process(_delta: float) -> void:
	var up := card_up(map)
	band.visible = up
	if up:
		band.position = Vector2(0, top_bar.size.y)
		band.size = Vector2(top_bar.size.x, label.size.y + 8)
		label.position = Vector2(12, 4)
