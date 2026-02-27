extends Resource
class_name PokemonInstance

@export var form: PokemonForm
@export var level: int = 5
@export var current_hp: int = 0
@export var max_hp: int = 0

func recalc_stats() -> void:
	if not form:
		return
	# Simple placeholder formula. Replace with your stat formula later.
	max_hp = max(1, form.base_hp + level * 2)
	current_hp = clamp(current_hp, 0, max_hp)
