extends Node
class_name PokemonParty

@export var party: Array[PokemonInstance] = []

func set_party(new_party: Array[PokemonInstance]) -> void:
	party = new_party

func get_party() -> Array[PokemonInstance]:
	return party
