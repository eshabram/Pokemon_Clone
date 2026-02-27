extends Node

@export var switch_path: NodePath
@export var traps: Array[NodePath] = []

func _ready() -> void:
	var switch_node = get_node_or_null(switch_path)
	if switch_node == null:
		push_warning("TrapSwitch: switch not found")
		return
	var sm = switch_node.get_node_or_null("StateMachine")
	if sm == null:
		push_warning("TrapSwitch: switch has no StateMachine")
		return
	sm.state_changed.connect(_on_switch_state_changed)
	_on_switch_state_changed(null, sm.current_state)

func _on_switch_state_changed(_old_state, new_state) -> void:
	if new_state == null:
		return
	var enabled = new_state.name != "idle_on"
	for trap_path in traps:
		var trap = get_node_or_null(trap_path)
		if trap == null:
			continue
		var hit_shape = trap.get_node_or_null("HitBox/CollisionShape2D")
		if hit_shape:
			hit_shape.disabled = not enabled
		var body = trap.get_node_or_null("StaticBody2D")
		if body:
			body.process_mode = Node.PROCESS_MODE_INHERIT if enabled else Node.PROCESS_MODE_DISABLED
		var anim = trap.get_node_or_null("AnimationPlayer")
		if anim:
			anim.play("up" if enabled else "down")
