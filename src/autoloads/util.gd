# Util.gd
extends Node

# --- 1. Global Tipler / Enum'lar (Yazım hatasını önler) ---
enum GameState { MENU, PLAYING, PAUSED, GAME_OVER }
enum DamageType { NORMAL, FIRE, ICE }

# --- 2. Sık Kullanılan Matematik & Formatlama Fonksiyonları ---

# Büyük sayıları okunabilir formata çevirir (Örn: 1500 -> "1.5K", 2500000 -> "2.5M")
func format_number(value: float) -> String:
	if value >= 1_000_000:
		return str(snapped(value / 1_000_000.0, 0.1)) + "M"
	elif value >= 1_000:
		return str(snapped(value / 1_000.0, 0.1)) + "K"
	return str(int(value))

# Min ve Max arasında rastgele bir float üretir
func random_float_range(min_val: float, max_val: float) -> float:
	return randf_range(min_val, max_val)

# 2D düzlemde belirli bir açıya göre birim yön vektörü döndürür
func angle_to_vector2(angle_radians: float) -> Vector2:
	return Vector2(cos(angle_radians), sin(angle_radians))
