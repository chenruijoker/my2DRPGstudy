class_name HitBox extends Area2D

signal Damaged(damage: int)


func TakeDamage(damage: int) -> void:
	prints("TakeDamage:", damage)
	Damaged.emit(damage)
	pass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass  # Replace with function body.
