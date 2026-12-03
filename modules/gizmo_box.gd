extends Control

signal gizmo_grabbed(gizmo:PackedScene)

const GIZMO_DIR = "res://gizmos"

var gizmo_pallet : Dictionary
var gizmo_group := ButtonGroup.new()

func _ready() -> void:
	gizmo_group.allow_unpress = true
	gizmo_group.pressed.connect(_on_gizmo_pressed)
	
	var dirac = DirAccess.open(GIZMO_DIR)
	for categ in dirac.get_directories():
		# Generate buttons on the sidebar menu
		var button := Button.new()
		button.text = categ.get_file()
		%Categories.add_child(button)
		
		# Generate header buttons in the pallet area
		var box := VBoxContainer.new()
		var gizmo_box := VFlowContainer.new()
		var header = Button.new()
		header.text = categ.get_file()
		gizmo_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
		box.add_child(header)
		box.add_child(gizmo_box)
		%Pallet.add_child(box)
		box.hide()
		
		button.pressed.connect(_on_header_pressed.bind(button, box))
		header.pressed.connect(_on_header_pressed.bind(box, button))
		
		# Establish available gizmos
		for gizmo in DirAccess.get_files_at(GIZMO_DIR.path_join(categ)):
			if gizmo.get_extension() != "tscn": continue
			
			var gizmo_path = GIZMO_DIR.path_join(categ).path_join(gizmo)
			gizmo_pallet[gizmo.get_basename()] = load(gizmo_path)
			
			# Generate buttons for the pallet.
			if gizmo.begins_with("_"): continue
			var gizmo_butt := Button.new()
			gizmo_butt.toggle_mode = true
			gizmo_butt.button_group = gizmo_group
			gizmo_butt.name = gizmo.get_basename()
			gizmo_butt.flat = true
			gizmo_butt.text = tr(gizmo.get_basename().to_upper())
			gizmo_box.add_child(gizmo_butt)

var most_folded := true

func _on_folding_pressed() -> void:
		for each in %Categories.get_children():
			each.visible = not most_folded
		for each in %Pallet.get_children():
			each.visible = most_folded
		
		most_folded = not most_folded
		%Folding.text = tr("UNFOLD_ALL") if most_folded else tr("FOLD_ALL")

func _on_header_pressed(hiding, showing):
	hiding.hide()
	showing.show()
	var folded := 0
	var count := 0
	for head in %Categories.get_children():
		count += 1
		if head.visible:
			folded += 1
	count = floori(count/2.0)
	if folded > count:
		%Folding.text = tr("UNFOLD_ALL")
		most_folded = true
	else:
		%Folding.text = tr("FOLD_ALL")
		most_folded = false

func _on_gizmo_pressed(gizmo):
	if gizmo_group.get_pressed_button() == null:
		gizmo_grabbed.emit(null)
	else:
		gizmo_grabbed.emit(gizmo_pallet[gizmo.name])

func get_active_gizmo() -> PackedScene:
	var gizmo = gizmo_group.get_pressed_button()
	if gizmo == null: return null
	return gizmo_pallet.get(gizmo.name)
