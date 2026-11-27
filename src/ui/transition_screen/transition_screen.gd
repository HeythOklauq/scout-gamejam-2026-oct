extends Control
class_name TransitionScreen

@onready var progress_bar: ProgressBar = %ProgressBar
@onready var animation_player: AnimationPlayer = %AnimationPlayer

func update_progress(_progress :float) -> void:
	progress_bar.value = _progress

func appear() -> void:
	print("TransitionScreen appear start")
	animation_player.play("Appear")
	await animation_player.animation_finished
	print("TransitionScreen appear finished")
	return

func disappear() -> void:
	print("TransitionScreen disappear start")
	animation_player.play("Disappear")
	await animation_player.animation_finished
	print("TransitionScreen disappear finished")
	return
