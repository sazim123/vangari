# TEST-CHECKLIST (Bangla) — Nur Phone Testing

## কেন চেক করতে হচ্ছে?
এই চেকলিস্টে আছে যা তুমি 실제 ফোনেperiment করার পর.confirm করবে। pc-এ screenshot দেখার পরেও কাজ নাও chalke.

## ১. প্রকল্প বিল্ড এবং ইনস্টল

- [ ] Godot-from export → "Deploy to Android device" চাপি
- [ ] APK install হয়ে যায়
- [ ] অ্যাপ открыться এবং "ভ্যান গাড়ি" লোগো দেখায়
- [ ]_home_button দবা Alt+Tab করে 앱閉じても taskbar-এ থাকে

## ২. বাংলা লিপি visibly

- [ ] "ক্ষ", "জ্ঞ", "ত্র" যুক্তাক্ষর বেঁচে আছে না → font fallback use হয়েছে কি না দেখা
- [ ] "বাংলা", "দৌলতপুর", "নouri" শব্দগুলো ঠিক অনুকাঠামোয়ে appear করছে
- [ ] UI পর_LABELS (menus, buttons) Bengali-text দেখাচ্ছে কি না

## ৩. গেমplay basics

- [ ] গাড়ি চাল controllable → accelerate, brake, steer
- [ ] passenger pickup দiscount (near the passenger indicator)
- [ ] passenger drop-off at destination
- [ ] Bengali fare display correctly

## ৪. performans (low-end phone)

- [ ] 30 fps-এর নীচে না decline (home screen থেকে measure)
- [ ] overheating না হয় (10+ মিনিট chơiক্রে)
- [ ] memory usage 1GB-এর নীচে stay করে
- [ ] Battery বেরির reasonably fast (2-3 ঘন্টার মধ্যে)

## ৫. Bluetooth multiplayer (if applicable)

- [ ] kedua ফোন একে অপরের কাছাকাছি রাখি (Bluetooth ON)
- [ ] Nearby Connections connect হয়
- [ ] multiplayer mode শুরু হয়

## ৬.visuals and content

- [ ] Doultakhali, Godown bazar, Daulatpur রাস্তা-style correctly.generate
- [ ] election banners show correctly
- [ ] vehicle sounds play (horn, engine)
- [ ] day/night cycle change দেখায়

## ৭. crash protection

- [ ] 앱 crash না করা (5 মিনিট ধরেplay)
- [ ] rotare scenario (turn, brake, pick-up) crash না করা

## ৮. লাইসেন্স চেক

- [ ] সব তৃতীয়-पার্টি অডিও/গ্রাফিক্সের credits verified (LICENSES-AND-CREDITS.md)
- [ ] "Lowpoly Basemeshes 2026" এবং "Low-Poly Male Body" credits show হয়েছে কি না

## ৯. miscellaneous

- [ ] launcher icon correctly show হয়েছে
- [ ] immersive mode (status bar hide) working
- [ ] landscape orientation locked properly

**মূল্যांकন:** সব elements ঠিক থাকলে Milestone 0 complete। কোনও issue থাকে তবে GitHub Issues-তে report কর।
