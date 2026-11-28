# Pinocoy Tweaks — Native iOS starter

## Build from Windows 11 using GitHub Actions
1. Create a GitHub repository and upload all files in this folder.
2. Push to the `main` branch, or run Actions → Build Pinocoy Tweaks IPA (unsigned) → Run workflow.
3. Download artifact `PinocoyTweaks-unsigned-IPA`.
4. Extract the artifact; it contains `PinocoyTweaks-unsigned.ipa`.
5. Sideload/sign it with your own AltStore/SideStore setup.

## Important
This workflow builds an **unsigned IPA**. It is not installable until signed with a valid signing method. Do not put Apple ID passwords, certificates, or private keys in source files or chat.
This app is an original native SwiftUI interface with local preview/settings only. It does not modify MobileGestalt, private system preferences, device identity, or add Dynamic Island hardware.
iPhone 14 has no physical Dynamic Island. A standard app cannot keep a black pill visible above other apps or on the Lock Screen. Live Activities can appear in supported system UI, but iPhone 14 does not have Dynamic Island cutout hardware.
For genuine system-level modifications, use only documented, compatible, authorized mechanisms; this starter deliberately avoids private API and security bypasses.
