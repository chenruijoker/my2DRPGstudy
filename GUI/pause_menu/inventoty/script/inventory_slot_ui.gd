class_name InventorySlotUI extends Button

var slot_data: SlotData:
	set = set_slot_data

@onready var texture_rect: TextureRect = $TextureRect
@onready var label: Label = $Label


func _ready() -> void:
	texture_rect.texture = null
	label.text = ""


func set_slot_data(value: SlotData) -> void:
	slot_data = value
	if value == null:
		return
	texture_rect.texture = slot_data.item_data.textture
	if slot_data.quantity < 2:
		label.text = ""
	else:
		label.text = str(slot_data.quantity)


func _on_focus_entered() -> void:
	if slot_data != null:
		if slot_data.item_data != null:
			PauseMenu.update_item_desc(slot_data.item_data.description)


func _on_focus_exited() -> void:
	PauseMenu.update_item_desc("")


func _on_item_pressed() -> void:
	if slot_data:
		if slot_data.item_data:
			var was_used = slot_data.item_data.use()
			if was_used == false:
				return
			slot_data.quantity -= 1
			label.text = str(slot_data.quantity)
