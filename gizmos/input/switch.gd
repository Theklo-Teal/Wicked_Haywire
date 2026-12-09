@tool
extends Electronics

static func toybox_included() -> bool:
	return true

var bitwidth : int = 1 :
	set(val):
		bitwidth = clamp(val, 1, 32)
		
		for i in range(bitwidth, $switches.get_child_count()):
			$switches.get_child(i).queue_free()
		for i in range(bitwidth):
			if i < $switches.get_child_count(): continue
			var swt : Control = preload("res://gizmo_parts/switch_form.tscn").instantiate()
			swt.custom_minimum_size = Vector2(_snap * 2, _snap)
			$switches.add_child(swt)
		
		set_grid_area(_snap * 3, _snap * bitwidth)
		update_layout()

func _on_rem_pressed() -> void:
	bitwidth -= 1
func _on_add_pressed() -> void:
	bitwidth += 1


var sock : BitOutput

func _ready() -> void:
	#TODO add `sockets`.
	#TODO add `description`
	#TODO set `options`
	#TODO set `dwell` and `delay`
	
	sock = sockets.keys()[0]

func _update_layout():
	match facing:
		FACE.EAST:
			pass
		FACE.WEST:
			pass
		FACE.SOUTH:
			pass
		FACE.NORTH:
			pass
		FACE.HORIZ:
			pass
		FACE.VERTI:
			pass


## This is always called when the network updates state.
func _sim_update(_network:FlowchartNetwork):
	var state : Array
	for i in range(bitwidth):
		var swt = $switches.get_child(i)
		state.append(swt.state)
	sock.write(state, "array")
