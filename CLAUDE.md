# CLAUDE.md — standing rules for this project

- The master specification is `PROMPT.md`. Re‑read the relevant section before every milestone. If something in your plan contradicts it, follow `PROMPT.md` and tell Nur why in the changelog.
- Native Android game, Godot 4 (Compatibility renderer), Android 10+. **Never ship a WebView or an HTML game.**
- Communicate with Nur in short, simple, warm **Bengali** (he is not a programmer). Never claim something works on a phone unless it was actually tested on a phone; say what you tested (headless, software GL screenshots, CI) and what he should test.
- Respect licences. Every third‑party asset gets a row in `LICENSES-AND-CREDITS.md` or `assets/audio/AUDIO_LICENSES.csv`. Never copy from "Baper Rasta" or any other game.
- No gore, no sexual content, no content sexualising or ridiculing school‑uniform/child characters, no political or religious violence, no real persons in crashes or jokes.
- Data‑driven content (JSON). Typed GDScript. Small files. README per folder.
- Commit small and often; push after every milestone; the GitHub Action must stay green and produce the APK artifact.
- Performance budgets in PROMPT §14 are hard limits for the low‑end profile.
- Keep `CHANGELOG.md` (Bengali) and `docs/TEST-CHECKLIST-BN.md` (what Nur should test on his phone) updated at every milestone.
