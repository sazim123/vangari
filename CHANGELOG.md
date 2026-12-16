# CHANGELOG (Bangla)

## Milestone 0 —setup (2026-12-16)

- [x] রিপোজিটরি সেটআপ: scratch workspace বাংলা গেম "ভ্যান গাড়ি" এর জন্য তৈরি করা
- [x] Godot প্রকল্প সেটআপ:Compatibility রেন্ডাররinder, লেন্ডসcape орিয়েন্টেশন, Android 10+ (API 29) সাপোর্ট
- [x] `project.godot` তৈরি: `com.nurislam.vangari` প্যাকেজ, `armeabi-v7a` এবং `arm64-v8a` স architectures, immersive mode, landscape sensor
- [x] `export_presets.cfg` সেটআপ: `vangari` নাম, min SDK 29, target SDK "latest", needed Android permissions (Bluetooth, Internet, Location)
- [x] GitHub Actions CI workflow: `.github/workflows/android.yml` - barichello/godot-ci:4.3 কন্টেইনার, push(main) এবং manual workflow_dispatch-এ ডিবাগ APK প্র司会, APK আর্কিটেক্ট আপলোড
- [x] বাংলা ফন্ট চেক scena: `font_check.tscn` এবং `font_check.gd` - conjuncts verify: ক্ষ, জ्ञ, Springfield, ন্দ, স্ত্র
- [ ]performance prototype: 2km সিম�েড টারন, 300 ইনস্ট্যান্সেড درخت, raycast তিন-wheelër, 20 LOD মানুষ, দিন/রাত; measure low-end profile
- [ ] CHANGELOG এবং TEST-CHECKLIST-BN.md maintain করা

## Milestone 1 — basic gameplay (planned)

- [ ] passenger pickup/drop-off system with Bengali fares
- [ ] election/banner chaos system
- [ ] Bluetooth multiplayer (Nearby Connections)
- [ ] first drivable van implementation

## Milestone 2 — open-world (planned)

- [ ] 12km × 12km heightfield terrain with chunk streaming
- [ ] 300+ instanced trees with LOD chains
- [ ] full open-world drive through Bangladeshi locations
- [ ] performance budget verification (30 fps, ≤150 draw calls, ≤150k tris)
