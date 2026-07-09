extends CanvasLayer

var hearts: Array[HeartGUI] = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in $HFlowContainer.get_children():
		if child is HeartGUI:
			hearts.append(child)
			child.visible = false
		pass
	pass  # Replace with function body.


func update_hp(_hp: int, _max_hp: int) -> void:
	update_max_heart(_max_hp)
	for i in _max_hp:
		update_heart(i, _hp)
		pass
	pass


func update_heart(_idx: int, _hp: int) -> void:
	var _value: int = clampi(_hp - _idx * 2, 0, 2)
	hearts[_idx].value = _value
	pass


func update_max_heart(_max_hp: int) -> void:
	var _heart_cout: int = roundi(_max_hp * 0.5)
	for i in hearts.size():
		hearts[i].visible = true if i < _heart_cout else false

	pass
