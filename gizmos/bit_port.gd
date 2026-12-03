extends NetBase.Port
class_name BitPort

static func get_protocol_name() -> Variant:
	return &"BitData"
static func get_protocol() -> Variant:
	return BitData

#static func default_link():
	#return &"BitCable"

static func default_value() -> Variant:
	return BitData.new(0)

func _init() -> void:
	value = default_value()

func _integrate(_network:FlowchartNetwork, ...aggregate):
	value.up = 0
	value.down = 0
	for entry : BitData in aggregate:
		value.drvn |= entry.drvn
		value.data = entry.data
		value.up |= entry.up
		value.down |= entry.down
	return value.data
