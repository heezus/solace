extends PanelContainer
## The right-hand panel: the Goals checklist on top and, under "Info", the one home for details: the selected
## building's card (scripts/building_panel.gd, with an x to close it) above whatever the mouse is over.
## Nothing floats over the map, and a building's details are never shown twice.

signal fold_pressed  # the Fold button: the panel goes away (scripts/hud_fold.gd)

const Data = preload("res://scripts/data.gd")
const Sim = preload("res://scripts/sim.gd")
const Ui = preload("res://scripts/ui.gd")
const BuildingPanel = preload("res://scripts/building_panel.gd")
const Chores = preload("res://scripts/chores.gd")
const GoalSums = preload("res://scripts/goal_sums.gd")
const Hearthfire = preload("res://scripts/hearthfire.gd")
const SkyView = preload("res://scripts/sky_view.gd")

const GOAL_COLOR: Color = Ui.HIGHLIGHT
const GOALS_SHOWN := 2

var goal_header: Label
var goal_labels: Array = []
var fire_label: Label  # the Hearthfire's tier, one dim line under the goals
var info_scroll: ScrollContainer
var info_label: Label
var building_panel: BuildingPanel
var sky_view: SkyView  # the Wanderer's window, shown once Sky Watch has named it
var wrap_width := 260.0


## The panel runs from the top bar to the bottom bar with one 3 px `ui-line` rule against the map.
static func _style() -> StyleBoxFlat:
	var s := Ui.bar_style(Ui.PANEL, true)
	s.border_width_bottom = 0
	s.border_width_left = 0
	s.set_content_margin_all(12)
	return s


func setup(game: Sim, width: float) -> void:
	wrap_width = width - 30.0
	add_theme_stylebox_override("panel", _style())
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	add_child(v)
	var head := HBoxContainer.new()
	v.add_child(head)
	goal_header = Ui.label("Goals", 18)
	goal_header.mouse_filter = Control.MOUSE_FILTER_STOP
	goal_header.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(goal_header)
	var fold := Ui.button("Fold ▸")
	fold.tooltip_text = "Put this panel away for a bigger map (G brings it back)"
	fold.pressed.connect(func(): fold_pressed.emit())
	head.add_child(fold)
	for i in GOALS_SHOWN:
		var g := Ui.label("", 14)
		g.autowrap_mode = TextServer.AUTOWRAP_WORD
		g.custom_minimum_size = Vector2(wrap_width, 0)
		if i == 0:
			var current := PanelContainer.new()
			var style := Ui.panel_style(Ui.CARD, 6)
			style.border_color = Ui.HIGHLIGHT
			style.border_width_left = 0
			style.border_width_top = 0
			style.border_width_right = 0
			style.border_width_bottom = 0
			current.add_theme_stylebox_override("panel", style)
			g.custom_minimum_size.x = wrap_width - 12.0
			current.add_child(g)
			v.add_child(current)
		else:
			v.add_child(g)
		goal_labels.append(g)
	fire_label = Ui.label("", 13)
	fire_label.add_theme_color_override("font_color", Ui.TEXT_DIM)
	fire_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	fire_label.custom_minimum_size = Vector2(wrap_width, 0)
	fire_label.tooltip_text = "The Hearth burns what the stores would spill over their cap. Each tier is +3% work speed."
	fire_label.mouse_filter = Control.MOUSE_FILTER_STOP
	v.add_child(fire_label)
	sky_view = SkyView.new()
	v.add_child(sky_view)
	sky_view.setup(game, wrap_width)
	v.add_child(HSeparator.new())
	v.add_child(Ui.label("Info", 18))
	# The selected building's card, then the text under the mouse. Both clip to the panel, never past its bottom edge.
	info_scroll = ScrollContainer.new()
	info_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	info_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	info_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	v.add_child(info_scroll)
	var inner := VBoxContainer.new()
	inner.add_theme_constant_override("separation", 8)
	inner.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info_scroll.add_child(inner)
	building_panel = BuildingPanel.new()
	inner.add_child(building_panel)
	building_panel.setup(game)
	# Collect and Pause sit under the scrolling area, so a tall card never pushes them off the panel.
	var buttons: Control = building_panel.parts["buttons"]
	buttons.get_parent().remove_child(buttons)
	v.add_child(buttons)
	buttons.visible = building_panel.visible
	info_label = Ui.label("", 14)
	info_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	info_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info_label.custom_minimum_size = Vector2(60, 0)
	inner.add_child(info_label)


