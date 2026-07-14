@tool
class_name ItemPickUp extends CharacterBody2D
@export var item_data: ItemData:
	set = set_item_data

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D


func _ready() -> void:
	update_texture()
	area_2d.body_entered.connect(_on_body_enter)
	#当前脚本运行在编辑器编辑界面（还没点运行游戏）
	if Engine.is_editor_hint():
		return


func _physics_process(delta: float) -> void:
	var collision_info = move_and_collide(delta * velocity)
	if collision_info:
		# 获得相反的速度动量
		velocity = velocity.bounce(collision_info.get_normal())
	velocity -= velocity * delta * 4


func item_pickup() -> void:
	# 其实也可以人工书写信号的connect 和 disconnect
	area_2d.body_entered.disconnect(_on_body_enter)
	audio_stream_player_2d.play()
	visible = false
	await audio_stream_player_2d.finished
	queue_free()


func set_item_data(value: ItemData) -> void:
	item_data = value
	update_texture()
	pass


func update_texture() -> void:
	if item_data and sprite_2d:
		sprite_2d.texture = item_data.textture


func _on_body_enter(b: Node2D) -> void:
	if b is Player:
		if item_data:
			if GlobalPlayerManage.INVENTORY_DATA.add_item(item_data) == true:
				item_pickup()

	pass  # Replace with function body.
