extends AutoworkTest

const OFF_HOST_ERR := "Not on this host"


func _exercise_shared_minigame_methods(host: Object) -> void:
	watch_signal(host, "unavailable")
	assert_false(host.is_on_host())

	host.login()
	assert_eq(host.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(host, "unavailable", [OFF_HOST_ERR])

	host.check_session()
	host.get_profile()
	host.set_storage("test_key", "test_value")
	assert_eq(host.get_storage("test_key"), "")
	host.remove_storage("test_key")
	host.clear_storage()
	host.show_rewarded_ad("ad_unit_test")
	host.share({"title": "Blazium Test"})
	host.set_clipboard("copied_text")
	assert_eq(host.get_clipboard(), "")
	host.show_toast("Toast message")
	host.show_modal("Modal Title", "Modal content")
	assert_eq(host.get_system_info(), {})
	assert_eq(host.get_launch_info(), {})
	host.load_subpackage("pkg_level_1")
	assert_eq(host.read_host_file("save/slot.bin"), PackedByteArray())
	host.write_host_file("save/slot.bin", PackedByteArray([1, 2, 3, 4]))
	host.play_inner_audio("audio/bgm.mp3")
	assert_eq(host.get_last_error(), OFF_HOST_ERR)


func test_wechat_off_host_methods() -> void:
	_exercise_shared_minigame_methods(WeChat)
	WeChat.request_midas_payment({"mode": "game", "buyQuantity": 10})
	assert_eq(WeChat.get_last_error(), OFF_HOST_ERR)


func test_douyin_off_host_methods() -> void:
	_exercise_shared_minigame_methods(Douyin)
	Douyin.request_game_payment({"mode": "game", "buyQuantity": 10})
	assert_eq(Douyin.get_last_error(), OFF_HOST_ERR)


func test_tiktok_off_host_methods() -> void:
	_exercise_shared_minigame_methods(TikTok)
	assert_eq(TikTok.get_last_error(), OFF_HOST_ERR)
