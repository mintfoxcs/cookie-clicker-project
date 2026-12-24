extends Control

const save_path = "user://userdata.save"

@onready var building_button: Button = $BuildingButton
var cookies: float = 0.0
var amount_per_click: float = 1.0
var cookies_per_second: float = 0.0
var building_count: int = 0
const building_earns: float = 0.1
const building_base_cost: float = 25.0

signal cookies_changed

func _ready():
	load_data()
	emit_signal("cookies_changed", cookies)
	
func _notification(what):
	if what  == NOTIFICATION_WM_CLOSE_REQUEST:
		save_data()
		
func _process(delta):
	cookies += cookies_per_second * delta
	emit_signal("cookies_changed", cookies)

func save_data():
	var data = {
		"cookies": cookies,
		"buildings": building_count,
	}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			cookies = data.get("cookies", 0)
			building_count = data.get("buildings", 0)
	else:
		save_data()	
	update_cookies_per_second()
	update_building_button()

func _on_cookie_button_down() -> void:
	cookies += amount_per_click
	emit_signal("cookies_changed", cookies)


func _on_building_button_pressed() -> void:
	if cookies >= get_building_cost():
		cookies = cookies - get_building_cost()
		building_count += 1
		update_cookies_per_second()
		update_building_button()


func _on_reset_button_pressed() -> void:
	cookies = 0.0
	building_count = 0
	update_cookies_per_second()
	update_building_button()
	emit_signal("cookies_changed", cookies)
	save_data()
	
	
func get_building_cost() -> float:
	return ceil(building_base_cost * pow(1.15, building_count))
	
func update_cookies_per_second() -> void:
	cookies_per_second = building_count*building_earns


func _on_save_timer_timeout() -> void:
	save_data()
	
func update_building_button() -> void:
	building_button.text = "Buy building (" + Format.number(get_building_cost()) + ")"
