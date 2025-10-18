class_name State_Hit extends State

@export var hurt_sound : AudioStream

var hurt_box : HurtBox
var next_state : State = null

@onready var idle : State = $"../Idle"
@onready var audio: AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"

func init() -> void:
	player.player_damaged.connect(_player_damaged)
	pass

## What happens when the player enters this state
func Enter() -> void:
	player.UpdateAnimation("hit")
	player.animation_player.animation_finished.connect(_animation_finished)
	audio.stream = hurt_sound
	audio.pitch_scale = randf_range(0.9, 1.1)
	audio.play()
	pass

func Exit() -> void:
	next_state = null
	player.animation_player.animation_finished.disconnect(_animation_finished)
	pass

## What happens during _process update in this state?
func Process( _delta : float ) -> State:
	player.velocity = Vector2.ZERO
	return next_state

## What happens during _physics_process update in this state?
func Physics( _delta : float ) -> State:
	return null

## What happens with input events in this State?
func HandleInput( _event : InputEvent ) -> State:
	return null

func _player_damaged( _hurt_box : HurtBox) -> void:
	hurt_box = _hurt_box
	state_machine.change_state(self)
	pass

func _animation_finished(_a : String)-> void:
	next_state = idle
