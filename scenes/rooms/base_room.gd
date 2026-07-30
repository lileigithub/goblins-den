class_name BaseRoom
extends Node3D

@onready var floors: GridMap = %Floors
@onready var ceilings: GridMap = %Ceilings

var cell_ids_with_no_ceiling := []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("BaseRoom loaded")
	fill_ceilings()
	pass

func fill_ceilings() -> void:
	# 需要天花板的网格物体的名称，找到对应的单元格id
	for item_name : String in ["Ground", "Hole-Corner", "Hole-Side", "Hole-UTurn"]:
		cell_ids_with_no_ceiling.push_back(floors.mesh_library.find_item_by_name(item_name))
	# 已使用的单元格的坐标
	var used_cells : Array[Vector3i] = floors.get_used_cells()
	for cell_coords in used_cells:
		# 获得单元格id，是否在id数组里，创建天花板
		var tile_id:int = floors.get_cell_item(cell_coords)
		if cell_ids_with_no_ceiling.has(tile_id):
			ceilings.set_cell_item(cell_coords, 0)
