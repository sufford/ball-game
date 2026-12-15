extends CanvasLayer

func _ready() -> void:
	$SceneA.hide()
	$SceneB.hide()
	$SubViewport.size = get_viewport().get_visible_rect().size
	$SubViewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS

func capture_root() -> ImageTexture:
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	return ImageTexture.create_from_image(img)

func capture_sub() -> ImageTexture:
	await RenderingServer.frame_post_draw
	var img = $SubViewport.get_texture().get_image()
	return ImageTexture.create_from_image(img)

func change_scene_to_file(target: String) -> void:
	#print("shit is functionable btw")
	
	$SceneA.texture = await capture_root()
	$SceneA.show()
	
	var packed := load(target) as PackedScene
	var temp := packed.instantiate()
	$SubViewport.add_child(temp)
	
	await get_tree().process_frame
	await get_tree().process_frame
	
	$SceneB.texture = await capture_sub()
	$SceneB.show()
	
	temp.queue_free()
	get_tree().change_scene_to_file(target)
	
	$SceneA.pivot_offset = $SceneA.size / 2
	$SceneB.pivot_offset = $SceneB.size / 2
	$Transition.play("trans0")
	await $Transition.animation_finished
	
	$SceneA.hide()
	$SceneB.hide()
