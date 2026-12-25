class_name ESNPBHGroundSlam
extends EnemyState

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

@export var cooldown : float = 5.0

var on_cooldown: bool = false


func enter() -> void:
	animation_player.play("ground_slam")
	blackboard.can_decide = false
	on_cooldown = true
	enemy.velocity = Vector2.ZERO
	enemy.affected_by_gravity = false
	
	var t: Tween = create_tween()
	t.set_ease(Tween.EASE_IN_OUT)
	t.set_trans(Tween.TRANS_EXPO)
	t.tween_property(enemy, "global_position", Vector2(0,0), 1.0)
	
	pass


func re_enter() -> void:
	# What happens if the state is called again?
	pass


func exit() -> void:
	blackboard.can_decide = true
	enemy.affected_by_gravity = true
	run_cooldown()
	pass


func physics_update( _delta : float ) -> void:
	# What physics do we need to influence while in this state?
	pass


func run_cooldown() -> void:
	await get_tree().create_timer( cooldown ).timeout
	on_cooldown = false
	pass















































#
