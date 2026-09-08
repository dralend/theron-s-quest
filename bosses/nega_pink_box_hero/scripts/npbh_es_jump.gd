class_name ESNPBHJumpState
extends EnemyState


@export var jump_strength: float = 300.0
@export var move_speed: float = 200

var dir: float = 1.0



func enter() -> void:
	dir = 1.0
	if enemy.sprite.flip_h == true:
		dir = -1.0
		enemy.velocity.y = -jump_strength
	pass


func re_enter() -> void:
	# What happens if the state is called again?
	pass


func exit() -> void:
	# What do we need to clean up when exiting this state?
	pass


func physics_update( _delta : float ) -> void:
	
	enemy.velocity.x = dir * move_speed
	pass
