@tool
extends SocketButton
class_name BitOutput

## The pressed state indicates the values written to the port are inverted.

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
	var sqr_wid = radius * 1.4142  # (Square-root of 2)
	canvas.draw_rect(Rect2(-Vector2(0.5, 0.5) * sqr_wid + where, Vector2.ONE * sqr_wid), color, pressed and show_state, thick)

func _write(pack:BitData):
	var mask = Electronics.msb_bit_mask(pack.drvn)
	if pressed:
		pack.data = Electronics.invert_max(pack.data, mask)
	return pack
