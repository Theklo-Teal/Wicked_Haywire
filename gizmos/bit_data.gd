extends RefCounted
class_name BitData

## The definition of the protocol for Ports managing binary digital signals.

#TODO use `Network.jiffy_noise` instead of `randi_range()`

var data : int = 0 
var drvn : int = 1  ## Bits that are driven by [code]data[/code]. Other bits are in Hi-Z state get electrical noise.
var up : int = 0
var down : int = 0


## Select which bits will be driven, or not Hi-Z.
func _init(driven:int=1):
	drvn = driven

## Returns a new BitData with copied contents of this one. Optionally only
## copy desired bits selected by the [code]mask[/code].[br]
## If [code]mask[/code] is zero, it copies all the bits.[br]
## Shift allows offsetting all bits if necessary. It shifts towards least significant.
## The [code]width[/code] of the duplicate will be that of the mask after the shift.
func duplicate(mask:int=0, shift:int=0):
	if mask == 0:
		mask = Electronics.msb_bit_mask(drvn)
	
	var dupl = BitData.new(Electronics.msb_bit_mask(mask >> shift))
	dupl.data = (data & mask) >> shift
	dupl.drvn = (drvn & mask) >> shift
	dupl.up = (up & mask) >> shift
	dupl.down = (down & mask) >> shift
	return dupl

func to_int() -> int:
	return Electronics.set_bits(randi(), data, drvn)


#region Read/Write Filters
#NOTE `Read` filters assume the data in this BitData is valid and will return
# A values of a required datatype according to that data.

## Returns the bool state of the given bit.
func read_bool(digit:int=0) -> bool:
	return ((to_int() >> digit) & 1) > 0

func read_int() -> int:
	return to_int()

## Returns the bool state of all bits.
func read_array(start := 0, stop := 1) -> Array[bool]:
	var arr : Array[bool]
	var val = to_int()
	for i in range(start, stop + 1):
		var bit = (val >> i) & 1
		arr.append(bool(bit))
	return arr
	
#NOTE `Write` filter are intended to update this BitData's data, according to
# values in other formats that were given.

func write_bool(val:bool, digit:int=0):
	drvn |= 1 << digit
	if val:
		data |= 1 << digit
	else:
		data &= drvn ^ (1 << digit)

func write_int(val:int, driven:int=-1):
	if driven < 0:
		driven = Electronics.msb_bit_mask(val)
	data = val
	drvn = driven

func write_array(bools:Array, digit_from:int=0):
	var driven : int = 0
	var bits : int = 0
	for i in range(bools.size()):
		bits |= int(bools[i]) << i
		driven |= 1 << i
	drvn = driven << digit_from
	data = bits << digit_from


#endregion
