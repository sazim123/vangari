# MASTER PROMPT — "ভ্যান গাড়ি" (Van Gari): a real native Android 3D open-world van game

> You are Claude Code. Read this whole file, then `CLAUDE.md`, then `reference/INDEX.md`, then start building. Do not ask Nur for permission to begin and do not ask him to repeat anything that is written here. Ask him only when you are truly blocked by something only he can supply (see section 21). Work in milestones (section 19) and push to GitHub after each one so that a GitHub Actions workflow produces an installable APK he can test on his phone.

Owner: **Md. Nur Islam (Nur)**, Doultakhali, Doulatpur, Kushtia, Bangladesh. He writes Bengali; all in-game text is Bengali. He is not a programmer. He tests on real Android phones and sends screenshots and voice notes.

---

## 0. What exists already (read before designing anything)

A **web prototype** (single HTML file, Three.js) was built over about ten rounds of Nur's feedback. It is in `reference/web-prototype/van-game-web-prototype.html`. It is the most precise specification of how Nur wants the game to *play and feel*: road generator, junction types, vans, passengers, fares, marches, accidents, minimap, missions, garage. Read its JavaScript. **Do not port it line by line and do not ship a WebView.** Nur explicitly wants a *real native Android game* — no HTML, no website, no WebView, no browser — that runs on the phone, looks much better than the prototype, and has real 3D models.

Also provided: Nur's reference photos and video frames (`reference/photos`, `reference/video-frames`), character textures and low-poly body meshes (`assets/characters`), a Bengali character-skin tool prototype (`reference/web-prototype/khosh-maker.html`) and notes on the game he wants to feel as popular as ("Baper Rasta", see section 11).

## 1. Non-negotiable decisions

| Topic | Decision |
|---|---|
| Product | Native Android game (APK now, AAB later for Play Store). No WebView/HTML game. |
| Min Android | **Android 10 (API 29)**; must also run on 11–15. Target SDK = current Play requirement. |
| Devices | Must be smooth on low-end phones (2–3 GB RAM, Mali‑G52 / Adreno 506‑class GPU, 2019‑era) and look better on mid/high phones. 32‑bit (armeabi‑v7a) and 64‑bit (arm64‑v8a) builds both. |
| Engine | **Godot 4.3+ (stable), Compatibility (OpenGL ES 3.0) renderer, GDScript, plus a small Kotlin Android plugin for Bluetooth/Nearby.** Reasons: real Bengali text shaping (HarfBuzz) out of the box, glTF/OBJ import, MultiMesh/LOD/occlusion, text-based scenes that you can edit and review, free, headless CI export. **Tripwire:** build a performance prototype in milestone 0 (section 19). If it cannot hold 30 fps on the low-end profile with the budgets in section 14, stop, write down why, and switch to a libGDX (Kotlin, GLES 3) + custom renderer plan — but note that libGDX cannot shape Bengali conjuncts, so you would have to render all Bengali text through Android `Paint`/`StaticLayout` into cached textures. Prefer Godot. |
| Language | Bengali UI and voice. Use *Noto Sans Bengali* and *Anek Bangla / Hind Siliguri* (OFL licensed, bundle the TTFs). Numbers shown in Bengali digits by default (০১২৩৪৫৬৭৮৯), with a settings toggle for Latin digits. |
| Network | Fully playable **offline**. Multiplayer works **without internet** (Bluetooth / Wi‑Fi Direct via Nearby Connections, section 12). Internet only for optional download of sounds at dev time, never at runtime. |
| Build | GitHub repo → GitHub Actions → debug APK artifact on every push; release AAB on a tag (section 18). Nur will not install Android Studio. |
| Licensing | Only assets whose licence allows redistribution inside a free/commercial game. Log every third‑party asset (section 20). Never copy "Baper Rasta" art, text, audio, logo, code or UI layout. |
| Content rating target | Teen. Cartoon slapstick only, **no blood, no gore, no sexual content**. See section 10 for fighting/weapon limits and section 9 for politics. |

## 2. Vision in one paragraph

A colourful, realistic‑looking *open‑world van‑driving* game set in the real roads of Nur's home area (Doultakhali village → Godown bazar → Daulatpur → Kushtia town): bumpy, hilly, dusty, muddy, crowded, noisy, funny, very Bangladeshi. The player drives a **pedal van (পা ভ্যান)**, a **battery van (পাখি ভ্যান)** or an **auto van (অটো ভ্যান)**, picks up and drops passengers for fares, earns money, upgrades and decorates the van, dodges buses/trucks/cows/election marches, can go anywhere (true free roam like other open‑world driving games), and can play with friends over Bluetooth. Humour, chaos ("কেওয়াস"), local pride and recognisable places are the hook: people must recognise their own village and laugh.

## 3. The real world to recreate

Recreate by feel and landmarks — **not** by exact cartography. Study every image in `reference/photos` (Street View screenshots of the real roads) and every frame in `reference/video-frames` and reproduce their *look*: road width, surface, shoulders, trees, houses, fences, poles, wires, shop fronts, signboards.

Real named places that must exist and be recognisable:
- **Doultakhali (দৌলতখালী) village** — Nur's home; narrow asphalt and brick village roads, tin‑roof houses, bamboo‑mat walls, ponds, banana/palm/mango trees, cow sheds, mist in the morning (see videos `VID20261114084836`, `…084913`).
- **Godown bazar (গোডাউন বাজার)** — dense market street, shops on both sides, vans/rickshaws/trucks, crowd, tea stalls, median billboards (see `VID20260916065430`, Street View frames of Daulatpur‑Borogangdia Rd).
- **Daulatpur (দৌলতপুর)** — entrance at **শাপলা চত্বর (Shapla Chattar, water‑lily roundabout)**, a three‑way junction with an upazila road; **১০নং দৌলতপুর ইউনিয়ন পরিষদ** gate and building (signboard text exactly "১০নং দৌলতপুর ইউনিয়ন পরিষদ"); **চকদৌলতপুর মাধ্যমিক বিদ্যালয় (Chakdaulatpur Madhyamik Bidyalaya)**; **Daulatpur–Borogangdia Rd**; **Hospital Rd (হাসপাতাল রোড)**; upazila office; health complex (স্বাস্থ্য কমপ্লেক্স); mosque.
- **Kushtia town (কুষ্টিয়া বাজার)** — wide paved roads with median and median ad billboards, apartment blocks, buses, "Rahim Super shop" style signage, footbridge (see `Screenshot` of Kushtia road from a footbridge in `reference/photos`).
- **Char / river‑bank / open‑field roads** — dirt, sand, deep ruts, canals, power‑line pylons, ponds with kids fishing, rice/sugarcane fields, blue trucks (see `VID20261114110253`, `VID20261114145205`, `VID20261115112414`).
- **Storm damage zone** — fallen trees on tin houses, damaged shops (see `VID20261114105424`): an occasional dynamic event ("কালবৈশাখী ঝড়").

