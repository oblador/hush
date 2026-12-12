format:
	deno fmt scripts

check_format:
	deno fmt --check scripts

test:
	make test_unit
	make test_ui

test_unit:
	deno test

UI_TEST_DEVICE ?= iPhone 17

# On fresh CI runners the simulator runtimes can still be loading when
# xcodebuild resolves the destination, which fails with "Unable to find a
# device matching the provided destination specifier". Wait for the device
# to show up and boot it before running the tests.
boot_simulator:
	@for i in $$(seq 1 30); do \
		if xcrun simctl list devices available | grep -q "$(UI_TEST_DEVICE) ("; then exit 0; fi; \
		echo "Waiting for $(UI_TEST_DEVICE) simulator ($$i/30)..."; \
		sleep 10; \
	done; \
	echo "$(UI_TEST_DEVICE) simulator not available:"; \
	xcrun simctl list devices available; \
	exit 1
	xcrun simctl bootstatus "$(UI_TEST_DEVICE)" -b

test_ui: boot_simulator
	xcodebuild test -project Hush.xcodeproj -scheme 'Hush iOS' -destination 'platform=iOS Simulator,name=$(UI_TEST_DEVICE)'

fetch_external:
	deno run --allow-write=./data --allow-net scripts/fetch-external.js

blocklist:
	deno run --allow-read=./data --allow-env=MINIFY scripts/build-blocklist.js

xcode:
ifeq ("$(CONFIGURATION_BUILD_DIR)","")
	$(error CONFIGURATION_BUILD_DIR env is not set, make this command is run from Xcode)
endif
ifeq ("$(UNLOCALIZED_RESOURCES_FOLDER_PATH)","")
	$(error UNLOCALIZED_RESOURCES_FOLDER_PATH env is not set, make this command is run from Xcode)
endif
	mkdir -p "$(CONFIGURATION_BUILD_DIR)/$(UNLOCALIZED_RESOURCES_FOLDER_PATH)"
	MINIFY=1 make blocklist --silent > "$(CONFIGURATION_BUILD_DIR)/$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/blockerList.json"
