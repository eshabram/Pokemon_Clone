extends Node

const TYPES_PATH := "res://data/type/types"

var types: Dictionary = {}

func _ready() -> void:
	_load_types()

func _load_types() -> void:
	types.clear()
	var dir = DirAccess.open(TYPES_PATH)
	if dir == null:
		push_warning("PokemonDatabase: types path not found: %s" % TYPES_PATH)
		return
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if not dir.current_is_dir() and file_name.ends_with(".tres"):
			var res = load("%s/%s" % [TYPES_PATH, file_name])
			if res is PokemonType:
				types[res.name.to_lower()] = res
		file_name = dir.get_next()
	dir.list_dir_end()

func get_type(type_name: String) -> PokemonType:
	return types.get(type_name.to_lower())

func get_all_types() -> Array[PokemonType]:
	return types.values()
