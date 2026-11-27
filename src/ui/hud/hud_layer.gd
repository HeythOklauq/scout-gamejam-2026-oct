extends CanvasLayer
class_name HUD_Layer

@onready var dash_texture_rect: TextureRect = %DashTextureRect
var dashlines_disappearance_speed := 3.0

@onready var cigarette_timer: HBoxContainer = %CigaretteTimer

var previous_max_stamina :float;
var previous_stamina_usage :float;
@onready var stamina_bar: StaminaBar = %StaminaBar

func _ready() -> void:
	call_deferred("initialize")

func initialize() -> void:
	GameplayManager.stamina_changed.connect(_on_stamina_changed);
	GameplayManager.dashing_changed.connect(_on_dashing_changed)
	dash_texture_rect.modulate.a = 0.0
	update_stamina()

func _process(delta: float) -> void:
	if GameplayManager.dashing == false and dash_texture_rect.modulate.a > 0.0:
		dash_texture_rect.modulate.a = max(0.0, dash_texture_rect.modulate.a - delta * dashlines_disappearance_speed)

func _on_dashing_changed() -> void:
	if GameplayManager.dashing:
		dash_texture_rect.modulate.a = 1.0

func update_stamina() -> void:
	if GameplayManager.max_stamina != previous_max_stamina or GameplayManager.stamina_usage != previous_stamina_usage:
		stamina_bar.update_segment_count()

func _on_stamina_changed(_modifier :int) -> void:
	update_stamina()
