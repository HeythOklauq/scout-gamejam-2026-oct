extends InteractableBodyComponent
class_name ShopComponent

@export var product_types :Array[GameplayManager.UNLOCKABLE_TYPES] = []
@onready var shop_menu_screen: ShopScreenNode = $ShopMenuScreen

func _ready() -> void:
	shop_menu_screen.product_types = product_types
	shop_menu_screen.update_shop.call_deferred()

func interact() -> bool:
	super()
	shop_menu_screen.update_shop()
	shop_menu_screen.appear()
	return true;
