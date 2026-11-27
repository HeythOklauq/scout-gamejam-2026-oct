extends Node
class_name InteractableBodyComponent

signal focus_entered(_self :InteractableBodyComponent)
signal focus_left(_self :InteractableBodyComponent)
signal interacted(_self :InteractableBodyComponent)

const INTERACTIBLE_SHADER = preload("uid://cqas26bf4crwg")

@export var focused := false;
@export var disabled := false:
	set(_disabled):
		disabled = _disabled
		if focused:
			unselect()

@export var body :PhysicsBody3D
@export var mesh :MeshInstance3D:
	set(_mesh):
		mesh = _mesh;
		if mesh != null:
			default_mesh_shader = mesh.get_surface_override_material(materiel_index);
@export var materiel_index := 0
var default_mesh_shader :StandardMaterial3D

static func get_interactable_component(node :Node3D) -> InteractableBodyComponent:
	for child in node.get_children():
		if child is InteractableBodyComponent:
			return (child as InteractableBodyComponent)
	
	return

func _ready() -> void:
	mesh = mesh
	
	if body != null:
		body.set_collision_layer_value(3, true);

func select() -> void:
	if disabled:
		return
	
	focused = true;
	mesh.set_surface_override_material(materiel_index, INTERACTIBLE_SHADER)
	focus_entered.emit(self)

func unselect() -> void:
	focused = false;
	mesh.set_surface_override_material(materiel_index, default_mesh_shader)
	focus_left.emit(self)

func interact() -> bool:
	SfxManager.play_3d_sound(body.global_position, SfxManager.SOUND_TYPES.BUNT);
	interacted.emit(self)
	return true
