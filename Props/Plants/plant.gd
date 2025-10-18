class_name Plant extends Node2D

@export var hurt_box : HurtBox

# Called when the node enters the scene tree for the first time.
func _ready():
	$Hitbox.damaged.connect(TakeDamage)
	pass # Replace with function body.

func TakeDamage( _hurt_box : HurtBox ) -> void:##Make it drop resources or smth
	queue_free()
	pass
