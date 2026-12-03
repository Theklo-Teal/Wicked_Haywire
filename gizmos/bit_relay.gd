@tool
extends SocketButton
class_name BitRelay

func _init() -> void:
	super()
	port_class = &"BitPort"
	accepted_port = [&"BitPort"]
