class_name Player extends CharacterBody2D

signal DirectionChanged( new_direction: Vector2 )
signal player_damaged(hurt_box :HurtBox)

const DIR_4 = [ Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP ]

var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
var hp : int = 6
var max_hp : int = 6

@onready var animation_player : AnimationPlayer = $Sprite2D/AnimationPlayer
@onready var sprite : Sprite2D = $Sprite2D
@onready var state_machine : PlayerStateMachine = $StateMachine
@onready var hit_box : HitBox = $HitBox

#Called when the node enters the scene tree for the first time
func _ready():
	PlayerManager.player = self
	state_machine.initialize(self)
	hit_box.damaged.connect(_take_damage)
	update_hp(99)
	pass

#Called every frame, delta is the time since the last frame
func _process( _delta ):
	direction = Vector2(
		Input.get_axis("move_left", "move_right"),#These are player keybinds
		Input.get_axis("move_up","move_down")
	).normalized()#Rounding for diagonal movement
	
	pass

func _physics_process( _delta ):
	move_and_slide()

func SetDirection() -> bool:
	if(direction == Vector2.ZERO):
		return false
	var direction_id : int = int( round((direction + cardinal_direction * 0.1).angle() / TAU * DIR_4.size()))
	var new_dir = DIR_4[ direction_id ]

	if new_dir == cardinal_direction:
		return false
	DirectionChanged.emit( new_dir)
	cardinal_direction = new_dir
	return true

func UpdateAnimation( state : String ) -> void:
	animation_player.play( state + "_" + GetDir() )
	pass

func GetDir() -> String:
	var mystring : String = "down"
	match cardinal_direction:
		Vector2.UP:
			mystring = "up"
		Vector2.RIGHT:
			mystring = "right"
		Vector2.LEFT:
			mystring = "left"
	return mystring

func _take_damage(hurt_box : HurtBox) -> void:
	update_hp(-hurt_box.damage)
	if(hp > 0):
		player_damaged.emit(hurt_box)
	else:
		player_damaged.emit(hurt_box)#handle death here later
		update_hp(99)
	pass

func update_hp(delta : int):
	hp = clampi(hp + delta, 0 ,max_hp)
	PlayerHud.update_hp(hp, max_hp)
	pass