Named shops (Bengali signboards, exact text, put them in the right places and add many more in the same style):
- রাজ্জাক ভাইয়ের মিষ্টির দোকান (sweet shop)
- শয়োনের দোকান
- খুশবুর দোকান (red brick building, iron‑rod window grill)
- ইসলাম ফার্মেসী
- সুন্নাহ কেনাকাটা
- খেলা ঘর
Plus generic Bangladeshi shop types: চায়ের দোকান, মুদি দোকান, কাপড়ের দোকান, মোবাইল সার্ভিসিং, সেলুন, ডাক্তারখানা, ভাঙারি, রড‑সিমেন্ট, ইট‑বালু, মাছের আড়ত, সবজি আড়ত, বিকাশ/নগদ এজেন্ট, ব্যাংক বুথ, পেট্রোল পাম্প, CNG স্টেশন, চার্জিং স্টেশন (for battery vans), ট্রাক স্ট্যান্ড.

Roads and places the player can reach must connect so he can drive anywhere; there is no invisible wall except the world boundary (make the boundary a river — drowning is a funny respawn).

## 4. Terrain and roads (very important to Nur)

He asked for exactly this: **bumpy roads (এবড়ো খেবড়ো), up‑and‑down slopes (ঢালু, উঁচু‑নিচু), potholes, mud, dust.** Implement a real heightfield terrain, not a flat plane.

- World: a streamed open world of roughly **12 km × 12 km** (playable area; you decide the exact size after profiling), chunked (e.g. 128 m chunks), generated from a deterministic seed plus hand‑authored "district" templates so that the named places above exist at fixed positions. A hand‑authored **master map** (JSON/PNG masks) defines districts: village, bazar, town, char, forest, field, river, highway.
- Terrain: heightmap with gentle hills, embankments (বাঁধ) with roads on top, canals, ponds, river banks, flood plains. Roads follow the terrain with banking and cambers and **explicit roughness profiles per road type** (below).
- Road types, each with its own texture, width, bump amplitude, friction, sound, props:
  1. **Asphalt highway (পাকা সড়ক)** — fast, painted lines, median fences with ad panels, trucks/buses.
  2. **City road (শহরের সড়ক)** — Kushtia bazar: divider with yellow‑black kerb, apartments, buses, overpass/footbridge.
  3. **Brick road (ইটের সড়ক / খোয়া)** — village, small bumps, herringbone bricks.
  4. **Dirt road (কাঁচা রাস্তা)** — ruts, dust trail, puddles after rain.
  5. **Char / river road (চরের রাস্তা)** — undulating, sand, deep ruts, mud; slow.
  6. **Embankment/bridge (সেতু)** — narrow bridges over canals, wooden or concrete.
- Dynamic road damage: potholes with real wheel physics (jolt, steering kick), speed breakers, water‑logged sections after rain.
- Junctions: 3‑way and 4‑way, roundabouts (শাপলা chattar with a lily sculpture; a 3‑way with a black eagle statue), T‑junctions into side lanes.
- Props that must be instanced (MultiMesh): trees (mango, palm, banana, raintree, bamboo clusters), poles with sagging wires, fences, hay stacks, pots, signboards, banners, bus stops, tea stalls, parked vehicles, rubbish, dogs/cats.
- Shade forest sections, ponds beside roads (a van can fall in: funny respawn), canal bridges.
- Day/night cycle with sun, dusk haze, night street lights (sparse in villages), fog in the early morning (as in the videos), rain, and the occasional storm. Weather affects traction and visibility.

## 5. Vehicles

Three drivable tiers (the exact numbers come from Nur):

| | পা ভ্যান (pedal van) | পাখি ভ্যান (battery van) | অটো ভ্যান (auto van) |
|---|---|---|---|
| Power | legs (stamina) | battery motor (charge) | fuel/engine |
| Base top speed Nur specified | ~20 km/h | up to 40 km/h | 50–70 km/h |
| Final top speed after his "+50%" request | ~30 km/h | ~60 km/h | ~75–100 km/h |
| Horn | bicycle bell (টুংটাং) | electric "পিপ‑পিপ" auto horn | loud auto/truck‑style horn |
| Seats | 4 passengers | 7 | 7 |
| Crash handling | does **not** flip | can flip, damage | can flip, damage |
Make speeds data‑driven and make the on‑screen speedometer equal real speed.

Passenger seating for 7: 2 beside the driver, 1 between front and rear rows, 3 on the back bench; pedal van carries 4 (front‑left, front‑right, 2 rear). The vans are **flat‑bed three‑wheelers** like the photos in `reference/photos/web-ref_*` (thick wheels, painted floral/geometric deck, front basket on some, mudguards, seat for driver, passenger seat frame, headlight on the battery/auto versions, number‑plate area, back decoration text like "আমাকে ধাক্কা দিবেন না" / "ডাকে ধাক্কা দিবেন না"). Build them as proper low‑poly 3D models (≈6–10k triangles each) with separate wheels, steering handlebar, pedals/chain (pedal van), suspension bounce, body roll, working lights, animated driver and seated passengers. Vans must **match Nur's reference photos**; study each photo and copy the proportions and decoration style (bright painted decks in orange/blue/green/pink with triangles, flowers, dots).

Physics: custom **arcade raycast vehicle** (no heavy rigid‑body stacks on the phone). 3 wheels with suspension rays against the heightfield/road mesh, tyre friction by surface, load affects acceleration (each passenger adds weight, −4% acceleration as in the prototype), rollover when cornering too hard at speed (battery/auto only), pedal van stamina (leg‑burn bar), battery drain (battery bar), engine braking, handbrake slide on dirt, wheel contact must never sink into the ground or hover over dips; vans must follow bumps and slopes believably.

