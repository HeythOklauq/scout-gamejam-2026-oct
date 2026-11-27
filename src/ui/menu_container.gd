extends MarginContainer
class_name MenuContainer

@onready var background_color_rect: ColorRect = %BackgroundColorRect
@onready var animation_player: AnimationPlayer = %AnimationPlayer

func _ready() -> void:
	_update_background.call_deferred()

func _update_background() -> void:
	if background_color_rect == null:
		return
	background_color_rect.global_position = global_position
	background_color_rect.size = size

func appear() -> void:
	animation_player.play("Appear")

func disappear() -> void:
	animation_player.play_backwards("Appear")
