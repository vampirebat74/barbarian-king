class_name HitBox extends Area2D

signal damaged( damage : int )

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func take_damage( hurt_box : HurtBox) -> void:
	print( "TakeDamage:", hurt_box.damage )
	damaged.emit( hurt_box )
