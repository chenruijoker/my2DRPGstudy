class_name StateStun extends State

@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0
@export var invincible_duration: float = 1.0
@onready var idle: StateIdle = $"../Idle"

var hurt_box: HurtBox
var direction: Vector2

var next_state: State = null


func init() -> void:
	player.player_damage.connect(on_player_damaged)


func Exit() -> void:
	next_state = null
	player.animation_player.animation_finished.disconnect(finish_stun)


func Enter() -> void:
	player.animation_player.animation_finished.connect(finish_stun)
	direction = player.global_position.direction_to(hurt_box.global_position)
	player.velocity = direction * -knockback_speed
	player.SetDirection()
	player.UpdateAnimation("stun")
	player.set_invincible(invincible_duration)
	player.effect_animation.play("damaged")


func Process(_delta: float) -> State:
	player.velocity -= player.velocity * decelerate_speed * _delta
	return next_state


func Physics(_delta: float) -> State:
	return null


func HandleInput(_event: InputEvent) -> State:
	return null


func on_player_damaged(_hurt_box: HurtBox) -> void:
	hurt_box = _hurt_box
	state_machine.ChangeState(self)
	pass


func finish_stun(_a: String) -> void:
	next_state = idle
