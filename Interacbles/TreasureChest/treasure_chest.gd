@tool
class_name TreasureChest extends Node

@export var item_data: ItemData:
	set = set_item_data
@export var quantity: int = 1:
	set = set_quantity

var is_open: bool = false
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $ItemSprite
@onready var interact_area: Area2D = $Area2D
@onready var label: Label = $ItemSprite/Label
@onready var is_open_data: PersistentDataHandler = $IsOpen


func _ready() -> void:
	update_label()
	update_texture()
	if Engine.is_editor_hint():
		return
	interact_area.area_entered.connect(_on_area_enterd)
	interact_area.area_exited.connect(_on_area_exited)
	is_open_data.data_loaded.connect(set_chest_state)
	set_chest_state()


func set_chest_state() -> void:
	is_open = is_open_data.value
	if is_open:
		animation_player.play("opened")
	else:
		animation_player.play("close")


func player_interact() -> void:
	if is_open:
		return
	is_open = true
	is_open_data.set_value()
	animation_player.play("open_chest")
	if item_data and quantity > 0:
		GlobalPlayerManage.INVENTORY_DATA.add_item(item_data, quantity)
	else:
		push_error("没有item:", name)


func _on_area_enterd(_a: Area2D) -> void:
	GlobalPlayerManage.interact_pressed.connect(player_interact)
	pass


func _on_area_exited(_a: Area2D) -> void:
	GlobalPlayerManage.interact_pressed.disconnect(player_interact)


func set_quantity(num: int) -> void:
	quantity = num
	update_label()


func set_item_data(val: ItemData) -> void:
	item_data = val
	update_texture()


func update_texture() -> void:
	if item_data and sprite_2d:
		sprite_2d.texture = item_data.textture


func update_label() -> void:
	if label:
		if quantity <= 1:
			label.text = ""
		else:
			label.text = "x" + str(quantity)
