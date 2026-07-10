class_name InventoryUI extends Control

const INVENTORY_SLOT = preload("res://GUI/pause_menu/inventoty/inventory_slot.tscn")

var focus_idx: int = 0
# 这个地方可以改改，变成纯代码而不是资源去管理item项目
@export var data: InventoryData
@onready var pause_menu: CanvasLayer = $"../../.."


# 说实话，真的可以考虑用自己的办法去设计装备物品栏目的功能了
#其实是不是可以甚至省略player_inventory.tres这个资源写得更加直白一些？
func _ready() -> void:
	clear_inventory()
	data.changed.connect(on_inventory_changed)


func clear_inventory() -> void:
	for c in get_children():
		c.queue_free()


func update_inventory(i: int = 0) -> void:
	for s in data.slots:
		var new_slot = INVENTORY_SLOT.instantiate()
		add_child(new_slot)
		new_slot.slot_data = s
		new_slot.focus_entered.connect(item_focus)
	await get_tree().process_frame
	get_child(i).grab_focus()


func item_focus() -> void:
	for i in get_child_count():
		if get_child(i).has_focus():
			focus_idx = i
			return


func on_inventory_changed() -> void:
	clear_inventory()
	update_inventory(focus_idx)
