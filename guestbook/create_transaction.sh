sui client ptb \
--gas-budget 2000000 \
--move-call 0xf106581315348c20ecc3da620b413fd2367ea6414db62ff12c3d6293e5763923::guestbook::create_message '"Hello from PTB"' \
--assign msg \
--move-call 0xf106581315348c20ecc3da620b413fd2367ea6414db62ff12c3d6293e5763923::guestbook::add_message @0x180a52016af540fbb806b119adb3776933034f78a35d8dc3f763e775be3c41c7 msg