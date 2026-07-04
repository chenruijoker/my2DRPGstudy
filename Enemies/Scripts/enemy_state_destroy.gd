class_name EnemyStateDestroy extends EnemyState

@export var anim_name: String = "destroy"
@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0
var _direction: Vector2


func init() -> void:
	print("进入死亡0")
	enemy.enemy_destroy.connect(_on_enemy_destroy)


func enter() -> void:
	enemy.is_invincible = true
	_direction = enemy.global_position.direction_to(enemy.player.global_position)
	enemy.set_direction(_direction)
	enemy.velocity = _direction * -knockback_speed
	enemy.update_animation(anim_name)
	enemy.animation_player.animation_finished.connect(_on_animation_finished)


func exit() -> void:
	pass


func process(_delta: float) -> EnemyState:
	enemy.velocity -= enemy.velocity * decelerate_speed * _delta
	return null


func physics(_delta: float) -> EnemyState:
	return null


func _on_enemy_destroy() -> void:
	state_machine.change_state(self)


func _on_animation_finished(_a: String) -> void:
	enemy.queue_free()
	pass
