extends Node

enum GameState { MENU, PLAYING, PAUSED, GAME_OVER }
enum DamageType { NORMAL, FIRE, ICE }


func format_number(value: float) -> String:
	if value >= 1_000_000:
		return str(snapped(value / 1_000_000.0, 0.1)) + "M"
	elif value >= 1_000:
		return str(snapped(value / 1_000.0, 0.1)) + "K"
	return str(int(value))

func random_float_range(min_val: float, max_val: float) -> float:
	return randf_range(min_val, max_val)

func angle_to_vector2(angle_radians: float) -> Vector2:
	return Vector2(cos(angle_radians), sin(angle_radians))
