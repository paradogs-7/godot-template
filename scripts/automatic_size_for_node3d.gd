@tool
extends Node3D

@export var size: Vector3 = Vector3(1, 1, 1):
	set(new_size):
		size = new_size
		_apply_size()

func _ready() -> void:
	_apply_size()

func _apply_size() -> void:
	if not is_inside_tree():
		return
	
	var mesh_node = get_node_or_null("MeshInstance3D")
	if mesh_node and mesh_node.mesh is BoxMesh:
		# Duplicate resource uniquely for this object (breaks shared link from Ctrl+D)
		mesh_node.mesh = mesh_node.mesh.duplicate()
		mesh_node.mesh.size = size
		
	var col_node = get_node_or_null("CollisionShape3D")
	if col_node and col_node.shape is BoxShape3D:
		# Duplicate shape uniquely for this object
		col_node.shape = col_node.shape.duplicate()
		col_node.shape.size = size
