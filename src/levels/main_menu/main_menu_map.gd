extends BaseLevel

@onready var main_menu_container: VBoxContainer = %MainMenuContainer
@onready var credit_menu_container: MenuContainer = %CreditMenuContainer
@onready var option_menu_container: MenuContainer = %OptionMenuContainer
@onready var version_label: Label = %VersionLabel

func _ready() -> void:
	if version_label == null:
		return
	
	var version_text = str("version ", ProjectSettings.get_setting("application/config/version"))
	version_label.text = version_text
func _on_play_button_pressed() -> void:
	change_level_required.emit(MainGameNode.LEVELS.FOREST_CLEARING)

func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_options_button_pressed() -> void:
	main_menu_container.visible = false
	option_menu_container.appear()

func _on_option_control_close_clicked() -> void:
	main_menu_container.visible = true
	option_menu_container.disappear()
	

func _on_credits_button_pressed() -> void:
	main_menu_container.visible = false
	credit_menu_container.appear()

func _on_credit_screen_close_clicked() -> void:
	main_menu_container.visible = true
	credit_menu_container.disappear()
