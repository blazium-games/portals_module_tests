extends AutoworkTest

const OFF_HOST_ERR := "Not on this host"


func test_youtube_off_host_methods() -> void:
	watch_signal(YouTube, "unavailable")
	assert_false(YouTube.is_on_host())

	YouTube.send_first_frame()
	assert_eq(YouTube.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(YouTube, "unavailable", [OFF_HOST_ERR])

	YouTube.game_ready()
	YouTube.send_score(1250)
	YouTube.save_data("{\"level\":3}")
	YouTube.load_data()
	assert_eq(YouTube.get_language(), "")
	assert_false(YouTube.is_audio_enabled())
	assert_eq(YouTube.get_last_error(), OFF_HOST_ERR)


func test_telegram_off_host_methods() -> void:
	watch_signal(Telegram, "unavailable")
	assert_false(Telegram.is_on_host())

	assert_eq(Telegram.get_init_data(), "")
	assert_eq(Telegram.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(Telegram, "unavailable", [OFF_HOST_ERR])

	assert_eq(Telegram.get_theme(), {})
	assert_eq(Telegram.get_viewport(), {})
	assert_eq(Telegram.get_safe_area(), {})
	Telegram.request_fullscreen()
	Telegram.send_data("{\"action\":\"ping\"}")
	assert_eq(Telegram.get_last_error(), OFF_HOST_ERR)


func test_reddit_off_host_methods() -> void:
	watch_signal(Reddit, "unavailable")
	assert_false(Reddit.is_on_host())

	assert_eq(Reddit.get_username(), "")
	assert_eq(Reddit.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(Reddit, "unavailable", [OFF_HOST_ERR])

	Reddit.submit_score(42)
	assert_eq(Reddit.get_last_error(), OFF_HOST_ERR)


func test_newgrounds_off_host_methods() -> void:
	watch_signal(Newgrounds, "unavailable")
	assert_false(Newgrounds.is_on_host())

	Newgrounds.log_in()
	assert_eq(Newgrounds.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(Newgrounds, "unavailable", [OFF_HOST_ERR])

	Newgrounds.unlock_medal(101)
	Newgrounds.submit_score("main_board", 5000)
	Newgrounds.cloud_save("slot_0", "save_payload")
	assert_eq(Newgrounds.cloud_load("slot_0"), "")
	assert_eq(Newgrounds.get_last_error(), OFF_HOST_ERR)


func test_crazygames_off_host_methods() -> void:
	watch_signal(CrazyGames, "unavailable")
	assert_false(CrazyGames.is_on_host())

	CrazyGames.gameplay_start()
	assert_eq(CrazyGames.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(CrazyGames, "unavailable", [OFF_HOST_ERR])

	CrazyGames.gameplay_stop()
	CrazyGames.request_midgame_ad()
	CrazyGames.request_rewarded_ad()
	assert_eq(CrazyGames.get_environment(), "")
	assert_eq(CrazyGames.get_last_error(), OFF_HOST_ERR)


func test_poki_off_host_methods() -> void:
	watch_signal(Poki, "unavailable")
	assert_false(Poki.is_on_host())

	Poki.gameplay_start()
	assert_eq(Poki.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(Poki, "unavailable", [OFF_HOST_ERR])

	Poki.gameplay_stop()
	Poki.commercial_break()
	Poki.rewarded_break()
	assert_eq(Poki.get_shareable_url(), "")
	assert_eq(Poki.get_last_error(), OFF_HOST_ERR)


func test_meta_off_host_methods() -> void:
	watch_signal(Meta, "unavailable")
	assert_false(Meta.is_on_host())

	assert_eq(Meta.get_player_id(), "")
	assert_eq(Meta.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(Meta, "unavailable", [OFF_HOST_ERR])

	assert_eq(Meta.get_player_name(), "")
	assert_eq(Meta.get_player_photo(), "")
	assert_eq(Meta.get_locale(), "")
	assert_eq(Meta.get_entry_point_data(), "")
	assert_eq(Meta.get_context_id(), "")
	assert_eq(Meta.get_last_error(), OFF_HOST_ERR)


func test_gamedistribution_off_host_methods() -> void:
	watch_signal(GameDistribution, "unavailable")
	assert_false(GameDistribution.is_on_host())

	GameDistribution.show_ad()
	assert_eq(GameDistribution.get_last_error(), OFF_HOST_ERR)
	assert_signal_emitted_with_parameters(GameDistribution, "unavailable", [OFF_HOST_ERR])
