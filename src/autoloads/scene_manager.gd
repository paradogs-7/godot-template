extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

func change_scene(target_scene_path: String, fade_duration: float = 0.3) -> void:
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	var tween_in: Tween = create_tween()
	tween_in.tween_property(color_rect, "color:a", 1.0, fade_duration)
	await tween_in.finished
	
	get_tree().change_scene_to_file(target_scene_path)
	
	await get_tree().process_frame
	
	var tween_out: Tween = create_tween()
	tween_out.tween_property(color_rect, "color:a", 0.0, fade_duration)
	await tween_out.finished
	
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
