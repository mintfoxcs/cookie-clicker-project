extends Control

const save_path = "user://userdata.save"

@onready var building_button: Button = $BuildingButton
var cookies: float = 0.0
var amount_per_click: float = 1.0
var cookies_per_second: float = 0.0
var buildings: Array[Building] = [Building.new("Oven", 25.0, 0.1), Building.new("Bakery", 10.0, 1.0)]

signal cookies_changed
signal cps_changed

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
	var counts = {}
	for b in buildings:
		counts[b.name] = b.count
	var data = {
		"cookies": cookies,
		"building_counts": counts,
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
			var counts = data.get("building_counts", {})
			for b in buildings:
				b.count = counts.get(b.name, 0)
	else:
		save_data()	
	update_cookies_per_second()
	update_building_button()

func _on_cookie_button_down() -> void:
	cookies += amount_per_click
	emit_signal("cookies_changed", cookies)


func _on_building_button_pressed() -> void:
	if cookies >= buildings[0].get_cost():
		cookies -= buildings[0].get_cost()
		buildings[0].count += 1
		update_cookies_per_second()
		update_building_button()


func _on_reset_button_pressed() -> void:
	cookies = 0.0
	for b in buildings:
		b.count = 0
	update_cookies_per_second()
	update_building_button()
	emit_signal("cookies_changed", cookies)
	save_data()
	
func update_cookies_per_second() -> void:
	cookies_per_second = 0.0 #Resets cps to prevent compounding
	for b in buildings:
		cookies_per_second += b.get_output()
	emit_signal("cps_changed", cookies_per_second)


func _on_save_timer_timeout() -> void:
	save_data()
	
func update_building_button() -> void:
	building_button.text = "Buy " + buildings[0].name + " (" + Format.number(buildings[0].get_cost()) + ")"


func _on_cps_changed() -> void:
	pass # Replace with function body.
