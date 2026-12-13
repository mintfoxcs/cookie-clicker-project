extends Control

const save_path = "user://userdata.save"

var cookies: float = 0.0
var amount_per_click: float = 1.0
var cookies_per_second: float = 0.0
var building_count: int = 0
const building_earns: float = 0.1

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
	cookies_per_second = building_count*building_earns

func _on_cookie_button_down() -> void:
	cookies += amount_per_click
	emit_signal("cookies_changed", cookies)


func _on_building_button_pressed() -> void:
	building_count += 1
	cookies_per_second = building_count*building_earns


func _on_reset_button_pressed() -> void:
	cookies = 0.0
	building_count = 0
	cookies_per_second = building_count*building_earns
	emit_signal("cookies_changed", cookies)
	save_data()