Vehicle **customisation/garage** is in section 8; vehicle **sound** is in section 13.

## 6. People

### 6.1 Look — realistic but light
Nur wants people to look like **real people, GTA‑San‑Andreas‑style low‑poly**: one joined body, not separate floating boxes. Not blocky, not chibi.
- Use the low‑poly body meshes in `assets/characters/bodies` (`male_lowpoly_body.obj`, `female_lowpoly_body.obj`, ~1000 triangles each, 5 parts so limbs can animate; pivots in the `*_pivots.json`). They were decimated from the CC‑BY "Lowpoly Basemeshes 2026" pack by Seifert; credit is mandatory. You may improve topology (knees, elbows, fingers, proper skeleton + skinning) in a LOD chain: **LOD0 ~2–3k tris (player/driver/close passengers), LOD1 ~1k tris (crowd within 40 m), LOD2 billboard/impostor beyond ~70 m**.
- Texturing method that already works: **orthographic front/back projection atlas** (1254×1254 layout, see `assets/characters/textures/ATLAS_LAYOUT.md`). `driver_munna_atlas_1024.jpg` (red shirt, his face/hair texture) and `driver_kudrat_avatar_atlas_1024.jpg` (baked from an Avaturn avatar) are working examples; `atlas_example_projection_sheet_original.png` is the layout of a sheet Nur received from an AI tool. You are free to replace this with a proper skinned mesh and proper UV unwrap if you keep **the same workflow for Nur**: *he gives you one or more photos (or a character sheet) per character; you produce the in‑game character*.
- Nur's own face/shirt textures: `user_face_texture_A.png`, `user_shirt_uv_texture.png` (his red shirt pattern pieces, sleeves, collar, back panel). Use them on his driver.
- Heavier models Nur sent (Avaturn avatars, businesswoman, survivor, shirts etc.) are **not** to be used as crowd members. Some have restrictive licences (see `LICENSES-AND-CREDITS.md`). The Avaturn dressed/body‑only GLBs are in `assets/characters/source-models/` only as appearance references or hero characters after the licence is checked.
- Variety is a goal: several body shapes (thin, average, heavy, old, short, tall), male and female, skin tones from fair to dark brown, dark hair, beards (some red/henna beards), lungi, white panjabi, shirt‑pant, burqa, hijab, saree, school uniform (students, generic, see 6.4), farmer with gamchha, rickshaw‑puller, shopkeeper, labourer, imam (white cap), election workers in party scarves.
- **In‑game character creator ("নিজের চেহারা")**: port the idea of `reference/web-prototype/khosh-maker.html`: pick a photo from the gallery (Android file picker, processed on‑device, never uploaded), crop the face, choose clothes/colours, preview the 3D character, save to `user://` and use as driver or passenger. Poster PNG export (name + title card) too.

### 6.2 The player's drivers (only the player's chosen driver carries these names; no NPC driver may use them)
- **মুন্না** — default, friendly young driver (red shirt, black pants textures supplied).
- **কুদরত** — second driver (avatar texture supplied: black tee, jeans, blue sneakers).
- **জ্বালা** — old man, grumpy, scolds passengers.
- **সবুজ** — rides the blue‑frame **pedal van with front basket**.
- **শহীদ** — heavy build, wears lungi.
- **ফকর** — thin and tall.
- **মুতাস্সিন** — new driver.
Each driver has a small Bengali personality line set (greeting, complaint about fare, reaction to crash). Show a cinematic name card at the start of a run (driver name + nickname, e.g. মুন্না — "দৌলতপুরের শাহেনশাহ", কুদরত — "হর্নের বাদশা", জ্বালা — "মেজাজি চাচা", সবুজ — "ঝুড়িওয়ালা ওস্তাদ", শহীদ — "ভারি ড্রাইভার", ফকর — "লম্বু ওস্তাদ", মুতাস্সিন — "নতুন রক্ত").
Nur will later supply **one photo set per driver and per important passenger**; every character must be defined in data (`characters/*.json`: name, body, atlas, clothes, voice, personality) so adding a character never needs code changes.

### 6.3 Passengers
- They stand at roadside spots, **wave to stop**, board when the van slows next to them, pay **on drop‑off**, thank or grumble. They have a destination (Bengali place name) and a fare.
- **Fares:** Daulatpur ⇄ Godown bazar is **৳১৫ each way**; more routes by distance (design a fare table, e.g. village hop ৳১০, to Kushtia ৳৫০+, luggage/extra passengers adds). Occasional jokes: "চাচা, ভাড়া তো ১০ টাকা ছিল" / "ভাড়া বাড়ছে, মিয়া!".
- Tip system by smoothness: grade **A** (almost no damage during ride) +৳৫, **B** +৳২, **C** 0.
- **Combo:** consecutive drop‑offs within 70 s give +10% per step, max +50%.
- **VIP passengers** (মন্ত্রী সাহেব, চেয়ারম্যান সাহেব, কনের বাবা, বরযাত্রী প্রধান, ডিসি সাহেব): bigger, ×3 fare, time limit; on time +৳৮০ bonus, late +৳২০.
- **Named rare passengers**, each appears at most once per play session: পলাশ, সোহান, মাজিদুল, দেলোয়ার, মারুফ, রাব্বি, নাহিদ, খুশবুর (দোকানদার), জুনাইদ, সেলিম, রহমান, হাসান, হোসাইন, আব্দুল্লাহ. Each has one short funny voice line.
- A **student passenger in school uniform** may wait near the school. *Design rule from the owner's earlier jokes, now removed:* no flirting, winking, romance, or "free ride" gag involving any character in school uniform. Treat students as ordinary, polite passengers who pay normally.
- Passengers can fall off if the van flips or turns too fast (small stars, ragdoll, they complain). Never graphic.

### 6.4 Crowds and ambient life
Villagers walking and chatting, farmers, kids playing near ponds, women with baskets, men at tea stalls, shopkeepers calling out, rickshaw/van pullers resting, students, goat/cow/dog herds crossing the road, chickens, crows, egrets over fields. Cars/people must obey simple rules (keep to side, jump away from a fast van, curse in Bengali). The **chaos ("কেওয়াস")** of real Bangladeshi roads is a core feature: overtaking on the wrong side, sudden stops, horns everywhere, vans stopping without notice, buses squeezing.

