extends VBoxContainer

@onready var cookie_label: Label = $CookieLabel
@onready var cps_label: Label = $CpsLabel

func _on_game_cookies_changed(amount) -> void:
	cookie_label.text = Format.number(amount) + " Cookies"



func _on_game_cps_changed(amount) -> void:
	cps_label.text = Format.number(amount) + " cookies per second"
