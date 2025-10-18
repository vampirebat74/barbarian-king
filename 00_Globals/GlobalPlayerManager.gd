extends Node

const PLAYER = preload("uid://dgv4al0iy20i0")

var player : Player
var player_spawn : bool = false

func _ready() -> void:
	add_player_instance()


func add_player_instance() -> void:
	player = PLAYER.instantiate()
	add_child( player )
	pass

func set_player_position( _new_pos : Vector2 ) -> void:
	player.global_position = _new_pos
	pass
