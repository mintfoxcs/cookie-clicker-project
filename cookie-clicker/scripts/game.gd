extends Control

const save_path = "user://userdata.save"

var cookies: float = 0.0
var amount_per_click: float = 1

signal cookies_changed

func _ready():
	load_data()
	emit_signal("cookies_changed", cookies)
	
func _notification(what):
	if what  == NOTIFICATION_WM_CLOSE_REQUEST:
		save_data()

func save_data():
	var data = {
		"cookies": cookies,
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
	else:
		save_data()	

func _on_cookie_button_down() -> void:
	cookies += amount_per_click
	emit_signal("cookies_changed", cookies)
