extends CanvasLayer

@onready var control: Control = $Control
@onready var hp_bar: TextureProgressBar = $Control/Health_Bar

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func update_hp(_hp: int, _max_hp: int) -> void:
	hp_bar.value = clamp( (float(_hp)) / (float(_max_hp)) * 100, 0, 100 )
	pass

func update_sprite():
	pass

func hide_health() -> void:#for any gimmicks that would obscure player HP
	#add a spooky sfx here
	control.visible = false
	pass

func show_health() -> void:
	control.visible = true
	pass
