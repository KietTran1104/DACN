class_name InventoryData extends  Resource
@export var slot : Array[SlotData]
func _init() -> void:
	connect_slots()
	pass
func add_item(item  : ItemData ,count : int = 1) -> bool :
	for s in slot: 
		if s :
			if s.item_data == item :
				s.quantity += count
				return true
	
	for i in slot.size():
		if slot[i ] == null:
			var new = SlotData.new()
			new.item_data = item
			new.quantity = count
			slot[i ] = new 
			new.changed.connect(slot_changed)
			return true
			
	print("Túi đồ đầy rồi đừng nhét nữa ")
	return false
func connect_slots() ->void:
	for s in slot:
		if s:
			s.changed.connect(slot_changed)
func slot_changed()->void:
	for  s in slot:
		if s:
			if s.quantity < 1:
				s.changed.disconnect( slot_changed)
				var index = slot.find( s)
				slot[ index]=null
				emit_changed()
	pass
