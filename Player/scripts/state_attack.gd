class_name State_Attack extends State

var attacking : bool = false

@export var attack_sound : AudioStream

@onready var animation_player: AnimationPlayer = $"../../Sprite2D/AnimationPlayer"
@onready var vfx_blunt: AnimationPlayer = $"../../Sprite2D/Effect_Blunt/AnimationPlayer"#create new vars for other attack types. Later needs to be universal for all attack states (mob or player)
@onready var audio: AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"#attack sounds


@onready var walk : State = $"../Walk"
@onready var idle: State = $"../Idle"
@onready var hurt_box: HurtBox = %AttackHurtBox

func init() -> void:
	pass

## What happens when the player enters this state
func Enter() -> void:
	player.UpdateAnimation("attack")
	vfx_blunt.play( "attack_" + player.GetDir() )#make this conditional based on the weapon/elemental. Also make decibel range determined by code for consistency
	animation_player.animation_finished.connect( EndAttack )
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9, 1.1)
	audio.play()
	attacking = true
	
	await get_tree().create_timer( 0.15 ).timeout#slight delay to the damage dealing
	hurt_box.monitoring = true
	pass

func Exit() -> void:
	animation_player.animation_finished.disconnect( EndAttack )
	attacking = false
	hurt_box.monitoring = false
	pass

## What happens during _process update in this state?
func Process( _delta : float ) -> State:
	player.velocity = Vector2.ZERO
	if attacking != true:
		return idle
	return null

## What happens during _physics_process update in this state?
func Physics( _delta : float ) -> State:
	return null

## What happens with input events in this State?
func HandleInput( _event : InputEvent ) -> State:
	return null

func EndAttack ( _newAnimName : String ) -> void:
	attacking = false
