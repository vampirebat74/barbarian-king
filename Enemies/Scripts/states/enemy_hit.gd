class_name EnemyHit extends EnemyState

@export_category("AI")
@export var next_state : EnemyState
@export var hurt_box : HurtBox

var _damage_position : Vector2#The position of the attack
#var _direction : Vector2# for calculating push attacks

# What happens when we initialize this state?
func init() -> void:
	enemy.enemy_damaged.connect(_on_enemy_damaged)
	pass

## What happens when the enemy enters this state
func enter() -> void:
	pass

##What happens when an enemy exits this state?
func exit() -> void:
	pass

## What happens during _process update in this state?
func process( _delta : float ) -> EnemyState:
	return next_state

## What happens during _physics_process update in this state?
func physics( _delta : float ) -> EnemyState:
	return null

func _on_enemy_damaged( hurt_box ) -> void:
	_damage_position = hurt_box.global_position
	state_machine.change_state(self)
