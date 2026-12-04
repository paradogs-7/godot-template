# SceneManager.gd
extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

# Geçiş sırasında tıklamaları engellemek ve sahne değiştirmek için temel fonksiyon
func change_scene(target_scene_path: String, fade_duration: float = 0.3) -> void:
	# Geçiş esnasında oyuncunun arkadaki butonlara tıklamasını engelle
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# 1. Adım: Ekrana karar
	var tween_in: Tween = create_tween()
	tween_in.tween_property(color_rect, "color:a", 1.0, fade_duration)
	await tween_in.finished
	
	# 2. Adım: Sahneyi değiştir
	get_tree().change_scene_to_file(target_scene_path)
	
	# Yeni sahnenin hazır olması için bir kare bekle
	await get_tree().process_frame
	
	# 3. Adım: Kararmayı aç (Fade out)
	var tween_out: Tween = create_tween()
	tween_out.tween_property(color_rect, "color:a", 0.0, fade_duration)
	await tween_out.finished
	
	# Tıklamaları tekrar serbest bırak
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
