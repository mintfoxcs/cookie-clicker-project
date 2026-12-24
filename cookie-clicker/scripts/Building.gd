class_name Building

var name: String
var base_cost: float
var earns: float
var count: int

func _init(p_name: String, p_base_cost: float, p_earns: float) -> void:
		name = p_name
		base_cost = p_base_cost
		earns = p_earns
		
func get_cost() -> float:
	return ceil(base_cost * pow(1.15, count))
	
func get_output() -> float:
	return earns * count
