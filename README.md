# Heronix ROM - OTA

Update manifest for Heronix ROM (One UI 9 / Android 17 for the Galaxy S7 SM-G930F).

The Heronix ROM app reads `ota.json` from this repository. When `build` is newer than the installed one, it
downloads `url`, checks `sha256` and installs the update through TWRP.
