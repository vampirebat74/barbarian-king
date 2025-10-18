class_name EnemyStateDestroy extends EnemyState

@onready var wander: EnemyWander = $"../wander"
@export var anim_name : String = "destroy"
@export var hurt_box : HurtBox

@export_category("AI")

var _direction : Vector2


# What happens when we initialize this state?
func init() -> void:
	enemy.enemy_destroyed.connect( _on_enemy_destroyed )
	pass


func enter() -> void:
	_direction = enemy.global_position.direction_to(enemy.player.global_position)
	enemy.set_direction(_direction)
	enemy.velocity = _direction * wander.wander_speed
	
	enemy.update_animation(anim_name)
	enemy.animation_player.animation_finished.connect(_on_animation_finished)
	pass

func exit() -> void:
	pass

func process(_delta : float) -> EnemyState:
	return null


func physics( _delta : float ) -> EnemyState:
	return null


func _on_enemy_destroyed( _hurt_box ) -> void:
	state_machine.change_state(self)


func _on_animation_finished( _a : String ) -> void:
	enemy.queue_free()