Budget: ≤ 30 pedestrians active within 50 m on low‑end (LOD + pooling), ≤ 12 on‑screen NPC vehicles.

---

## 7. Core gameplay loop and systems

**Loop:** wait/drive → spot a waving passenger (marker + minimap pin) → stop → they board → drive over rough roads while avoiding chaos → drop at destination → fare + tip + combo → spend money in the garage → unlock bigger van / new routes → free roam, missions, events, multiplayer.

Systems (all data‑driven JSON, so Nur can ask for new routes/jokes without code changes):
1. **Money (টাকা)** saved on device; HUD "৳ ১২০".
2. **Damage score ("ক্ষতির হিসাব")**: running total of ৳ damage you cause (stalls, bamboo fences, signboards, crates, parked rickshaws). Show as a big comic popup number when you crash something (inspired by the idea of a "damage counter" in other games; use **your own name, fonts, colours and animation**).
3. **Charging stations (চার্জিং দাগ)** for battery vans: a marked blue pad beside the road with a lightning icon; stop on it (speed ≈ 0) and the charge bar refills with a zap sound; HUD arrow and distance (e.g. "⚡ চার্জ ২৪০ মি ⬆") shows the nearest one when charge is low; at 0% the van crawls at 35% speed. Pedal van uses **stamina ("দম")** instead of charge; resting refills it.
4. **Boost (⚡ / Shift)**: +35% top speed, +60% acceleration, wider FOV, whoosh sound, drains charge fast. Upgrades reduce drain.
5. **Sound bomb (💥 "শব্দবোমা")**: 9 s cooldown, shockwave ring, startles pedestrians/animals within ~16 m (they jump and run), slows NPC vehicles. Funny, non‑lethal.
6. **Horn**: bicycle bell / auto horn / deep truck horn by vehicle (+ garage horns: "প্যাঁ‑প্যাঁ হর্ন", "ট্রাকের গম্ভীর হর্ন").
7. **Look back (👀)** while held.
8. **Thief mission:** a motorbike snatcher flees with a bag; chase and bump him (+৳১০০, headline).
9. **VIP mission** (6.3), **Daily tasks** (3 random per day, each +৳৩০): "৫ জন যাত্রী নামান", "৳১২০ আয় করুন", "একজন চোর ধরুন", "২ মিনিট নির্বিঘ্নে চালান", "একজন VIP পৌঁছে দিন", "৩ বার শব্দবোমা মারুন".
10. **Rush/Wanted‑like pressure meters** (own design): "ভিড়ের চাপ" (crowd rush hour when many passengers wait, fares ×1.2), "মেজাজ মিটার" (passenger mood falls if you drive rough), "জরিমানা" (traffic‑police fine if you drive the wrong way on a highway or run over props repeatedly — show a funny police‑van chase, never violent).
11. **Wrong‑way warning**: "⛔ উল্টো লেনে!" on highways.
12. **Races & challenges**: checkpoint races between villages, time trials with other vans, "গোডাউন থেকে দৌলতপুর ১০ মিনিটে" delivery challenges, cargo mode (carry rice sacks/jackfruit/furniture — loads shift on bumps and can fall).
13. **Mini‑events**: wedding procession blocking the road, cow crossing, flood water, storm with falling tree, market day jam, rain.
14. **Meme popups**: short comic‑strip style text bursts for crashes ("ধপাস!", "ঠাস!", "হায় হায়!") in your own bold Bengali comic font — never reuse any other game's wording/layout wholesale.
15. **News ticker** along the bottom (red "খবর" tag) with scrolling funny headlines (examples to seed): "দৌলতপুরে ভ্যান‑জ্যামে মন্ত্রীর গাড়ি আটকা, মন্ত্রী নেমে হাঁটা দিলেন", "চরের রাস্তায় গর্ত গুনতে গিয়ে গণিতবিদ নিখোঁজ", "পুকুরে নামা ভ্যান ফিরে এলো, সাথে একটি রুই", "ভাড়া নিয়ে তর্ক: চাচার রায়, ১৫ টাকা, ব্যস!", "শাপলা চত্বরে ছাগলের মিছিল, দাবি: ঘাস ফ্রি", "চার্জ শেষ! পাখি ভ্যানের চালক ঠেলে নিলেন ২ কিমি", "মিছিল দেখে ট্রাকও থেমে গেল". Generate more (200+), plus events inject specific headlines.
16. **Accident newspaper card** ("দৈনিক ভ্যান বার্তা" — newspaper masthead): small corner note during play; full‑screen on game over: headline, driver name, damage amount, silly quote. Examples: "ভ্যান উল্টে চালক নিরুদ্দেশ", "বড় যানের ধাক্কায় ভ্যান ছিটকে, চালক হাসপাতালে" (no blood).
17. **Game over:** collision with a bus/truck at speed, or drowning. Respawn at last checkpoint/home with a small money penalty.
18. **Camera:** chase (default), far chase, hood/driver view, look‑back. Smooth, no clipping through roadside props.
19. **Minimap:** GTA‑style round map with road lines, passenger pins, charging stations, shops, landmarks; tap to enlarge to a full map; compass; route line to destination.
20. **Pause, sound/music toggles, graphics quality, language digits, controls layout** in a ☰ menu.

## 8. Garage, money and modifications

