extends TileMapLayer

@export var clear_invalid : bool = true

func _ready() -> void:
	var used : Array[Vector2i] = get_used_cells()
	var invalid : int = 0

	for cell : Vector2i in used:
		var source_id : int = get_cell_source_id(cell)
		if cell == Vector2i(10, 1):
			print("stop")
		if source_id == -1:
			invalid += 1
			if clear_invalid:
				erase_cell(cell)
			continue

		# Optional: also clear cells with missing data (rare but happens after TileSet edits)
		var td : TileData = get_cell_tile_data(cell)
		if td == null:
			invalid += 1
			if clear_invalid:
				erase_cell(cell)

	if invalid > 0:
		print("TileMapLayer invalid cells found: ", invalid, " (cleared=", clear_invalid, ")")
