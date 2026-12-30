# Saving Rose — Build Plan

## Game Summary
- **Game Name:** Saving Rose
- **Genre & Look:** Side-scrolling (left-to-right) colorful retro arcade shooter inspired by *Space Impact*, set across 10 parts of a Titanic-style ship.
- **Goal:** Steer Jack through each part of the ship, defeat the invading enemies and giant sea-monster boss, and save Rose on every level (Levels 1–10).
- **Controls:** Jack follows the mouse cursor and auto-fires continuously.
- **Enemies & Bosses:** Ghosts, pirates, and sea creatures as mini enemies, with a giant sea-monster boss at the end of each level.
- **Power-Ups:** Defeated enemies randomly drop glowing power-ups (more damage, extra bullets, laser beam, or a few seconds of shield immunity). Jack's active power-ups reset after each level is cleared.
- **Pacing & Scaling:** 10 levels, each with ~30–45 seconds of mini-enemy waves followed by a boss fight. Enemies get harder bit by bit each level (slightly more health, speed, and numbers), balanced so every level stays fair and winnable through dodging and power-ups.
- **Lives & Game Over:** 3 lives. Losing all 3 lives shows a Game Over screen with **Retry Level** and **Restart from Level 1**.
- **Leave for Later:** More levels beyond 10, sound effects/music, and saved high scores.

## Technical Rules
- One single file called `index.html` containing all HTML, CSS, and JavaScript.
- No external libraries, frameworks, downloads, image files, or sound files.
- Everything is drawn on the HTML5 `<canvas>` (and Web Audio API if sound is added later).
- Must run offline by double-clicking `index.html` (no server, no install).

---

## Step 1 — First Playable
Build `index.html` with the core *Space Impact*-style action on a colorful retro Titanic deck scene. Jack smoothly follows the mouse cursor inside the play area and automatically fires shots to the right. Mini enemies (ghosts, pirates, and sea creatures) enter from the right, flash when hit, and disappear when defeated. No lives, score, bosses, level switching, or end screens yet.

### Acceptance Checks
- [ ] Double-click `index.html` and confirm the game opens right away in the browser showing Jack on the left and a scrolling ship background.
- [ ] Move the mouse around the game area and confirm Jack follows smoothly (staying inside the screen) while automatically shooting to the right.
- [ ] Line up Jack's shots with incoming ghosts, pirates, and sea creatures and confirm they flash when hit and disappear when defeated.

---

## Step 2 — The Full Game
Add all 10 distinct parts of the ship (Promenade Deck, Grand Staircase, Dining Saloon, Cargo Hold, Boiler Room, Engine Room, Wireless Room, Lifeboat Deck, Flooded Corridor, and Ship's Bow) with high-contrast visuals so Jack, enemies, and bullets clearly stand out against every background.

Each level runs a ~30–45 second wave of shooting enemies followed by a giant sea-monster boss with a health bar. Opponents get harder **bit by bit** from Level 1 to Level 10 (gradual increases in enemy health, movement speed, and wave size), computed and tuned so every level stays fair and clearable with good dodging and power-ups.

Defeated opponents randomly drop **power-ups** that Jack can fly into to collect:
- **Damage Up** (stronger shots)
- **Multi-Shot** (extra bullets per volley)
- **Laser** (fast, piercing energy beam)
- **Shield** (a few seconds of full immunity to hits, shown as a glowing bubble around Jack)

All of Jack's power-ups **reset back to normal** when a level is cleared (as well as on retry/restart).

Visual polish to make the game look beautiful while staying crisp and readable:
- **Living ship atmospheres:** gentle ambient particles tailored to each deck (twinkling stars & ocean spray on open decks, golden dust motes in the Grand Staircase & Dining Saloon, rising embers in the Boiler Room, steam puffs in the Engine Room, electric sparks in the Wireless Room, and rising bubbles in the Flooded Corridor).
- **Juicy arcade feedback:** glowing power-up capsules with clear icons, floating pickup & score pop-ups (such as `DAMAGE UP!`, `MULTI-SHOT!`, `LASER!`, `SHIELD!`), active power-up indicators in the HUD, animated shield bubble, dramatic boss defeat bursts, and celebratory floating hearts & sparkles during the Jack & Rose reunion.

Add Jack's 3 lives (with brief blink invulnerability after getting hit) and a score counter. Defeating the boss on **each level (1–10)** opens a **Level Victory screen** showing Jack has saved Rose on that deck — with a **Next Level** button for Levels 1–9, and a **Final Victory** screen with **Play Again** after Level 10. Losing all 3 lives shows a **Game Over** screen with **Retry Level** and **Restart from Level 1** buttons that cleanly reset everything.

### Acceptance Checks
- [ ] Survive a level's enemy wave (~30–45 seconds) and confirm a giant sea-monster boss appears with a health bar; defeat it and confirm a **Level Victory** screen appears showing Rose saved (with celebration sparkles/hearts), plus a **Next Level** button that moves to the next part of the ship (and a **Final Victory** screen with **Play Again** after Level 10).
- [ ] Defeat mini enemies until a glowing power-up drops, fly Jack into it, and confirm a pop-up label and HUD badge appear while the upgrade visibly activates (more damage, extra bullets, laser, or a glowing immunity shield); then clear the level and confirm Jack's weapon/power-ups reset back to normal on the next level.
- [ ] Let enemy shots hit Jack 3 times (when not shielded) and confirm lives drop from 3 to 0 and the **Game Over** screen appears.
- [ ] Click **Retry Level** and confirm the current level restarts with 3 fresh lives, normal weapons, and no leftover enemies or shots; then click **Restart from Level 1** and confirm it resets back to Level 1 with score at 0 and 3 lives.

---

## Step 3 — Ready to Share
Polish `index.html` so it is ready to share: set the browser tab title to **Saving Rose**, add a short on-screen controls line (`Move mouse to steer Jack • Auto-fire is on`), add a tidy credits line, and show a friendly **"Best on a computer"** message whenever the game is opened on a narrow/phone-sized screen.

### Acceptance Checks
- [ ] Check the browser tab to confirm it reads **Saving Rose**, and verify that the controls line and credits line are clearly visible without blocking the gameplay.
- [ ] Shrink the browser window to phone width (very narrow) and confirm the friendly **"Best on a computer"** message appears; widen the window again and confirm the game returns and is playable.
- [ ] Close the tab, double-click `index.html` fresh, and confirm everything loads and plays cleanly on its own.