A persistent **garage (গ্যারেজ)** with a pocket of money. Items (some are locked "শীঘ্রই" until you build them — build them all across milestones):
- **Upgrades:** battery capacity (3 levels, ৳৬০/১২০/২০০), engine speed +8% per level (৳৮০/১৬০/২৬০), tyres, suspension, brakes, seat comfort (tip bonus).
- **Cosmetics:** deck paint (random + chosen palettes), floral/geometric decals, back‑board text editor (phrases like "আমাকে ধাক্কা দিবেন না", "মা‑বাবার দোয়া"), garlands, tinsel, LED lights, bumper stickers, new horns (৳৪০ প্যাঁ‑প্যাঁ, ৳৯০ ট্রাকের হর্ন).
- **Utility mods:** **election loudspeaker/microphone van** (প্রচারণার মাইক: earns money passively while driving with no passengers; plays campaign slogans of a *fictional* candidate), **music player in the van** (play the player's own audio files and bundled royalty‑free tracks; Nur can choose a local file), cargo racks, passenger canopy, **plough blade on tractor‑style vans (ট্র্যাক্টরের ফাল)** that digs furrows in fields for money, taxi sign.
- **Fun power mods** (stylised, cartoon): **jet engine**, **helicopter rotor**, **rocket engine** (short boosted flights with big dust/flame effects, fuel limited), **missiles** and **driver gun** for the special **"মজার মোড" arena/missions only** against rival vans/crates/targets, *not* in the normal open world against pedestrians, marchers, banners or real persons. Effects are cartoon (stars, bounce, smoke), no blood, no corpses. Add a settings toggle "মজার অস্ত্র বন্ধ" (default off for the first session).
- **Vehicle unlocks:** pedal van → battery van → auto van → trucks/CNG tuk‑tuk as bonus vehicles (drivable, with their own sounds) → bus (late game).
- **Driver switch** between মুন্না…মুতাস্সিন, each with perks (e.g. কুদরত's horn radius bigger, শহীদ heavy = stable but slow, ফকর light = fast but flips easier).

## 9. Elections, posters, politics (Bangladesh street atmosphere)

The roads are plastered with **election posters, banners (ব্যানার), festoons, flags, loudspeaker rallies, symbol cut‑outs (চেয়ার, নৌকা‑like fictional symbols), wall graffiti**. This is the true flavour of a Bangladeshi union‑parishad election season.
- Banners shown in the prototype are Nur's own local reference images (`reference/photos/election-banner_*`): "মোহাম্মদ পলাশ — চেয়ারম্যান পদপ্রার্থী", "মোছাঃ লামিয়া লাম নীলিমা — চেয়ারম্যান পদপ্রার্থী", "মোঃ নুর ইসলাম — ৫নং ওয়ার্ডের মেম্বার পদপ্রার্থী, ১০নং দৌলতপুর ইউনিয়ন পরিষদ নির্বাচনে". Real people appear: keep these only as **neutral roadside decoration**. Add a setting "বাস্তব ব্যানার" (on by default for Nur's builds; **off by default for any public release**, replaced by fictional candidates) and never involve these real persons in crashes, jokes or violence.
- **Marches (মিছিল):** 40–50 walkers with banners, drums, flags, shouting; **bike rallies** (motorbikes honking, boys cheering). Leaders use *fictional* comedy names: মন্টু মাস্টার, মুন্ডু চেয়ারম্যান, কানু মেম্বার, ঝন্টু মিয়া, হাবিব সরদার. Slogans must be generic and harmless ("জিন্দাবাদ! জিন্দাবাদ!", "ভোট দিন, ভাত দিন"). Marches block roads and cause jams; player may honk/wait/take a detour; pushing through gives angry shouts and fines, never casualties.
- Do not depict any real political party's real symbols, real leaders, hate speech, religion‑based jokes or violence against any group. Fictional parties with colour schemes of your own.
- Election day atmosphere events: polling‑centre queues, police checkpoints, "জনসভা" with stage and loudspeaker, torch procession at night.

## 10. Fighting (ফাইটিং) and the "no gore" rules

- Street arguments and cartoon brawls between adult NPCs (shouting, pushing, slapping with comic effects, crowd gathers, "থামেন! থামেন!"), and optional **fight events** the player can join/stop; player can **hop out** and use simple melee (push, slap, dodge) in short mini‑games with fun reaction animations. Stars/dust clouds, no blood.
- Characters hit by a van are **bumped/ragdolled and then stand up angrily** (limit ragdoll count to ≤ 6 simultaneously; pool them). Occasional minor injury headlines in the newspaper card, never gore.
- No fights involving school‑uniform characters or children. No political or religious violence. No real persons.
- Make a **parental/teen‑safe toggle** (default on) that disables weapon mods and strong effects.

## 11. Reference games and what to learn from them (inspiration only)

- **"Baper Rasta (বাপের রাস্তা)"** — a browser game Nur loves; he wants *his* game to make people like it in the same way. Learn the *design lessons*: instant start, strong Bengali comedy voice, memorable HUD with charge bar, "stop on the marked spot to charge" ("দাগে থামেন, চার্জ হবে"), horn/bomb/brake/gas controls, combo meter, VIP/thief/wanted/rush mini‑systems, garage/pocket, task list, cinematic title cards, comic onomatopoeia popups, a damage counter, a lively minimap. Reference screenshots are `reference/photos/baperrasta-or-streetview_06…10`. **Do not copy its branding, name, text, images, audio, level layouts or code.** Use your own art, sounds, names, UI shapes and colours. Its author's personal social media is *not* to be used by us; Nur will provide **his own** Facebook/Instagram/TikTok links for buttons in the menu.
- **Cycling / bike games:** study how good ones handle pedalling feel, stamina, leaning, slopes (uphill slows you, downhill speeds you), and cadence audio. Apply to the pedal van.
- **Open‑world / car‑driving games (GTA San Andreas feel, Forza Horizon/Need for Speed free‑roam, Indian Bikes Driving 3D, Car Simulator style mobile games):** free roam, minimap, mission markers, traffic, day/night, garage, radio. A reference mobile racing screenshot is `reference/photos/web-ref_*` (the highway racing HUD).
- Nur wants graphics "অনেক সুন্দর" — colours do the heavy lifting: saturated, warm, painterly textures with believable shapes (not cartoon blobs).

---

## 12. Multiplayer over Bluetooth (ব্লুটুথে একসাথে খেলা)

Goal: 2–4 phones play together in the same world **without internet**.
- **Transport:** write a Godot Android plugin (Kotlin, `GodotPlugin`) around **Google Nearby Connections** (`Strategy.P2P_CLUSTER`, which uses Bluetooth/BLE/Wi‑Fi automatically, offline) as primary; provide a **classic Bluetooth RFCOMM** fallback (`BluetoothServerSocket` / `BluetoothSocket`) and a **Wi‑Fi hotspot/LAN ENet** fallback for phones without Play Services. Handle Android 10 (ACCESS_FINE_LOCATION), Android 12+ (BLUETOOTH_SCAN, BLUETOOTH_ADVERTISE, BLUETOOTH_CONNECT), Android 13+ (NEARBY_WIFI_DEVICES) runtime permissions with clear Bengali permission explanations.
- **UI:** "ঘর খুলুন" (host) / "ঘরে ঢুকুন" (join), nearby list with player names, ready button, disconnect handling.
- **Modes:** co‑op free roam (shared passengers and money split), **race** (checkpoints), **passenger competition** (who earns more in 5 minutes), **chase thief together**, **bump/horn** fun interactions, quick Bengali chat phrases ("থামো!", "সামনে জ্যাম", "ভাড়া কত?", "হা হা হা").
- **Sync model:** host holds the master seed, time of day, weather, event schedule and passenger spawns; each client owns its van and sends transform + velocity + steering + horn at 10–15 Hz; others interpolate; NPC traffic is simulated deterministically from the seed on each device (only snapshots of key NPCs/passengers are synced). Keep packets tiny (< 200 bytes per update).
- Test two Godot instances locally via ENet before testing Bluetooth.

## 13. Audio — real recordings, not synthesised beeps

Nur said the synthesised vehicle sounds I made in the web prototype **do not sound like real vehicles** and he wants proper sounds found on the internet.
- **Task for you (you have internet; the chat assistant who wrote this did not):** search and download **CC0 / CC‑BY / royalty‑free‑for‑games** recordings (Freesound filtered by licence, OpenGameArt, Pixabay Sound Effects, Mixkit, Sonniss GDC game‑audio bundles, BBC sound effects only if the licence allows, Wikimedia Commons, Zapsplat free tier with attribution). Write every file into `assets/audio/AUDIO_LICENSES.csv` (file, source URL, author, licence, changes). Reject anything non‑commercial‑only, unclear, or ripped from games/films/songs. The full wish‑list with Bengali/English search terms is in `assets/audio/SOUND_WISHLIST.md`.
- **Engine loops** (low RPM → high RPM crossfaded, pitch‑shifted by speed): pedal van = chain/freewheel clicks, tyre on brick, creak; battery van = electric motor whine + tyre noise (rising pitch); auto van/CNG tuk‑tuk = real small two‑stroke/four‑stroke engine; truck/bus = diesel. Tyre/road noise per surface (asphalt hiss, brick rumble, dirt crunch, mud squelch, puddle splash, gravel); suspension thumps; body creaks; wind.
- **Horns:** bicycle bell, auto horn (পিপ‑পিপ), truck air horn, bus pressure horn, CNG horn.
- **City/village ambience layers:** market crowd murmur, shopkeepers' calls, tea stall clink, mosque azan as **distant respectful ambience at the right times only** (never mocked, can be disabled), crows, roosters, cow/goat, frogs and crickets at night, rain, thunder, wind in palm leaves, distant train/boat, generators, wedding loudspeaker music far away.
- **Voices:** record‑quality Bengali voice lines are better than TTS. Put a `assets/audio/voices/<character>/` folder per character: Nur (a TikTok creator) and friends can record them later (WAV/OGG). Until then use Android TextToSpeech `bn-BD` as fallback and log missing lines in a report so Nur can record them.
- **Music:** upbeat Bangla‑flavoured royalty‑free tracks (dhol/tabla/harmonium/bansuri loops) + the player's **own music files** chosen from storage (🎵). Do not ship copyrighted songs.
- **Mixing:** buses (Master, Engine, SFX, Ambience, Voice, Music, UI), ducking of music under voices/horns, distance attenuation, doppler for passing vehicles, reverb in narrow bazar lanes. Mono ≤ 64 kbps OGG for ambience, keep audio total < 40 MB.

## 14. Graphics, art direction, performance

- **Art direction:** warm saturated colour, realistic proportions, hand‑painted textures with grain and dirt, normal‑map‑free (low‑end). Think "realistic mobile racing game with Bangladeshi colours". Dusty golden‑hour light, mist mornings, deep green palms, red brick, rusty tin, hand‑painted signboards in Bengali typography.
- **Budgets (low‑end profile):** 30 fps target, ≤ 150 draw calls, ≤ 150k visible triangles, ≤ 1 GB RAM, textures ≤ 1024² (ETC2/ASTC compressed, atlas‑packed), a single baked sun with **cascade‑free shadow only near the player** (or blob shadows on low), no per‑pixel lights except van headlights at night (fake with additive cones). Mid/high profiles: 60 fps, more props, better shadows, SSAO‑free.
- **Tricks you must use:** chunk streaming on a background thread, MultiMesh instancing for vegetation/props, impostors for far trees, LOD for buildings (box → detailed), occlusion culling by chunk, texture atlases for shop fronts, vertex‑colour tinting for variety, baked AO into vertex colours, object pooling, frame‑time governor that auto‑drops quality when FPS < 25 and thermal throttling is detected.
- **Quality tiers:** Auto‑detect GPU/RAM at first launch ("কম / মাঝারি / বেশি") with a manual switch in settings.
- **Vehicles/characters** more detailed than world props; keep a *consistent* stylised realism across everything.
- All models you create must be **real 3D meshes with materials**, not sprites; for the world create them procedurally in GDScript or with `bpy` (headless Blender via pip) if available; save the source scripts in `tools/` so models are reproducible.

## 15. UI and controls

- **Bengali text:** use Godot `Label`/`RichTextLabel` with Noto Sans Bengali; verify conjuncts (যুক্তাক্ষর) render correctly (ক্ষ, জ্ঞ, শ্র, ন্দ, স্ত্র) on a real device build. Provide a font‑check scene in milestone 0.
- **Touch layout (landscape only, rotate warning in portrait):** left bottom ◀ ▶ steering (with optional tilt steering), right bottom ▲ gas / ▼ brake‑reverse, secondary buttons 📢 horn, ⚡ boost, 💥 sound bomb, 👀 look back, ☰ menu; large hit areas, haptic feedback, adjustable positions/size, left‑hand mode. Gamepad and Bluetooth keyboard support (arrow keys/WASD, Shift boost, B bomb, H horn, Q look back, P pause).
- **HUD:** speed (km/h), money, damage score, battery/stamina bar, passenger count with icons, current destination + distance, boost/bomb cooldown, minimap, weather/time, news ticker, cinematic driver card, combo/VIP/thief pills.
- **Menus:** title (animated van on a rural road), "শুরু করো", garage, daily tasks, driver select, multiplayer, settings (graphics, sound, controls, digits, safe mode), credits (**must list CC‑BY authors**), social buttons (Nur's Facebook / Instagram / TikTok — links left empty in `config/social.json` until he provides them), "ওয়েবসাইটে খেলুন" is *not* needed.
- Onboarding in 30 seconds with Bengali pop‑up hints, no long tutorials.

## 16. Save data, settings, analytics

Local JSON save (money, upgrades, owned items, unlocked drivers/vans, tasks, stats, settings, created characters) with version number and safe migration; autosave every 10 s and on pause. No accounts, no ads in the first versions, no analytics SDKs; keep a local crash/FPS log file Nur can share (`user://logs/`).


---

## 17. Technical architecture (Godot 4, GDScript, plus Kotlin plugin)

Suggested project layout (adapt, but keep it clean and documented):
```
project.godot                 # Compatibility renderer, landscape, Android perms
/game
  /autoload   Game.gd Save.gd Settings.gd Audio.gd Net.gd Events.gd
  /world      WorldGen.gd ChunkManager.gd Terrain.gd RoadNetwork.gd Props.gd Districts.gd Weather.gd TimeOfDay.gd
  /vehicles   Van.gd (raycast vehicle) VehicleDef.gd Wheel.gd VanBuilder.gd NpcVehicle.gd
  /characters Human.gd Crowd.gd Ragdoll.gd Voices.gd Creator.gd
  /gameplay   Passengers.gd Fares.gd Missions.gd Tasks.gd Garage.gd Mods.gd Fights.gd Elections.gd News.gd
  /ui         Hud.tscn Minimap.gd Menus/ Fonts/
  /net        (Kotlin plugin wrapper) Lobby.gd Sync.gd
/data         vans.json characters/*.json routes.json shops.json headlines.json fares.json palettes.json strings_bn.json
/assets       models/ textures/ audio/ fonts/
/android      plugins/ (Nearby/Bluetooth AAR source) build/
/tools        mesh builders, atlas baker, decimator, audio license checker, perf harness
/tests        headless tests (road continuity, fare table, save migration, packet encode/decode)
/.github/workflows android.yml
```
Key rules:
- **Data‑driven:** vans, characters, routes, jokes, headlines, shops, fares live in JSON so new content needs no code.
- **World generation** is deterministic from a seed + district masks; chunks stream in/out within a radius that depends on the quality tier; keep a continuity test that fails if two connected road chunks mismatch in position/height/tangent.
- **Roads** are splines with generated meshes (width, shoulders, camber, bumps from per‑type noise), junction templates, and a navigation graph used by NPC traffic and the minimap route line.
- **Physics:** custom vehicle (ray‑cast wheels) on a `StaticBody3D`/heightfield collision per chunk; NPC vehicles and pedestrians are **kinematic path followers**, swapped to physics/ragdoll only on impact; hard caps on simultaneous physics bodies.
- **Characters:** `Human.gd` builds from `characters/*.json` (body + atlas/skin + clothes + accessories + voice); LOD chain; walk/idle/sit/wave/argue/fall‑down/stand‑up animations (generate procedurally if no mocap).
- **Determinism for multiplayer:** all gameplay randomness uses seeded RNG streams keyed by chunk id/time.
- **Profiling harness:** a headless scene that flies the camera along a loop and logs frame time, draw calls, memory; run it in CI on the software renderer for regressions and on a real device manually.
- **Testing without a phone:** run Godot under `xvfb-run` with Mesa software GL to take screenshots of key scenes (title, bazar, village, night, rain, garage) and attach them to each build so Nur can see progress even before installing.
- **Code quality:** typed GDScript, small scripts, README per folder, no dead code, no secrets in repo.

## 18. Build and delivery (GitHub → APK)

Nur compiles through GitHub. Provide:
1. `.github/workflows/android.yml` (a starting template is in this pack; verify and fix it): container `barichello/godot-ci:4.3` (or newer), import project, create a debug keystore, write Godot editor settings for the Android SDK path and keystore, `godot --headless --export-debug "Android" build/van-gari-debug.apk`, upload the APK as an artifact named `van-gari-debug-APK`, attach screenshots and the perf log. Trigger on push to `main` and manual `workflow_dispatch`.
2. A second job on tags `v*` that builds a **signed release AAB + APK** from keystore secrets (`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`) and publishes a GitHub Release. Document in Bengali‑friendly steps how Nur creates these secrets (you may write `docs/RELEASE-BN.md`).
3. Export presets (`export_presets.cfg`): package `com.nurislam.vangari`, name "ভ্যান গাড়ি", min SDK 29, target SDK = latest Play requirement, architectures `armeabi-v7a` and `arm64-v8a`, landscape sensor, immersive mode, permissions only for Bluetooth/Nearby/gallery as needed, adaptive launcher icon (a painted van on a green‑yellow background).
4. Keep the repo under GitHub size limits: use **Git LFS** for large binaries (audio, textures, models) and keep the debug APK < 150 MB.
5. Version scheme `0.<milestone>.<build>`; show the version on the title screen.

## 19. Milestones (build, push, deliver an APK for each)

Always finish a milestone with: a working debug APK, updated `CHANGELOG.md` in Bengali (short, friendly), screenshots, a list of what Nur should test on his phone, and known issues.

- **M0 – Foundations & proof (the tripwire):** repo, Godot project, CI producing an APK that opens on Android 10; Bengali font check scene; performance prototype: 2 km of streamed terrain with bumps, 300 instanced trees, a raycast three‑wheeler, 20 LOD people, day/night; measure on low‑end profile. Decide engine (Godot or fallback).
- **M1 – Drive:** pedal van + battery van + auto van with proper physics, wheel contact, bumps/slopes, camera, touch controls, speed, horn, basic sounds.
- **M2 – World slice:** Doultakhali → Godown bazar → Daulatpur with the named landmarks and shops, all road types, junctions, bridges, ponds, day/night, minimap.
- **M3 – People & passengers:** realistic low‑poly humans with textures (Munna, Kudrat, crowd variety), boarding/dropping, fares, tips, combo, named passengers, VIP, thief.
- **M4 – Traffic & chaos:** NPC buses/trucks/CNG/rickshaws/bikes, animals, crowds, accidents, ragdoll bumps, game over, newspaper card, ticker, damage score, wrong‑way and fines.
- **M5 – Elections & events:** posters/banners everywhere, marches, bike rallies, loudspeaker events, storm/rain/flood, polling‑day events.
- **M6 – Economy:** garage, upgrades, cosmetics, driver switch, daily tasks, saves.
- **M7 – Audio pass:** real recorded engine/horn/ambience/voices integrated with the full mix; license CSV complete.
- **M8 – Mods & fun mode:** jet/heli/rocket, missiles/gun (fun mode only), plough, mic van, music player, cargo.
- **M9 – Multiplayer:** Nearby/Bluetooth lobby and sync, race and co‑op modes, tested on two real phones (document the test).
- **M10 – Polish & release:** graphics tiers, performance tuning on low/mid/high phones, accessibility, onboarding, settings, crash‑free, store assets, AAB, privacy policy page text, credits screen.

## 20. Legal, licensing and safety (keep a clean record)

- Maintain `LICENSES-AND-CREDITS.md` and an in‑game credits screen. **Mandatory credits:** "Lowpoly Basemeshes 2026" by Seifert (CC BY 4.0) and "Low‑Poly Male Body" by Tidominer (CC BY 4.0) (and any other CC‑BY asset you use).
- **Do not use** these files Nur uploaded unless you verify the licence yourself and it allows embedding in a distributed game: `low_poly_humanoid.glb` (Sketchfab Standard licence), `realistic_male_character__survivor.glb` (Sketchfab Standard), `female_rigged_base_mesh_catwalking_free.glb` (Sketchfab Standard); the businesswoman and shirt models are CC‑BY but 195k–275k triangles (useless for phones). The Avaturn avatar files must be checked against Avaturn's terms; Nur's textures (faces, shirt sheets) came from sources he did not name — ask him to confirm he has the right to use them in a published game, and always keep real people's photos **only with their consent**.
- Real people (election candidates, friends) must be treated respectfully; see section 9. Provide a way to blur/replace real faces/banners before public release.
- Children: no minors in sexual, romantic, violent or comedic‑humiliation contexts; school‑uniform characters are ordinary passengers only.
- Respect religion: azan and mosque only as respectful ambience; no jokes about religion.
- Privacy: no data leaves the device except Nearby/Bluetooth packets to the other player; photos stay local.

## 21. What only Nur can provide (ask once, in Bengali, collected in a short checklist; do not block the build)

1. Photos / character sheets for each driver and notable passenger (front face, side face optional, clothes). Use the pipeline in `assets/characters/textures/ATLAS_LAYOUT.md`.
2. His Facebook / Instagram / TikTok links for the menu (`config/social.json`).
3. Voice recordings (optional), local music files (optional).
4. A real Android phone test report after each milestone (screenshots / short screen recordings / FPS feeling).
5. Confirmation of rights for the textures and for real‑person banners; decision on whether to publish on the Play Store (needs a Play developer account and signing key).
6. Approving fare table, route names, jokes and new names.

Communication style with Nur: short, warm, simple Bengali; explain what changed and what to test; be honest about anything not verified on a real phone; never overclaim.

## 22. Appendix — facts and data to copy into JSON

**Speeds (m/s in the prototype):** pedal 8.4, battery 16.5, auto 27 (≈30/59/97 km/h). Keep adjustable.
**Pedal van seats 4; others 7.** **Weight penalty:** −4% acceleration per passenger.
**Fares:** Daulatpur↔Godown bazar ৳15 each way; VIP ×3; tips A +5, B +2, C 0; combo +10% per step up to +50% within 70 s; daily task reward ৳30; thief ৳100; VIP on time +৳80, late +৳20.
**Garage prices:** battery ৳60/120/200; speed ৳80/160/260; horn প্যাঁ‑প্যাঁ ৳40, ট্রাক ৳90; mic ৳80; repaint ৳20.
**Drivers:** মুন্না, কুদরত, জ্বালা, সবুজ, শহীদ, ফকর, মুতাস্সিন (names reserved for the player's driver only).
**Rare passengers (once per session):** পলাশ, সোহান, মাজিদুল, দেলোয়ার, মারুফ, রাব্বি, নাহিদ, খুশবু, জুনাইদ, সেলিম, রহমান, হাসান, হোসাইন, আব্দুল্লাহ.
**March leaders (fictional):** মন্টু মাস্টার, মুন্ডু চেয়ারম্যান, কানু মেম্বার, ঝন্টু মিয়া, হাবিব সরদার.
**People looks:** lungi, white panjabi, shirt‑pant, burqa, school uniform; dark hair, beards (some red), skin from fair to brown.
**Wording used in the prototype (reuse the humour, improve it):** "আমাকে ধাক্কা দিবেন না", "জিন্দাবাদ! জিন্দাবাদ!", "হায় হায়! গাড়ি গেল!", "চাচা, ভাড়া তো ১০ টাকা ছিল, ১৫ টাকা কেন?", "ভাড়া বাড়ছে, মিয়া!", "চার্জ শেষ! ধীরে চলছে — চার্জ স্টেশনে থামুন", "চোর! ব্যাগ নিয়ে পালাচ্ছে — ধাক্কা দিয়ে ধরুন!".
**Known web‑prototype bugs to *not* reproduce:** wheels sinking into the road or floating on dips, houses/trees appearing on junction side‑roads, the Kushtia road snapping back, char‑road height jumps in dips, NaN/frozen HUD after a bad frame, passengers floating, jittery camera.
**Reference index:** see `reference/INDEX.md` for every photo/video and what it shows.

**Definition of done for the whole project:** Nur installs the APK on an Android 10+ phone, it opens in under 8 seconds, shows a beautiful Bengali title screen, he drives a three‑wheel van through bumpy, hilly, crowded, recognisable roads of his home area with real‑sounding vehicles, picks up and drops passengers for fares, sees election banners and marches, causes funny chaos, upgrades the van, switches drivers with realistic characters, and plays with a friend over Bluetooth — smoothly, with no WebView, no website, and no copied assets.

Now begin: create the repository structure, write `CLAUDE.md` rules into your working notes, set up CI, and complete **Milestone 0**. Report to Nur in Bengali when the first APK is ready to install.
