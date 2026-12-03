@tool
extends NetBase.Socket
class_name SocketButton

## A socket with Button-like behavior. To be honest, it's just because you can't
## use inner classes as @export var types.

var toggle : bool  ## Once pressed it stays pressed until clicked again.
var pressed : bool  ## Is in a pressed state.
var hover : bool  ## Mouse is over.

@export var show_state : bool = true :  ## The [code]pressed[/code] state affects visual appearance.
	set(val):
		show_state = val
		emit_changed()

func mouse_press():
	if toggle:
		pressed = not pressed
	else:
		pressed = true

func mouse_release():
	if not toggle: pressed = false
