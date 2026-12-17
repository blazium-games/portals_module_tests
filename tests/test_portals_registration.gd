extends AutoworkTest

const ALL_PORTALS := [
	"Betacade",
	"YouTube",
	"Telegram",
	"Reddit",
	"Newgrounds",
	"CrazyGames",
	"Poki",
	"Meta",
	"GameDistribution",
	"WeChat",
	"Douyin",
	"TikTok",
]

const MINIGAME_HOSTS := [
	"WeChat",
	"Douyin",
	"TikTok",
]

const COMMON_SIGNALS := [
	"paused",
	"resumed",
	"unavailable",
	"result",
]

const MINIGAME_SIGNALS := [
	"shown",
	"hidden",
	"host_error",
]


func test_all_12_singletons_and_classes_registered() -> void:
	for portal_name in ALL_PORTALS:
		assert_true(Engine.has_singleton(portal_name), "Missing Engine singleton: %s" % portal_name)
		var singleton := Engine.get_singleton(portal_name)
		assert_not_null(singleton, "Engine.get_singleton('%s') should not be null" % portal_name)
		assert_true(ClassDB.class_exists(portal_name), "Missing ClassDB class: %s" % portal_name)
		assert_eq(String(ClassDB.get_parent_class(portal_name)), "Object", "%s should inherit Object" % portal_name)


func test_all_12_singletons_report_off_host() -> void:
	for portal_name in ALL_PORTALS:
		var singleton := Engine.get_singleton(portal_name)
		assert_has_method(singleton, "is_on_host")
		assert_has_method(singleton, "get_last_error")
		assert_false(singleton.is_on_host(), "%s.is_on_host() should be false off-portal" % portal_name)
		assert_typeof(singleton.get_last_error(), TYPE_STRING)


func test_common_signals_on_all_12_portals() -> void:
	for portal_name in ALL_PORTALS:
		var singleton := Engine.get_singleton(portal_name)
		for sig_name in COMMON_SIGNALS:
			assert_true(
				ClassDB.class_has_signal(portal_name, sig_name),
				"%s should register signal '%s' in ClassDB" % [portal_name, sig_name]
			)
			assert_has_signal(singleton, sig_name, "%s singleton should have signal '%s'" % [portal_name, sig_name])


func test_portal_specific_signals() -> void:
	assert_has_signal(YouTube, "audio_enabled")
	assert_has_signal(Poki, "break_done")
	assert_has_signal(Betacade, "replay_entered")
	assert_has_signal(Betacade, "replay_state")
	assert_has_signal(Betacade, "replay_exited")

	for host_name in MINIGAME_HOSTS:
		var singleton := Engine.get_singleton(host_name)
		for sig_name in MINIGAME_SIGNALS:
			assert_true(
				ClassDB.class_has_signal(host_name, sig_name),
				"%s should register signal '%s'" % [host_name, sig_name]
			)
			assert_has_signal(singleton, sig_name)


func test_minigame_payment_method_isolation() -> void:
	assert_true(ClassDB.class_has_method("WeChat", "request_midas_payment"))
	assert_false(ClassDB.class_has_method("WeChat", "request_game_payment"))

	assert_true(ClassDB.class_has_method("Douyin", "request_game_payment"))
	assert_false(ClassDB.class_has_method("Douyin", "request_midas_payment"))

	assert_false(ClassDB.class_has_method("TikTok", "request_midas_payment"))
	assert_false(ClassDB.class_has_method("TikTok", "request_game_payment"))
