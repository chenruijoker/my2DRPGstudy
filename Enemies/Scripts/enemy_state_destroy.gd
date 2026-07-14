class_name EnemyStateDestroy extends EnemyState

const PICKUP = preload("res://Items/item_pickup/item_pickup.tscn")

@export var anim_name: String = "destroy"
@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0

@export_category("Item Drops")
@export var drops: Array[DropData]

var _direction: Vector2
var damage_position: Vector2


func init() -> void:
	enemy.enemy_destroy.connect(_on_enemy_destroy)


func enter() -> void:
	enemy.is_invincible = true
	_direction = enemy.global_position.direction_to(enemy.player.global_position)
	enemy.set_direction(_direction)
	enemy.velocity = _direction * -knockback_speed
	enemy.update_animation(anim_name)
	enemy.animation_player.animation_finished.connect(_on_animation_finished)
	disable_hurt_box()  #死亡的时候禁用攻击
	drop_items()


func exit() -> void:
	pass


func process(_delta: float) -> EnemyState:
	enemy.velocity -= enemy.velocity * decelerate_speed * _delta
	return null


func physics(_delta: float) -> EnemyState:
	return null


func _on_enemy_destroy(hurt_box: HurtBox) -> void:
	damage_position = hurt_box.global_position
	state_machine.change_state(self)


func _on_animation_finished(_a: String) -> void:
	enemy.queue_free()
	pass


func disable_hurt_box() -> void:
	var hurt_box: HurtBox = enemy.get_node_or_null("HurtBox")
	if hurt_box:
		hurt_box.monitoring = false


func drop_items() -> void:
	if drops.size() < 1:
		return
	for i in drops:
		if i == null or i.item == null:
			continue
		var drop_count: int = i.get_drop_amount()
		for j in drop_count:
			var drop = PICKUP.instantiate() as ItemPickUp
			drop.item_data = i.item
			enemy.get_parent().call_deferred("add_child", drop)
			drop.global_position = enemy.global_position
			# 控制随机弧度（可以查查弧度和角度的数学关系）
			drop.velocity = enemy.velocity.rotated(randf_range(-1.5, 1.5)) * randf_range(0.9, 1.5)