## The checklist: only the current goal (in gold) and the one after it (dim). The done ones are behind the count in the
## header ("Goals 9/22", or "Dawn goals 3/9" in the second era; hover it to list them), so a long goal never pushes the
## current one down. Both lines stay up while a building's card is open (the card scrolls), so the list never changes
## height as cards come and go.
func refresh_goals(s: Sim) -> void:
	var list := s.story.goal_list()
	var cur := s.story.current_goal()
	var total := list.size()
	var header := Data.GOALS_HEADER_ERA4 if list == Data.GOALS_ERA4 else Data.GOALS_HEADER
	header = Data.GOALS_HEADER_ERA2 if list == Data.GOALS_ERA2 else header
	header = Data.GOALS_HEADER_ERA3 if list == Data.GOALS_ERA3 else header
	header = Data.GOALS_HEADER_ERA5 if list == Data.GOALS_ERA5 else header
	goal_header.text = header % [s.story.done_count(), total]
	var done: Array = []
	for g in list:
		if s.story.goals_done.has(g["id"]):
			done.append("Done: " + s.story.goal_text(g, s))
	goal_header.tooltip_text = "\n".join(done)
	fire_label.text = Hearthfire.text(s)
	for i in goal_labels.size():
		var gi := cur + i
		var l: Label = goal_labels[i]
		l.visible = gi < total
		if not l.visible:
			continue
		l.text = ("> " if i == 0 else "  ") + s.story.goal_text(list[gi], s)
		var chore: String = Chores.note(s) if i == 0 else ""
		# In the Stone Age the machine for the chore comes first under the goal: it is the line that ends the chore
		var chore_first: bool = list == Data.GOALS
		l.text += "\n" + chore if chore != "" and chore_first else ""
		var gate: String = s.story.gate_note(s, list[gi]) if i == 0 else ""
		l.text += "\n" + gate if gate != "" else ""
		var sum: String = GoalSums.line(s, list[gi]) if i == 0 else ""
		l.text += "\n" + sum if sum != "" else ""
		l.text += "\n" + chore if chore != "" and not chore_first else ""
		l.add_theme_color_override("font_color", GOAL_COLOR if i == 0 else Ui.TEXT_DIM)
	if cur >= total:
		goal_labels[0].visible = true
		goal_labels[0].text = Data.GOALS_ALL_DONE
		var star_fell: bool = s.story.events.has("star_falling")
		goal_labels[1].visible = star_fell
		var closing := Data.GOALS_STAR_CLOSING
		if list == Data.GOALS_ERA4:
			closing = Data.GOALS_IRONFALL_CLOSING
		elif list == Data.GOALS_ERA3:
			closing = Data.GOALS_STARFALL_CLOSING
		elif list == Data.GOALS_ERA5:
			closing = Data.GOALS_LIVEWIRE_CLOSING
		goal_labels[1].text = "  " + closing
		goal_labels[1].add_theme_color_override("font_color", Ui.TEXT_DIM)


## Show `text` under the card; a card that doesn't fit scrolls (the bar only shows when it must).
func show_info(text: String) -> void:
	info_label.text = text
	info_label.visible = text != ""
	info_scroll.vertical_scroll_mode = (
		ScrollContainer.SCROLL_MODE_AUTO if building_panel.visible else ScrollContainer.SCROLL_MODE_SHOW_NEVER
	)
