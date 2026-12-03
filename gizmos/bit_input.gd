@tool
extends SocketButton
class_name BitInput

enum {
	NONE,
	PULL_DN,
	PULL_UP
}

@export_enum("None","Pull Down", "Pull Up") var modifier : int

func _init() -> void:
	super()
	toggle = true
	port_class = &"BitPort"
	accepted_port = [&"BitPort"]

func draw(chart:Flowchart, canvas:Control, where:Vector2):
	if chart == null: super(chart, canvas, where); return
	var color = Color.DARK_GRAY
	@warning_ignore("incompatible_ternary")
	var hover_offset = chart._via_hole if hover else 0
	var thick = chart._joint_rad - chart._via_hole + hover_offset
	var radius = chart._joint_rad + hover_offset - thick / 2.0
	
	var polyline := [
		where + Vector2(0, -radius),
		where + Vector2(radius, 0),
		where + Vector2(0, radius),
		where + Vector2(-radius, 0),
	]
	if pressed and show_state:
		canvas.draw_colored_polygon(polyline, color)
	else:
		#polyline = Geometry2D.offset_polyline(polyline, radius,Geometry2D.JOIN_SQUARE)
		canvas.draw_polyline(polyline + [polyline[0]], color, thick)

#func _read(pack:BitData):
	#var mask = Electronics.msb_bit_mask(pack.data)
	#if pressed:
		#pack.data = Electronics.invert_max(pack.data, mask )
	#match modifier:
		#PULL_UP:
			#pack.up = mask
		#PULL_DN:
			#pack.down = mask
	#return pack
