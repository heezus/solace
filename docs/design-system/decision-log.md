# Decision Log

Newest at the top. Each entry: what we decided, why, and what it replaces.

| Date | Decision | Why | Replaces |
|---|---|---|---|
| 2026-09-29 | First playable: the stone-age loop plus a lite 9-node tech tree, ending at the Bronze Dawn era gate. See 08-first-playable.md. | the project owner: "your pick with a lite tech tree". | — |
| 2026-09-29 | Art: clean vector in an Advance Wars-style look: flat saturated colors, bold outlines, chunky toy-like units, strong faction colors, a readable grid. | the project owner chose vector and named Advance Wars as the look he loves; Claude can generate vector art itself. | — |
| 2026-09-29 | Engine: **Godot** (free, runs on Mac). | Claude is the primary builder; Godot scenes and scripts are plain text and tests can run headless. Unity and Bevy were considered. | — |
| 2026-09-29 | The greater enemy is **the Bloom**: a living, alien growth that consumes worlds. It completes the triad of machine (Kith), light/magic (Lumen) and life (Bloom), and can become a third tech tree later. | the project owner wanted a thematic third element; he picked the biological/alien option. | — |
| 2026-09-29 | The player's people are **the Kith** (working name, may revisit). | the project owner: "Kith is good for now." He likes short, real, earthy words; made-up fantasy names were rejected. | — |
| 2026-09-29 | The game's title is **Solace**, the same as the planet. | the project owner's call. | — |
| 2026-09-29 | The star refugees call themselves **the Lumen**; the player's people call them **the Starfallen**. | the project owner liked both and let Claude pick; using both adds an outsider-vs-insider layer. | — |
| 2026-09-29 | The planet is named **Solace**. | the project owner's pick: hopeful at first, ironic once the ship lands. | — |
| 2026-09-29 | The player chooses how to treat the refugees (trade, conflict or a mix), and that choice steers which prestige layer they reach. | the project owner picked "Your choice" on topic 12. | — |
| 2026-09-29 | Tone shifts as you climb: hopeful and curious in the stone age, turning ominous once the refugee ship lands and the hunters draw near. | the project owner picked "Shifting"; it pairs with prestige resets. | — |
| 2026-09-29 | The star fell twice: shards fell ages ago (the rare magic traces), and the main refugee ship crashes mid-game (the major discovery). | the project owner chose "both" on topic 10. | — |
| 2026-09-29 | The magic rivals came from a fallen star: refugees who wield magic, fleeing a greater enemy. That enemy is the future third adversary from space. | the project owner: a star makes magic a rival and sets up a third adversary later. | Ley lines / ruins / living crystal options |
| 2026-09-29 | Prestige has three layered resets, chosen by progress and how much magic is in play: Exodus (low magic, carries knowledge), Cataclysm (magic overreach, relics survive), Time loop (deepest layer, only the player remembers). | the project owner wanted all three depending on progress and magic; the ordering is our proposal. | — |
| 2026-09-29 | Plan for a prestige / reset system from the start. | the project owner asked for it; he loves incremental and idle games (idle was dropped as a genre on 2026-12-11, see the bottom). | — |
| 2026-09-29 | Magic appears only in small, sparing traces until a major discovery opens the magic tree. | the project owner's call on when magic appears. | — |
| 2026-09-29 | The game starts in the stone age. | the project owner's answer to topic 7: the longest climb. | — |
| 2026-09-29 | Perspective: top-down 2D. | the project owner's answer to topic 6; also the most realistic scope for a first game. | — |
| 2026-09-29 | Tech progresses in eras, from simple beginnings to super advanced, Civ-style. | the project owner asked for it; backed by 225h in Civilization V. | — |
| 2026-09-29 | The factory operates on a single planet. | the project owner's answer to topic 5; it leaves room for a possible third, alien faction later. | — |
| 2026-09-29 | The player starts on the tech side. Magic is the strange discovery. | the project owner's answer to topic 4. | — |
| 2026-09-29 | Magic and tech are rivals with separate tech trees. The player starts in one, discovers the other, and bridging them reshapes the tree. | the project owner picked both "Rivals" and "Discovery" on topic 3. | — |
| 2026-09-29 | Setting: a blend of magic and technology. | the project owner's answer to topic 2 ("Blend for sure"). | — |
| 2026-09-29 | Core genre: automation with a complicated, interdependent tech tree. The project owner wants all three hooks: designing it, watching it run, and reaching the next stage. | His answer to topic 1; backed by 500+ hours in Factorio, Satisfactory and Timberborn. | — |
| 2026-09-29 | Shape the game one small topic at a time, using the Steam data as evidence. No full pitches up front. | the project owner prefers a granular approach. | Early pitches (pitches.md) |
| 2026-09-29 | Keep a living design system in this folder as the source of truth for the game's universe. | Stay canonical as ideas pile up. | — |

## 2026-09-29: Playtest fixes (the project owner's first playtest)
- **Population comes from food.** Kith grow while 3 food per Kith is stored (one every 15s) and leave when there is no food. Every hut or workshop needs one Kith. (the project owner: "the amount of population should be based on food.")
- **Flour for research is never eaten.** The Kith keep back whatever flour an unresearched tech still needs.
- **Onboarding:** an 8-step goal panel, a labeled bottom bar, locked buttons that say what they need, tooltips that say what each item is for, and a color per tech with Needs and Leads to chips.
- **Next (the project owner's ask):** distance matters. Kith walk to gather and haul, and hand-placed roads double their speed. Defaults: haulers go through the Camp, and Kith take jobs automatically.

## 2026-09-29: Branching tech tree v3 (was v2)
- The project owner wants the tree "more intricate and branching" and drawn "with arrows". The design is in 09-tech-tree.md: 18 techs in 4 lanes, two parents from different lanes per tech, and one optional side branch (Pack Frames).
- Arrows follow the Solace visual design mockup: parent-colored lines, solid when met and dashed while needed, laid out as a map from left to right.

- v3, after the project owner's "maybe just need more tech. Let's be creative. Tighten all of it":
  - 30 techs in 5 lanes. Lore (Storytelling, Ochre, Star Lore, Megaliths, Calendar) is the fifth lane.
  - 9 techs are optional side branches.
  - Star Lore is hidden and revealed by clicking the Strange Stone.
  - Two techs take either of two parents.
  - Bronze Dawn needs Grindstone, Storehouse, Roads, Granary and Calendar.

## 2026-09-30: the project owner's standing answers and the Bronze Dawn era
- The project owner: build the stone age plus the Bronze Dawn era. Tune a first stone-age run to about 20 minutes. Claude may merge PRs to main once CI is green. No sound yet.
- Bronze Dawn is designed in 10-bronze-dawn.md:
  - Themes are metal and distance: Copper is near, and Tin is rare and far away.
  - Seven new systems, one per tech: the map grows east under fog, ore, 2-Kith mines, smelting, carts, tool wear, and the Watchtower.
  - The era tree has 16 techs.
  - It ends on "The Falling Star", a cliffhanger before the Lumen crash. The crash itself is era 3.

## 2026-09-30: Visual design defaults (design thread)
- **Tech tree panel:** drawn as a transit map. Lanes are rows, tiers are columns, and arrows are routed orthogonally through channels. Unmet arrows rest as faint dashes, and hovering lights the full chain. Spec: mockups/tech-tree-v3.md.
- **HUD:** raw and made goods in fixed-width chips, food shown as time left, and a path drag tool with a ghost preview. The selection panel shows trip distance and time, and status pills point at their building. Spec: mockups/hud.md.
- **Sprites:** every stone-age v3 and Bronze Dawn piece exists as a 32px SVG in mockups/sprites/.
- **New tokens:** path, road, soil, fog, hill, copper, tin, bronze, positive, card-done, card-locked, gate and gate-bg.
- Claude picked these while the project owner was away. He can revise any of them.

## 2026-09-30: Genre conventions pass (the project owner's playtest 2)
- The project owner: "so many ideas based on other games mechanics that are just things you come to expect." His specific asks: resource flow he can see, demolish, crossing water, fog of war, green and red +/- rates in the top bar, and a settlement center.
- 11-conventions.md lists 13 conventions in priority order, with Claude's defaults:
  - The Camp becomes the Hearth. Dwellings go within 6 tiles of it.
  - A Wooden Bridge on river tiles unlocks with Haulers. Roads no longer cross rivers.
  - Demolish refunds 50%.
  - Fog starts 6 tiles out from the Camp.
  - Autosave every 60s.
- This takes priority over new Bronze Dawn content.

## 2026-09-30: Playtest 2 visuals (design thread)
- Every good in the top bar shows its net rate underneath, green (+) or red (−). Hovering a good explains where it comes from and where it goes.
- Selecting a workshop draws animated flow arrows to and from the Hearth.
- The Camp becomes the **Hearth**, the settlement center. Dwellings must go within 5.5 tiles of it, and new Kith appear there.
- Fog of war clears within 9 tiles of any building.
- Demolish is a tool (X) and a panel button. It refunds half and leaves rubble briefly.
- Rivers block walking until Roads (bridges) or Rafts. Stepping Stones are only an idea.
- There are now two tech tree looks: A (the colorful transit map, the default) and B (a calmer research board with icons and gold hover chains). The project owner picks.
- Spec: mockups/hud-playtest2.md.
- Reconciled with mockups/hud-playtest2.md (2026-09-30). The game uses these, and the spec's visuals are adopted otherwise:
  - **Hearth ring:** radius 6 tiles, not 5.5.
  - **River crossing:** a Wooden Bridge, drawn with tile_bridge_wood.svg and unlocked by Paths & Haulers. Rafts stays the late side tech. Stepping stones aren't used for now.
  - **Fog:** starts 6 tiles around the Hearth. Buildings reveal 3 tiles and Kith reveal 2, and Scouting adds 2 to both.
- The tech tree keeps Option A (transit map) until the project owner picks.

## 2026-09-30: Playtest 3: tools as multipliers, a steady bottom bar, and research board B
- **Tools become the multiplier system.** the project owner: flint tools felt "pointless after a while", but "a fun multiplier aspect" appealed to him.
  - Each working Kith takes one tool from the stockpile and works **+50% faster** while holding it.
  - A tool wears out after 40 jobs, so tools are a steady demand on flint and wood, not a one-off.
  - The top bar shows how many workers are equipped, e.g. "Tools 3/5 Kith".
  - Hand gathering keeps its x2.
  - This is the base of a multiplier ladder: Flint Tools, then Stone Axe (Wood x2), then Bronze Tools in era 2 (+100% and they last longer). Later upgrades stack on top the same way.
- **Traversal:**
  - Roads and a Wooden Bridge over the river.
  - **Mountain pass:** a road may be laid on a Rocks tile for 3 Stone. It clears the rock into a pass, so rocky ridges become shortcuts.
- **Bottom bar:**
  - Fixed-width buttons, so labels never shift with the numbers. Costs move to tooltips and the placement preview.
  - Grouped into tabs: Homes, Gathering, Workshops, Logistics, Lore. Craft by hand gets its own small group.
- **Tech tree:** Option B, the calm research board from mockups/tech-tree-v3.md, replaces the transit map. The project owner said the lines "bleed/overflow and aren't readable".

## 2026-09-30: Adopted from the research thread (research/mechanics-and-tech-trees.md)
- **Adopted now:**
  - **Multiplier math shown in the building panel**, e.g. "10/min x Tools 1.5 x Standing Stone 1.15 = 17/min". Bonuses are grouped into Speed and Yield: they add within a group and multiply across groups. Ochre and Megaliths become x2 with a smaller radius or a narrower target, not small percentages.
  - **Research queue:** click a far tech to set it as the goal, and its missing chain is queued. The queue has 3 to 5 slots, plus a "Ready to research" list.
  - **Blocked tiles name their tech:** hovering the river says "Cross with a Wooden Bridge (Paths & Haulers)", and hovering rocks says "Cut a pass with a Road".
- **Next pass:**
  - **Eurekas:** a related action halves a tech's cost, with the hint shown on the card.
  - **Research paid for with each tier's own goods.**
- **Later:** prestige resets that automate the era you just finished.

## 2026-09-30: Tech tree v4 approved
the project owner approved mockups/tech-tree-v4.md. It uses the board B style with sprite icons, rewires about 10 links so each prerequisite makes sense, and reorders the lanes to Fiber, Stone, Land, Hearth, Lore. The era gate moves to tier V. The code thread applies it to 09-tech-tree.md and the game.

## 2026-09-30: Knowledge is progress (agreed direction)
- The project owner: "Awesome i love that progress idea. Except we do want the map to change." What the Kith know is the real progress, and each era adds one new way of learning. The details are in 12-knowledge-is-progress.md.
- **Stone age:** teach by doing, in its small version. The first time you do a job kind by hand (3 times), a Kith learns it and takes over. It will be built after the current polish PR.
- **Era 3:** deciphering the Lumen glyphs and expeditions.
- **Time loop:** the map is regenerated, and only knowledge carries over.

## 2026-09-30: Keeping the design system in sync
- The project owner asked how the docs stay in sync. Rule: every new page, including those under mockups/ and research/, gets a link in README.md and an entry here the same day. README now indexes the mockups and research pages and has a current status line.

## 2026-09-30: Tech tree v4 built
- Built as a data change in `scripts/data.gd`: the 10 corrected links, lanes Fiber, Stone, Land, Hearth, Lore, the v4 columns, and the gate after Tier V. The board's lines route themselves from that data. 48 links, 11 of them skip a column, and the tests check that no line runs under a card.
- Stone Axe is now on the critical path, because Farming and the Water Wheel need it. Bronze Dawn needs 18 techs, and the other 10 are side branches. A test checks that the `side` tag matches.
- The board is 1492 px wide, so at 1280 px it scrolls sideways by about one tier and opens on the frontier. Stone Axe gets a drawn axe icon, and Baking keeps its bread icon.
- 09-tech-tree.md now documents v4 as built.

## 2026-09-30: Three perspectives (idea, not canon)
- 13-three-perspectives.md writes up the project owner's "play as each faction" idea. It isn't canon yet. It asks two things of the code now:
  - Keep faction names and faction data in data files, not in engine code.
  - Keep a profile save (persistent knowledge) separate from each run's save.

## 2026-09-30: Stone age pacing tuned with a test bot
- A headless bot (`tests/autoplay.gd`) plays the stone age by the rules: it clicks by hand, researches the Bronze Dawn route in order, and builds huts, homes, workshops and roads as the chain needs them. The test suite runs it on maps 1 to 3 and fails if Bronze Dawn takes under 8 or over 25 simulated minutes.
- Target is 12 to 16 minutes. On maps 1 to 8 it now wins in 14.0 to 16.4 minutes, 15.2 on average. Before tuning it took over 25 minutes, held back by stone, clay and flour.
- Data changes in `scripts/data.gd`:
  - Masonry 40 → 25 Stone. Water Wheel 20 → 10 Stone. Grindstone 30 → 20 Stone. Paved Roads 60 → 40 Stone. Stone Axe 15 Flint + 20 Wood → 10 + 15.
  - Bronze Dawn: 40 Brick, 30 Flour, 40 Rope, 100 Stone → 30, 20, 30, 60.
  - Twine Post: 3 Fiber per Rope → 2. Kiln: 2 Clay per Brick → 1.
- Map: two gravel tiles now sit 4 tiles east of the Hearth, so flint is in sight at the start. The Stone Axe needs flint early.
- A real playtest should check the feel, since a human plays neither as fast nor as steadily as the bot.

## 2026-09-30: From Hands to Haulers (the project owner's playtest 4)
- The project owner: the clicking-to-automation jump felt disconnected. He asked to split techs into smaller pieces and to scale click yield and tech costs.
- 14-hands-to-haulers.md defines one arc per resource:
  - Hands: gather it by hand 10 times and a Kith learns it (teach by doing).
  - Taught: its hut unlocks.
  - Dispatched: click the hut to send one trip that brings back a bundle.
  - Automated: after Paths & Haulers the hut loops, and a click rushes a building.
- Click yield is base x tool x rank. Gathering and workshop techs get optional ranks I to III, each costing 2.5x the last. Tech costs scale by tier and are paid in the previous tier's goods.

## 2026-09-30: The Storehouse is its own tech (the project owner's playtest 4)
- The project owner: the tech tree "isn't following and unlocking items like a warehouse", and "i do like the warehouse idea and that will help with pacing". Paths & Haulers used to unlock the Storehouse without its card saying so, and nothing said the Dwelling needs no research.
- **Storehouse** is now a Tier IV tech in the Fiber lane. It needs Paths & Haulers and Masonry, unlocks the Storehouse building, and **Bronze Dawn needs it**, so it is on the critical path (19 techs). Bronze Dawn was picked over Paved Roads because "roads need a warehouse" doesn't read; "the settlement needs stores before bronze" does. Its cost follows Tier IV (see the tuning entry below).
- Paths & Haulers' card now reads "Road, Wooden Bridge".
- The **Dwelling stays free**, and the build bar marks it "Always available". Gating it behind Foraging would only add a step before the first home.
- A test now fails if a building or recipe names a tech that doesn't exist, can be placed before its tech, or is missing from its tech's card summary.
- 09-tech-tree.md is updated: 29 techs, 51 links.

## 2026-09-30: Hold to harvest
- The project owner: "instead of a click to harvest its a hold to click... since its upgradable that might be better." You gather by holding on a tile, and a ring fills over it (1.0s base). Tools shorten the hold (Flint Tools 0.7s, Bronze Tools 0.4s) and ranks raise the yield. Learning a resource takes 10 harvests.
- Bug: the bottom-bar tabs shared the harvest click cooldown. UI clicks are never throttled.

## 2026-09-30: Job titles for Kith
- The project owner: "Rename our workers to their appropriate jobs." Each working Kith now shows a job title: Woodcutter, Quarrier, Knapper, Forager, Thatcher, Reaper, Digger, Fisher, Collier, Roper, Potter, Miller or Hauler. The titles appear in tooltips, the building panel and the top bar job counts. "Kith" stays the people's name. The list is in 07-glossary.md.

## 2026-09-30: Architecture plan (the project owner's question)
- The project owner asked whether to refactor into compartmentalized subsystems. Yes. 15-architecture.md defines 13 blocks with interfaces: Data, World, Economy, Research, Buildings, Kith, Pathing, Fog, Bonuses, Story, Sim, UI and Save/Profile.
- Rules: commands go down and events come up as signals, blocks never touch each other's variables, and faction names stay in data files.
- Testbench: a unit fixture per block, interface assertions, a signal monitor, the bot as the system-level test, and CI failing on any printed error.
- Refactor: 9 small steps, each its own PR. Step 0 records a golden snapshot (the bot's win time and a state hash on 3 seeds), and every later step must reproduce it exactly.
- Starts after the in-flight branch lands.

## 2026-09-30: Haulers need roads; window resize bug
- The project owner: researching Roads and Haulers made haulers start working on their own, and he thinks hauling should require a road. Default: a hauler serves a building only if a road connects it to the Hearth or a Storehouse. A building with no link shows "Needs road". Written up in 14-hands-to-haulers.md.
- Bug: the game window seems to resize at random. The likely cause is the top or bottom bar wrapping as its text changes, which changes the map's fit scale. Fixed by giving the bars stable sizes.

## 2026-09-30: Fiber comes from Reeds
- The project owner: "fiber might need its own resource. fold that in so its canonical." Fiber used to come from plain grass, the ground under everything, so it felt sourceless.
- **Reeds** are a new map resource. Reed beds grow in clusters on grass beside water. A Kith learns them by hand like any other resource, and the Thatcher in a Gatherer's Hut cuts them. Bare grass yields no fiber. The Twine Post stays the consumer.
- Map generation always places reeds within reach of the Hearth. A placeholder sprite is used until mockups/sprites/reeds.svg lands.
- Updated: 07-glossary.md, 08-first-playable.md, 11-conventions.md and 14-hands-to-haulers.md.

## 2026-09-30: Reeds become Flax
- The project owner: "flax is better or something that isnt water specific." Reeds are renamed **Flax**, and the water requirement is dropped. Wild flax grows in clustered patches on open grassland, and map generation places it like berries. A flax patch is always within reach of the Hearth.
- Everything else stands: the Thatcher cuts flax for fiber, bare grass gives none, and the Twine Post is still the consumer. The sprite is mockups/sprites/flax.svg, replacing reeds.svg.

## 2026-09-30: Hands to Haulers as built, and the pacing retune
- Built on the `hands-to-haulers` branch from 14-hands-to-haulers.md: teach by doing (10 harvests), hut trips (a bundle of 3 harvests, up to 3 queued, shown as pips), automation after Paths & Haulers, rushing (a click finishes a working building's cycle, then a 5s cooldown), and hold to harvest.
- **Yield** is base x tool x rank. Flint Tools shorten the hold (1s to 0.7s) rather than multiplying yield, and the Stone Axe is x3 Wood.
- **Ranks II and III** are on nine techs, and each costs 2.5x the rank before:
  - Gathering techs add +1 to their item's base per rank: Foraging (Berries), Knapping (Flint), Masonry (Stone), Stone Axe (Wood), Farming (Grain), Ochre (Clay).
  - Workshop techs add +25% Speed at their workshop per rank: Cordage (Twine Post), Fire (Charcoal Pit), Pottery (Kiln).
  - 14 said later ranks would be cheaper. They cost more, so a rank is a choice, not a default.
- **Tech costs scale by tier.** Each tech's total cost sits in its tier's band: I 10–20, II 25–60, III 80–150, IV and V 200–400, Bronze Dawn 500–700. Made goods are only charged a tier or more after the tech that makes them. The full table is in 09-tech-tree.md.
- **Haulers need roads**, as built:
  - A building is linked when it touches a road whose network touches the Hearth or a Storehouse, or when it stands right beside one of them.
  - Haulers wait at a depot and walk that depot's roads only. An unlinked building shows "Needs road" and works as it did before Haulers.
  - Haulers favour stopped buildings (starved or full) at a third of the distance, so far huts aren't starved.
- **Roads cost 2 Wood**, not 1 Stone: a timber trackway. They can go through Forest, felling the trees. A pass through Rocks still costs 3 Stone.
  - Once roads were mandatory, they were eating the Stone every tier needs. And a hut in a forest clearing could never be linked.
- Other tuning:
  - Haulers carry 10, and 20 with Carrying Poles.
  - The Kiln and the Charcoal Pit make 2 per cycle.
  - Bronze Dawn costs 80 Brick, 60 Flour, 80 Rope, 100 Stone, 100 Charcoal and 160 Wood.
  - Every map now puts a 3-tile flax patch, a 3-tile berry patch and a 3-tile rock outcrop near the Hearth.
- **Pacing:** the bot lays roads to every hut and workshop. It wins on maps 1 to 8 in 13.6 to 18.2 simulated minutes, about 15.5 on average. Maps 1 and 5 are the slow ones: map 1 is short of stone, and map 5's clay is far off.
- **Not yet checked:** a human playtest of the feel.

## 2026-09-30: architecture refactor, steps 0 to 6
- **Every step is its own PR and must reproduce the golden snapshot** (win times 1053 s, 894 s and 857 s, same state hashes). Steps 0 to 6 all did, and were merged once CI was green.
- **Blocks are reached directly** (`state.tech_tree`, `state.town`, `state.people`, `state.story`) instead of through new GameState methods, because gdlint caps a class at 40 public methods. GameState keeps property pass-throughs for old callers until step 8.
- **Cross-block side effects stay in GameState**, in their old order (for example what happens when a tech completes, or when a building is torn down). They move only when a signal can carry them without changing event order.
- **Faction words moved to data.** The "eaten by" source, the leaving message and the tool-wear source are constants in `data/`, so block logic has no faction words.
- **Kith job titles moved** from the Workers module into the Kith block, since their inputs (what each Kith has learned, the buildings) live there.
- **Story is a listener.** It records story ids from signals (`tech_researched`, `learned`, `trip_started`, `shard_found`) and never calls another block. Blocks never call it.
- **Open for step 8:** the work cycle (`_tick_building` and friends) still lives in GameState because Bonuses, Hands, Roads and Workers take the whole GameState as an argument.

## 2026-09-30: architecture refactor, steps 7 and 8
- **Signals.** Research, Buildings and Kith emit signals (`tech_researched`, `built`, `demolished`, `born`, `left`, `learned`, `trip_started`, `announce`). `Sim._init` wires them in one place, with method references so nothing leaks. A small monitor in the tests asserts which signals fired.
- **Save.** A versioned run save and a separate profile save exist as plumbing only. The profile holds the story ids in order (the future Chronicle) and the items learned, nothing else. Dictionary order is kept in saves on purpose, because road networks and hauler picks depend on it.
- **Sim.** GameState was renamed `Sim` and reduced to ten commands. The work cycle moved to `work.gd`.
- **Golden.** The bot still wins at 1053 s, 894 s and 857 s on maps 1 to 3, with identical state hashes, after every step.

## 2026-09-30: look and scale approved
- **The project owner approved mockups/look-and-scale.md** ("Apply it"): 48 px tiles, a 2x2 Hearth, Kith at 0.7 tile, a 1016x676 map viewport, fog without ghost icons, a warm cocoa and cream UI palette with four accents, a small ghost Demolish button and a Kith-orange Tech tree button.
- **Queue:** third PR, after the newcomer starvation fix (PR 1) and the UI/UX list (PR 2). Smarter maps run in parallel and rebase after PR 1.

## 2026-09-30: Look and scale approved
the project owner approved mockups/look-and-scale.md after the newcomer playtest: 48 px tiles, a 2×2 Hearth, a bigger map viewport, warm cocoa and cream UI, and four accents (Kith orange, gold, moss, alert red). Fog shows no ghost icons. Design system tokens updated the same day.

## 2026-09-30: newcomer fixes, playtests 1 to 3 (PRs 15, 17, 18, 19)
- **Food warning and a steady top bar (PR 15).** The food warning fires 60 s before stock runs out (cleared at 120 s), a goal teaches berries, and the top bar has a fixed height with named chips so the map never moves.
- **A hut works one resource (PR 17).** Each Gatherer's Hut has a focus, preset to the truly nearest resource (food wins ties while food is short), with one click to change it. Why: a hut beside berries used to gather mostly wood. The range highlight, hover text and trip line show only the focus.
- **Growth needs steady food (PR 17, PR 19).** A new Kith needs stock of at least 2 x Kith plus a reserve, and food income over the last 30 s at least equal to what everyone eats. Hand-gather bursts do not count as income. Why: the Kith used to grow to the housing cap on the starting berries and then starve.
- **Click to send (PR 19).** A hut with no road only works when clicked. The goals, hut card and low-food toast now say so, and a pulsing "click" badge shows on a hut that is waiting. No free first trip was needed: both newcomer bots (one follows the goal text, one clicks only one of two huts) keep every Kith and never hit zero food on maps 1, 4 and 8. The margin for a player who clicks once and stops entirely is thin, so the playtester's rerun is the real check.
- **Road goal.** It needs Paths & Haulers researched and a road that really links a worker building to a depot. A building beside the Hearth no longer counts.
- **Haulers.** Idle haulers spread over every depot with road-linked buildings, because workshops around a Storehouse were never served (map 1 never won).
- **Golden re-pins** (separate commits): 743, 900, 817 s after PR 17, then 783, 992, 1005 s after PR 19. Bot pacing stays 13.0 to 18.4 min on maps 1 to 8.
- **UI/UX defaults (PRs 16 and 18).**
  - Build cards say what is missing in plain text ("Need 4 Wood", "Discover Gatherer's Hut") with sprite pips, and story cards stay hidden until revealed.
  - Building details live only in the docked Info panel, with Collect, Pause and Demolish pinned under its scroll area so a tall card can't hide them.
  - One verb, "Discover". "Hearth" replaces "camp" in player text.
  - Toasts stack, and a message log keeps them (L).
  - The research board opens on "Next steps" with a "Whole board" toggle, and opens whole once 8 or more techs are discovered. Hover lights one hop.
  - Skill toasts read "learned to gather flint".
- **Open:** idle Kith stack on the Hearth and hut workers vanish inside the hut (partly addressed by the Kith drawn beside their hut); the new look PR covers the rest.


## 2026-10-01: New look applied (branch `look`, base 92f711b)
- **Scale.** Tiles are 48 px. The Hearth is drawn 2x2 from hearth.svg at 96 px but keeps its one-tile sim footprint, so rules, balance and the golden (783, 992, 1005 s) are untouched. Kith are drawn at 1.5x the old sprite (about 0.7 tile tall). Fog draws flat warm land with a faint hatch, a one-tile soft edge and no ghost icons or diamond.
- **Map view.** At 48 px the 36x22 world is larger than the window, so the map now scrolls: arrow keys or WASD, middle-drag, mouse wheel zoom (32, 48 or 64 px, default 48), Home centres on the Hearth. Map text, pills and badges stay a constant screen size.
- **Palette.** Cocoa bars #3b2a24, panels #4a372e, cards #6a4c3b, cream text #f6ead7. Four accents: Kith orange #e76f51 (Tech tree, selected tabs, speed), gold #ffd166 (current goal, hover, ranges), moss #7fb069 (done, good), alert red #d64550 (warnings, Demolish while active). Grass #9bb85c, forest #3f7d3a, fog #5b5046. Radius 8, 2 px dark outlines.
- **Buttons.** Tech tree is the one filled button (Kith orange). Demolish is a small 40 px ghost icon at the far right of the build bar (new demolish_tool.svg) and turns red only while active.
- **Text.** Minimum 14 px everywhere in the HUD, and a layout-pass check enforces it. Resource chips show icon, count and rate with the name in the tooltip. Locked cards show only their reason.
- **Defaults taken where the spec was silent or inconsistent.**
  - The HUD bars are 113 px (top, reserved for the Kith block's three note lines at 14 px) and 108 px (bottom), not 52 and 72, because 14 px text and 13 goods do not fit in less. The map view is therefore about 1016x579, not 1016x676. The alert pills became 16 px red badges inside each tile, so they can never overlap.
  - "Kith at 0.7 tile" was read as the figure height, with a 1.5x sprite.
  - The mockup's "head bigger than body" is not in the SVG, so Kith keep their current proportions.
  - Camera, zoom and pan were added because the spec's tile size needs them. A one-line hint toast explains the keys.
  - The Hearth hover target and build ring use the 2x2 drawing, the sim still sees one tile.
- **Tests.** Play and layout passes updated only for intended geometry (scrolling view, view size, min text). Windows 1280x800, 1600x800 and 1100x700 all fit.

## 2026-10-02: playtests 4 and 5, smarter maps (PRs 20, 21, 22)
- **Famine fallback (PRs 20 and 21).** Idle Kith, and Kith whose hut only waits for a click, forage berries near the Hearth on their own when food would run out within 200 s (never in the first 120 s unless the warning is up; stops at 300 s of food). They walk up to 16 tiles. It keeps them fed, not growing: foraged and hand-gathered food never count as income. The click-once newcomer now never drops below the starting 10 berries on maps 1, 4 and 8, also with far berries. The project owner's card on idle foraging was answered by building the recommended option.
- **Births need steady food.** The buildings' food must cover eating for a 35 s hold counted over a 30 s window, counted up while covered and down while not. One trip is never enough. The growth note says the fix: "research Paths & Haulers and link huts by road", then "a hut on a road feeds the Hearth on its own".
- **Warning.** It fires at 2 minutes of food left. Only the Food box ring flashes, and its words stay readable (4.5:1).
- **Click bubbles.** Food huts hide the bubble while food is comfortable. Other huts keep it, because before haulers only a click brings their goods.
- **Status pills** are placed in rows below, above and sideways and never overlap a pill, badge or building. With no room, the building draws a "!" and the alert stays on its card.
- **Goals panel** shows the current goal and the next one, with finished ones as a header count.
- **Smarter maps (PR 22).** A height map tilted toward one of eight directions, a river edge to edge from high to low (1 wide, then 2, sometimes a tributary or fork), a ridge of rock with gaps, wetness from the river, forest on wet ground, grain on low mid-wet land, berries at forest edges, flax on open grass, clay on the inside of bends and gravel on the outside. The Hearth sits on dry lowland near the river, with a floodplain for the Water Wheel. Maps are rerolled on a fixed seed sequence until fair, including at least 7 Rock and 8 Grain within 12 tiles. Pacing: maps 1 to 8 in 12.9 to 15.1 min, all 40 test seeds win in 12.4 to 17.3 min. Golden: 872, 854, 771 s.
- **Open question for the project owner:** a player who builds Twine Posts before any hut can put every Kith in a job, so a hut stays unstaffed and growth stalls with no food income. The famine fallback and growth note still point at the fix. Say if a free Kith should always be kept for the first hut.


## 2026-10-02: playtest 6 polish (branch `polish-6`, base d7eec03)
- **Goals count.** The header was showing the index of the first undone goal, so skipping one early goal hid later progress ("Goals 1/22" after a hut, Dwelling, Pit and Post). It now counts every done goal in any order. The panel still points at the first goal not done.
- **Opening toasts.** One toast (the welcome line plus the camera keys) instead of two, and the toast stack now grows up from the bottom of the map view, so it no longer hides the forest at the top of the lit area.
- **Growth note.** The top bar's food note ("Needs steady food to grow...") waits until a hut and a Dwelling stand. Starving and "No room" show as before. The bar keeps its reserved three-line height. The building cards and the Kith tooltip are unchanged.
- **Build cards.** A locked card's reason starts beside the sprite (it was under it) and wraps to two lines at most, or shows just the tech name. The missing-items line is plain: "Need 10 Wood" or "Need Wood, Stone", then "Need 3 items"; no "+1" codes. The layout pass checks that card text never overlaps other text or the sprite.
- **Demolish** has a "Demolish" label next to the hammer and a tooltip: "Demolish: click a building to remove it (X). Refunds half."
- **Info panel.** An empty grass tile says it can be built on and lists what can be gathered within 3 tiles. The blank Hearth in playtest 6 was a capture artifact: the Hearth's blurb is on the docked card above the Info text, and the log only recorded the Info label. The layout pass already checks the blurb shows once.
- **Click bubble.** At 5:40 the famine fallback was on (food under 200 s, held until 300 s) and the berry hut's own worker was the forager, yet the bubble asked for a click because only the "comfortable food" case hid it. A food hut now also hides the bubble while its worker is foraging. Wood and stone huts still ask, since their goods only come by click. The pill sits 12 px above the hut, clear of the roof and the trip dots.
- **Golden** unchanged (872, 854, 771 s). No rules, balance or pacing changed.

## 2026-10-02: Bronze Dawn stage 1 built (branch `bronze-1`, base d7eec03 then eb4eaab)
Stage 1 of 2: the map grows, ore, mines, smelting, the first Bronze. Stage 2 (carts, tool wear, Bridge building, Trading Post, Watchtower, the era ending) is not built. Every default below was picked by Claude; tell me to change any.
- **Golden.** Stone age unchanged: 872, 854, 771 s with the same hashes (05d09dff01bf, dffbc0f5cfb6, f402714cca38). The growth waits one tick after Bronze Dawn, so the win-moment state is the stone age's last, and the hash lists a later era's goods only once there is some. A second golden (`tests/golden_bronze.json`) holds the game at the first Bronze on seeds 1 to 3: 1416, 1455 and 1560 s.
- **Pacing.** Bronze Dawn to first Bronze on maps 1 to 8: 9.1, 10.0, 13.1, 8.7, 10.1, 11.4, 8.9, 9.3 min (target about 8 to 12). Map 3 is the weak map (little stone, clay and charcoal) and is a minute over. Stone-age pacing on all 8 maps is still 12.9 to 15.1 min.
- **Growth.** The map doubles on the tick after Bronze Dawn is researched. The new strip is as wide and as tall as the stone map, made from the map's seed, with 14% forest and 5% rock. It starts under fog and the fog's size grows with it. Nothing is saved for it: a saved game regrows the same land from the state. The banner is a 14 s toast, with no win screen.
- **Ore.** Copper Hills: at least 14 tiles in 5 blobs, at least 8 of them within 10 columns of the west edge. Tin Stream: exactly 3 tiles in the north-east third of the strip (the last third across, the top third down). Fairness: at most 3 river tiles between the Hearth and the strip, 12 reroll tries on a fixed seed sequence. Worst case over 12 seeds is 1 crossing. Tin ends up 36 to 55 tiles from the Hearth.
- **Hand mining.** After Prospecting, a click on an ore tile takes 3 s for Copper Ore and 4 s for Tin (tools make it faster). Huts cannot gather ore and the Kith are not taught it (mine-only goods).
- **Mine.** On a Copper Hills or Tin Stream tile, two Kith (a worker and a mate), digs 2 ore per 5 s without walking, cost 80 Wood and 30 Stone. A mine with one Kith does not work.
- **Smelter.** 2 Copper Ore + 1 Charcoal -> 1 Copper in 5 s, cost 30 Stone and 40 Brick. **Crucible.** 3 Copper + 1 Tin -> 1 Bronze in 6 s, cost 50 Brick and 30 Stone. A bronze per cycle is a placeholder.
- **Tech effects.** Tally Sticks take 10% off tech costs only (at least 1 of an item, never fewer ranks) and the log shows counts. Plough: fields yield +50%. Kilns II: Brick x2 per firing, as a side tech. Costs were raised until the first Bronze took about 10 minutes, because a stone-age town has 54 to 64 Kith at the dawn: Prospecting 150 Wood, 190 Flint, 90 Rope; Tally Sticks 280 Wood, 110 Rope, 110 Clay; Plough 300 Wood, 260 Grain, 40 Clay; Mining 500 Wood, 40 Stone, 190 Rope; Smelting 170 Brick, 280 Charcoal, 60 Clay; Kilns II 200 Brick, 230 Clay, 200 Charcoal; Alloying 200 Brick, 260 Charcoal, 65 Copper.
- **Gated techs.** The Wheel, Causeways, Markets, Sky Watch, Bronze Tools, Granaries, Bronze Ploughshare, Star Charts and The Falling Star have parents, a card and a cost, but say "Needs the next update" and cannot be bought. Their costs are placeholders (for example Bronze Tools 20 Bronze, 20 Copper, 80 Charcoal; the gate keeps 60 Bronze, 100 Brick, 60 Flour, 40 Rope).
- **Tech panel.** One tab per era; the second is locked until Bronze Dawn and opens on its own when the land grows. The era-2 board has 6 columns including the gate.
- **Build bar.** The new buildings sit under a Metal tab.
- **Top bar.** Four new goods (Copper Ore, Tin, Copper, Bronze) need a third row of chips, one line each, because two rows would be wider than a 1280 px window. The bar is 130 px tall, up from 113, so the map view loses 17 px at 1280x800.
- **Art.** Sprites for the Mine, Smelter, Crucible, Copper Hills, Tin Stream and (for stage 2) Cart Shed, Bridge, Trading Post and the Wanderer were copied from the mockups at the new 48 px size. Placeholders to be redrawn: the ore tiles have vector fallbacks and the Tally Sticks icon is drawn in code.
- **Bot.** The era-2 test bot builds roads out to the fog's edge toward the copper, then the tin, bridges a river that blocks it, builds one Mine on the nearest Copper Hills, and puts the Smelter and Crucible by the Hearth. Maps with a river between the Hearth and the ore (seeds 1 and 42) need a bridge.
- **Open questions for the project owner.** (1) Tin is 36 to 55 tiles away: is that too far, or exactly the puzzle? (2) Should hand mining skip the haul puzzle (it works as soon as the tile is seen)? (3) Map 3 sits at 13 min: raise its stone, or accept? (4) One Mine is enough for the bot; should a second Mine be needed for a decent pace?

## 2026-10-02: era 2 fairness and dawn onboarding (branch `era2-onboard`, base d5986bf)
From playtest 7 (the bot never found copper on the real random map, and a newcomer found the dawn confusing). Every default below was picked by Claude; tell me to change any.
- **How the real game picks its map.** `main.gd` calls `state.generate(randi())`: a random 32-bit seed per run. The east strip is made from that seed and rerolled on a fixed sequence of 12 attempts, the same for any seed. Stage 1 checked only seeds 1 to 40 and only that the stone map's east edge was reachable with at most 3 river tiles.
- **Root cause of the stall: the bot, not the map.** Seed 12 (a river bend with gravel banks, then a ridge of rocks) reproduces it: the bot laid road at the fog's edge nearest the copper, bridged on gravel (a bridge between two banks no road can go on joins nothing), and never laid road on rocks, so it stopped. A road can follow a way on every map tested. Before the fix, 1 of 33 extra seeds (9 to 40 and 87) never reached Bronze (seed 12); after, 0 of 33, with the first Bronze 7.5 to 13.2 min after the dawn (seed 11 is 17.1 min: a clay-poor map, resource-bound, not stuck). Seeds 1 to 8 are unchanged.
- **Fairness is now checked in the generator.** `MapEast.road_ways` prices the cheapest road from the Hearth to each ore over grass, forest, rocks (a pass, 3 Stone) and river (a bridge), never over gravel or clay. A strip whose ore needs more than 3 bridges, or has no road at all, is rerolled. On 700 seeds (1 to 300, and 400 random 32-bit ones) none failed, so no map moved and `tests/golden.json` and `tests/golden_bronze.json` are unchanged. Worst case: 3 bridges and 8 rock passes (24 Stone). `tests/tools/east_scan.gd` scans any number of seeds (`-- first count max_rivers [all] [random]`); the test suite runs 50 seeds and 8 large ones.
- **Bot.** After 90 s with no road nearer the ore, the era-2 bot plans a road over the whole map (the same prices) and lays its next three tiles each decision. Seeds that never stall play as before. Seed 12 is in the pacing test.
- **Dawn goals.** Nine short goals take over the Goals panel at Bronze Dawn, in any order, counter "Dawn goals n/9": discover Prospecting, find copper in the east, lay a road to the copper hills, Mining and a Mine, discover Smelting, build a Smelter, find tin, Alloying and a Crucible, make the first Bronze. The golden hash lists only the stone age's goals, so the pins stay.
- **Dawn.** One banner says it all (the discovery toast and the land toast are gone). A "Look east: copper >" button sits at the east edge of the map view until any copper is out of the fog, then points at the tin; one press puts the way in view (halfway between the end of the road and the ore), and nothing ever moves the camera by force. Home still returns to the Hearth.
- **Wording.** Locked era-2 tech cards read "Opens in a later age" (the constant only, so stage 2 can un-gate them without a merge fight).
- **Leftovers from PR 24.** A locked build card says "Discover it first" when its tech has the card's own name, the card in the side panel no longer has a second Demolish button (the bottom bar's is the tool), and the Goals list keeps both lines while an Info card is open, so its height is steady (the layout pass asserts it).
- **Open questions for the project owner.** (1) Is 8 rock passes on the way to the ore too many for a newcomer, or is it a fine puzzle (a ridge to cut through)? (2) Should the road tool say so when a bridge's banks cannot take a road?

## 2026-10-02: Bronze Dawn stage 2 built (branch `bronze-2`, base d5986bf)
Stage 2 of 2: the nine gated techs now do something, the gate is gone, and the era ends at The Falling Star. Every default below was picked by Claude; tell me to change any.
- **Golden.** Stone age unchanged (872, 854, 771 s, same hashes). `tests/golden_bronze.json` did not move: the bot does not touch a cart, a causeway or a bronze tool before its first Bronze, and the hash hides era-2 goods while they are zero, so there was no re-pin commit. The pacing test now checks it at the moment the first Bronze is made.
- **Pacing (bot, maps 1 to 8).** First Bronze after Bronze Dawn: 9.1, 10.0, 13.1, 8.7, 10.1, 11.4, 8.9, 9.3 min (mean 10.1; seven of eight in 8 to 12, map 3 again the weak map). The Falling Star after the first Bronze: 10.7, 13.2, 18.1, 10.5, 10.9, 14.1, 9.2, 8.8 min (mean 12.0; target about 10 to 15, map 3 over). Bronze Dawn to the star is about 22 min on average, and a whole run about 36 min. The first pass of the bot took 20 to 26 min on some maps because it ran on one Smelter and starved the Crucible of Copper; it now builds three Smelters and two Crucibles after the first Bronze, as a player would. The nine techs' costs are the stage-1 numbers, unchanged.
- **Carts (The Wheel, Cart Shed).** A Cart Shed turns two haulers into carts (a second shed, two more). A cart carries twice a hauler's load (Carrying Poles count) and moves only on roads and stone bridges: off-road it waits where it stands, and it will not cross a wooden bridge. Cost 60 Wood, 20 Rope, 6 Copper.
- **Causeways and the Stone Bridge.** After Causeways a road costs 1 Stone and 1 Brick and walking on it is 5 times as fast. The Stone Bridge (6 Stone, 4 Brick a tile) is the river crossing that carts can use; the Wooden Bridge stays the cheap one. Passes through rocks cost the same as before. Roads turn stone-grey on the map.
- **Bronze Tools and wear.** Craft one from 1 Bronze and 2 Wood. Workers take a Bronze Tool before a Flint Tool: +100% speed against flint's +50%. A tool wears out after 200 jobs, with the message "A Bronze Tool wore out". The panel says how many uses are left, or what to craft. Old saves read as flint.
- **Bronze Ploughshare.** Fields give another +50% on top of the Plough. **Granaries.** One extra home for every 20 food in the stockpile, at most 30; it counts any food, flour included.
- **Trading Post (Markets).** Swaps 3 of one good for 1 of another in 10 s. The building panel has two lines, "Gives:" and "Gets:", and a click moves each on to the next good the stockpile has ever held; an unset post says so and does nothing. Haulers feed and empty it like a workshop. Cost 60 Wood, 20 Stone, 20 Brick.
- **Watchtower (Sky Watch).** Sees 9 tiles (the Hearth sees 6) and is where the Kith watch the sky: one sighting in the event log every 150 s, with lines in three moods (hopeful, uneasy, afraid) that follow how many of the era's 16 techs are learned. Cost 40 Stone, 30 Brick, 6 Copper. Sky Watch itself says once that the light is named the Wanderer.
- **Star Charts and the sky window.** From Sky Watch a small night-sky window appears in the side panel, under Goals: the Wanderer as a pale-cyan light that grows as the techs are learned. Star Charts draws a dotted path across it and the line under it says how far it has come ("a bright light, 40% of the way"). The top bar did not grow.
- **The Falling Star.** A card over a dimmed, paused map: "THE FALLING STAR. The Wanderer grows huge and bright over Solace, and the whole sky holds its breath. It is not a star. It is coming down." One button, "Keep building", resumes; the game goes on. The story id `star_falling` goes into the profile save (`user://profile.json`, written by `Profile.note_run`), never the run save. The Shard Cairn glows brighter as the Wanderer comes nearer (flavor only).
- **Top bar.** Bronze Tools became a fourth chip in the third row; chips are 114 px so the bar still fits 1280 px.
- **Tests.** `tests/stage2_tests.gd` (carts, causeways, bridge, tools and wear, ploughshare, granaries, Trading Post, picker) and `tests/sky_tests.gd` (sky, tower, charts, ending, profile, card). The `-- stage2` switch runs just those two.
- **Placeholders left.** The sky window draws the Wanderer as circles (the Wanderer sprite is not used yet); the Trading Post's picker is two text buttons, not icons; era-2 sprites are the mockups copied at 48 px; no sound anywhere; the era card has no art. The Granary sprite exists but there is no Granary building (the tech is a bonus).
- **Open questions for the project owner.** (1) Should a cart with no road wait (now) or walk slowly off-road? (2) Is the Bronze Tool's +100% too strong next to flint's +50%, given a tool lasts 200 jobs? (3) Should a Trading Post keep its choice when the good runs out, or pause? (4) Is about 12 minutes from the first Bronze to the star right, or should the era run to the full 20? (5) Should the card wait for a keypress, or fade on its own?

## 2026-10-02: stone-age stall on random seeds (PR #29)
- **Report.** On 2 of 4 huge random seeds (4022250974, 3735928559) the stone-age pacing bot never reached Bronze Dawn: it researched Water Wheel and Grindstone but placed neither, so flour stayed at 0.
- **Root cause: the bot, not the map.** Both maps have land-reachable bank sites with room round them, so MapGen's wheel-room rule holds and no generator or placement rule changed. The bot's own hut-linking roads and dwellings filled the bank before the Water Wheel was researched. A player can place early or demolish a road.
- **Fix, in tests/autoplay.gd only.** With no site and nothing to explore, the bot takes any free bank tile, then tears down a bank road (not on a Hearth lane) for the wheel. A Grindstone with no powered spot tears down a road in range. Seeds 1 to 3 never reach it, so both goldens are unchanged.
- **Scan.** 180 random 32-bit seeds, 30 min limit: 4 stalls before (2.2%), 1 after (0.6%). Win times unchanged (750 to 1163 s, median 882 s).
- **Left over.** Seed 315413782: every Kith is in a building, none is free to haul, food income is 0 and Kith stop at 16. A bot overbuild; a human could pause huts. Not fixed.
- **Open question for the project owner.** Should the real game warn or help when the Water Wheel is unlocked but the bank is full of roads?


## 2026-10-02: era 2 polish (playtest 8) (PR #30)
- A fresh-eyes bot played era 2 to the Falling Star and found four UI problems, fixed together as UI only (both goldens unchanged).
- The Falling Star card is now centred over the map view with only the map dimmed, never over the bars or side panel; the game stays paused behind it.
- The third top-bar row (Ore, Tin, Copper, Bronze, Tools): each chip shows the 24 px sprite, a short 14 px name and the count, with 6 px of room from the bar's edge. The per-second rate lives in the tooltip and hover panel; the bar is still 130 px and fits at 1280.
- The Bronze Dawn banner is two short sentences, keeping the Look east pointer.
- After the star falls, the Goals panel adds "The star is coming down. Keep building while you wait." under "All goals done." (counters unchanged, Dawn goals 9/9).
- New layout-pass checks cover the card's centring and clearance, the third row's names, sprite size and tooltip, and chip padding.

## 2026-10-03: design system moved into the repo
- Claude and Codex both edit it in `docs/design-system/` via PRs; the project-folder copy is retired. Decided by the project owner.
- Sprites live only in `art/sprites/`. Codex owns art; Claude owns code and mechanics pages (06/09/10/11/14/15).

## 2026-10-03: visual overhaul direction studies (PR #33)
- Codex proposed Folkwood (curved storybook timber), Emberwork (angular carved forms), and Claybound (rounded ceramic forms), with the same Hearth, Kith, Gatherer's Hut and Wood icon in each. The project owner will choose the direction before production work.
- Samples and a comparison board live only in `docs/art/overhaul/`; a `.gdignore` keeps them out of Godot imports. Existing game sprites, import files and approved art direction remain unchanged.
- Each study retains current subject identities, the top-down map convention, 64-unit Hearth and 32-unit other viewBoxes. The board compares the documented 96/34/48/24 px display sizes to support the choice.
- Proposed palettes, silhouettes and future terrain/UI applications are exploratory, not new canon or approved tokens. See [the proposal](../art/overhaul/README.md).

## 2026-10-03: choose what a hut works (PR #40)
- Claude, from the project owner's playtest feedback: clay and flint stood side by side, the Gatherer's Hut defaulted to flint, and the only way to clay was to demolish round it (two roads built just to do that). The change existed (one text line, "click to change") but nobody found it.
- While placing a hut over a spot with two or more resources in reach, a picker by the ghost shows one row per resource (icon and name, the chosen one gold). Click a row, or press Tab or R. The hut goes down working that, with no extra click. With no choice made the default stands (the nearest resource), and a pick never carries over to the next hut.
- The hut card replaces the "click to change" line with a button per resource in reach (icon, plain name, tooltip, the current one pressed); Tab or R steps through them from the keyboard. With one resource in reach it is still just the line.
- A hut put down with a choice left unmade shows one toast: "This hut works Flint. Clay is in reach too: pick it in the hut panel."
- The range overlay lights the tiles of the chosen resource and follows a change at once. Save format, hauling and both goldens are unchanged (the bots place huts with the default).
- The layout pass checks the picker and the card's buttons fit with three resources at 1280x800 and 1100x700.

## 2026-10-03: tech board fit and next-steps clarity (PR #36)
- Claude, from the project owner's playtest feedback: "the tech tree movement is clunky, it doesn't fit neatly" and "Next steps is not really intuitive". UI only: both goldens and every tech, cost and effect are unchanged.
- **The board fits.** Cards are one compact line each (icon, name, a status mark, a thin bar for how much of the price you hold; costs moved to the hover strip and the next-steps cards), so a whole era is about 1340 x 520 and opens fitted to the room it has (about 1240 x 485 in a 1280x800 window, names 14 px). Wheel or +/- zoom about the pointer (down to the fit, up to 2x), dragging empty space or a card pans, arrows or WASD pan while the board is open, F or the Fit button snaps back. The view eases, and is clamped so the board can never be moved out of sight. The hover strip is a fixed 170 px so hovering never resizes (and refits) the board.
- **What to learn next is the opening view.** A titled view of just the techs you can discover now (everything they need is done), each a card with the price as "Wood 9 of 20", one plain sentence on what it unlocks (`TECH_BLURBS` in `scripts/data/words.gd`) and a Discover or Queue it button, with a "Locked for now" list under it saying "needs X first". A toggle switches it with Whole board, and a line under the header explains the view.
- **The Suggested rule** (`scripts/tech_next.gd`, first match wins): the next step on the route to the goal you queued; else on the route to the first tech the Goals list still asks for; else the cheapest tech you can pay for now (fewest items, ties in tree order); else the one with the least still to gather. The card says which rule picked it.
- The old design page `mockups/tech-tree-v4.md` still describes the lines and lanes (unchanged); only the card is now compact. The ready-to-discover chips were dropped (gold cards and the next-steps view show the same) and the queue moved onto the stock line.

## 2026-10-03: Shard Cairn gets a purpose (PR #39)
- Claude decided this at the project owner's request (his option c): the Shard Cairn did nothing, so there was no reason to build it. It now pays off twice.
- Now: while a cairn stands every tech costs 5% less. It multiplies with Tally Sticks, rounds once, and only one cairn counts. Small enough that the 12 Stone is a fair trade, not a must-build; the bot never builds it, so both goldens are unchanged.
- Later: a cairn raised before the Falling Star lands sets the saved run flag `cairn_before_landing` and records the story moment `cairn_raised`, for a future Chronicle. When the Lumen ship arrives, the flag will make first contact friendlier. No ship or Lumen gameplay was added.
- The status and tooltip hint at both effects in the mystery tone ("the Kith think clearer", "something far off may hear") and name no ship or visitor, since a playtest said the old text gave the twist away.

## 2026-10-03: flax can be planted, a canon change by the project owner (PR #38)
- Claude, from the project owner's request ("I think we need an ability to plant fiber"). Canon until now: flax was the only source of Fiber and grew only in wild patches. It is no longer wild-only: Flax can be sown, and wild patches stay as the early start.
- New build card **Flax Field** on the Gathering tab beside Field. It unlocks with **Cordage** (no new tech, the stone age can use it before Farming), costs 2 Fiber a tile and no grain, and is dragged on open grassland like a grain Field.
- A sown tile is a flax tile (`World.flax_fields` remembers which), so a hut set to Fiber and a hand gatherer treat it exactly as wild flax. The yield per harvest is the same, it never runs out (wild tiles do not either), and Calendar, Plough and Irrigation do not touch it.
- Demolish returns 1 Fiber and the grass. Saves keep the list; older saves load with none. Map generation, fairness and the bots are unchanged, so both goldens are unchanged.
- Placeholder art: the wild flax sprite tinted pale blue-green with furrows; a Flax Field sprite is asked of Codex in `docs/art/requests.md`.

## 2026-10-03: clear any resource tile (PR #37)
- Claude, from the project owner's playtest feedback: only Forest and Rocks could be cleared (by laying a road over them), so clay beside flint left the hut on flint and he built roads just to clear room. Demolish now clears any gatherable tile to grass.
- Clearable (a `clearable` flag per tile in `scripts/data/tiles.gd`): Flax, Forest, Rocks, Gravel, Clay, Berries, Wild Grain. Never: the river, the Hearth, the Strange Stone, Copper Hills, Tin Stream, unexplored tiles (each has a plain "it stays" pill) and anything built (that is demolished as before). The new rule is in `scripts/clearing.gd`.
- Clearing is free and gives nothing back: the pill reads "Clear Clay Bank · gone for good", and the log says what was cleared. Roads laid over Rocks or Forest cut them exactly as before.
- Guard against soft-locks: a tile is refused ("That's the last Clay Bank · it stays") unless `CLEAR_KEEP` (1) other tiles of its kind are left anywhere on the map, fogged or not; sown fields do not count as Wild Grain. Every map has several of each near the Hearth, so this only stops clearing a kind off the map.
- A cleared tile is saved with the tiles; every Gatherer's Hut re-reads its reach, and one whose focus is gone moves to what is nearest it, or to none. Both goldens are unchanged (the bots never clear).

## 2026-10-03: Era 3 Starfall designed (PR #35)
- Claude wrote [16-starfall.md](16-starfall.md) after the project owner agreed the starred picks. Design only, nothing built.
- Glyphs are the one new mechanic: scribes at a Glyph Wall copy glyphs automatically, the player only guesses meanings, and the game confirms 3 at a time. This keeps the project owner's "no click chores" feedback.
- Expeditions are set and forget (pick a fog target and a pack, parties walk on roads, haulers resupply, standing orders), so roads stay the star.
- Shard Cairn built before the landing means guests and open trade; no cairn means wary outsiders and closed trade.
- Lumen choice is the project owner's mix: a hidden trust meter moved by buildings and trade, plus three big choice moments. It leans toward a reset (Time loop, Exodus or Cataclysm) and is stored as `lumen_lean` in the profile save.
- Era runs about 20 minutes and ends on decoding the Bloom glyph and the first Bloom sign.

## 2026-10-03: top bar chips match across eras (PR #34)
- Claude, from the project owner's playtest feedback: the third row (Ore, Tin, Copper, Bronze, Tools) did not match the others. It used a one-line chip (sprite, short name, count) with no rate, a 10 px gap and a 30 px row, where the stone-age rows use a fixed 80 px chip (sprite, count, rate under it) with a 3 px gap and 42 px rows.
- Every chip is now the same widget in every era: 24 px sprite, 18 px count, 14 px rate, 2 px padding, the same tooltip with the rate and the same hover panel. The name stays in the tooltip, as for the stone-age goods. The third row's chips sit under the first row's columns.
- The three rows are 38 px each (was 42, 42 and 30; a chip keeps 1 px above and below and the rate sits 2 px closer), so all three fit in the 130 px bar and are evenly spaced; it still fits at 1280 and 1100 wide.
- The era-2 sprites are wired and drawn at the same size, but they are thinner-outlined and Copper and Bronze share one shape. Requested a redraw from Codex in `docs/art/requests.md`; no code change is needed when it lands.
- Layout-pass checks now compare each era-2 chip with the first row's on size, sprite size, font sizes, padding, build, tooltip and column, and check the rows are evenly spaced.

## 2026-10-03: tools are made by a workshop (PR #42)
- Claude, from the project owner's playtest feedback: "the tools creation is pretty annoying. That I have to make them by hand and shit the entire game." A new workshop, the **Tool Bench**, makes tools so the player never has to craft by hand again.
- It follows the arc in 14-hands-to-haulers.md: crafting by hand stays as step 1 and as a fallback, the Tool Bench is built once Knapping is learned (the tech that already gates hand crafting; no new tech, the tech tree is unchanged), you load it by clicking until a road links it, then haulers feed it and empty it.
- One building for both ages: Flint Tools (2 Flint, 2 Wood) until Bronze Tools is learned and Bronze is in stock, then Bronze Tools (1 Bronze, 2 Wood), never using Bronze the research queue is waiting for. One Toolmaker, 6 s a tool, 10 Wood and 5 Stone.
- It keeps 2 spare tools plus one for every working Kith without a tool, then pauses (haulers stop loading it), so it does not drain stone-age flint and wood. The panel reads "Making: flint tools, N in stock (keeps M ready)".
- It reuses the processor machinery (`makes` list on the building, a `make` field like the Trading Post's `give` and `get`); old saves load with the bench on flint.
- The pacing bots do not build it: they keep crafting by hand, so both goldens and the pacing numbers are as before. (A bot that built one after its first Bronze made map 3's hauler waiting posts, which are picked by a name hash, leave the Crucibles unserved, and the Falling Star never came; that is a hauler-post issue, not a bench one. The bench is covered by tests/tool_bench_tests.gd.) The Tool Bench borrows the Twine Post sprite; a sprite is requested in docs/art/requests.md.

## 2026-10-03: show what fields are for (PR #41)
- Claude, from the project owner's playtest: "I'm not sure what the purpose of building more fields is", then "one field vs 50 fields doesn't seem different to me". He was right. A hut has one worker, takes its tiles in turn, and tiles never ran out, so 1 tile in reach and 12 were the same (a clay hut: 40.8 a minute on 1 tile, 39.3 on 12). A Field paid nothing over wild grain until Calendar (+25%, 100 Grain), and grain is not food: a Grindstone mills 2 Grain into 1 Flour.
- Text: a Field's Info panel, the Field build card and the placement line say which huts reach it ("No hut in reach: put a Gatherer's Hut within 2 tiles"), what they bring a minute, what a field pays over the wild plant, and what the crop is for. Hovering or laying a field outlines the huts that reach it.
- Food readout: the Food block gets a second line, in plain words and 14 px: "Counting what your huts bring in: 12 of 30 s", "Needs +1.3 more food a minute to grow", "Steady food 12 of 35 s, then a Kith in about 47 s", "Next Kith in about 8 s". Its tooltip gives what the buildings bring against what everyone eats. The layout pass checks it fits at 1280 and 1100 wide.
- Rule: rich patch. Each tile of a hut's resource in reach beyond the first adds +10% Speed, up to 8 tiles (+70%); wild tiles and Fields count alike (`PATCH_STEP`, `PATCH_MAX_TILES`). A clay hut makes 41 a minute on 1 tile, 51 on 4, 61 on 8. The placement preview, its map pill, the hut panel and a field's Info panel say so, and say "adds nothing" at the cap. No tile runs dry, so no hut can get stuck.
- Pacing, bot on 8 maps. Stone-age first win: 12.9 to 15.1 min (avg 14.3) before, 13.0 to 14.7 after. First Bronze after dawn: 8.7 to 13.1 min (avg 10.0) before, 8.1 to 10.5 (avg 9.2) after. Tried: cap 6 (one map 17.1 min), cap 4 (one 12.5), half steps (one 17.8 to dawn); cap 8 was the tightest.
- Goldens (`tests/golden.json`, `tests/golden_bronze.json`) were re-pinned in their own commit because hut speed moves every run.

## 2026-10-03: early game pace and forgiving holds (PR #43)
- **Claude, from the project owner's playtest:** "the early game is kinda slow and wonky with clicking, but once I got roads oh boy was that fucking fun." Why it felt that way: the pacing bot spends about 670 of its 860 seconds holding on tiles (never missing), and still places its first hut at 98 s and researches Paths & Haulers at 332 s; a person who holds half the time and reads the goals gets roads after about ten minutes. The ring also reset on any slip (a pointer crossing a tile border, a click that let go early, a pointer on a bar), which is what felt wonky.
- **Forgiving hold.** A pointer that slides to the next tile of the same kind keeps the ring. A slip onto bare ground, a bar or another kind of tile, and a click that lets go early, keep their progress for 0.6 s (`HOLD_KEEP`); come back in time and it carries on, and the waiting ring stays drawn, fading. Short taps now add up (four 0.2 s taps pay out), but holding is still the quickest. No new Sim field: the ring's seconds and the waiting progress share `harvest_ring`.
- **Quicker hands.** Base hold 1.0 to 0.8 s, Flint Tools 0.7 to 0.6 s (Bronze 0.4 s, ore scaled so its pace is unchanged). The very first resource a Kith learns takes 6 harvests, later ones 10 (`LEARN_FIRST`); the Goals and hover texts say so. Bot, maps 1 to 8: first lesson at 8 s (was 19 s), first hut placed at 79 s (was 98 s), first trip at 96 s (was 120 s).
- **Roads sooner.** Paths & Haulers costs 20 Rope and 40 Wood (was 30 and 50; tier III band in the cost test now starts at 60) and the Goals ask for Twine Post, Haulers, a road and a rush before the Charcoal Pit. Bot: Haulers at 286 s (was 332 s), first road a second later. Pulling it earlier than that made the bot lay roads with wood it did not have and win in 15 to 22 min, and it would also squeeze the dispatched step (trips by click) to under a minute, so it stays at about 4.8 min for the bot.
- **Pacing and pins.** Stone age on maps 1 to 8: 14.8, 13.1, 12.8, 13.2, 16.5, 14.4, 13.3, 13.3 min (mean 13.9, was 14.3); seeds 1 to 40 win in 12.7 to 19.8 min (seed 19 is the slow one, 19.8: its bot stops building workshops while every Kith is staffed or hauling). Era 2 after the dawn: first Bronze in 11.0, 8.5, 12.0, 9.7 min and the Falling Star 15.3, 11.0, 13.6, 14.0 min later (maps 1, 2, 3, 12). Goldens re-pinned in their own commit; after merging main (Tool Bench, tile-count speed, field pay) they are stone age 871, 814, 794 s (main 881, 843, 778) and first Bronze 1470, 1270, 1447 s (main 1405, 1377, 1375); the bot reaches the Falling Star on maps 1 to 3 (17.0, 10.1, 12.5 min after the first Bronze), and stone age maps 1 to 8 win in 13.2 to 19.3 min.
- **Two finds on the way, both fixed.** (1) Idle haulers picked their waiting post by a hash of their name; after the timeline shifted, one Storehouse post got 1 of 45 haulers on map 3 and the Smelters behind it stood starved for an hour (the star never came). Posts are now taken in turn by birth order (read off the name), so any run of Kith spreads evenly. (2) The era-2 bot counted the stone age as won on the very step that wins it, so two bots could give different golden hashes when that step was a thinking step; it now takes over only after `begin_era_two`. The save test's moments (200 s, and restores at 252, 503, 702 s) moved to ones where the JSON text round trip is exact.
- **Not done, for the project owner.** The Goals panel's next steps are unchanged (the "not really intuitive" part is a UI task), and a bot-only stall remains on seed 19 as noted. Question: is 6 harvests for the first lesson enough of a lesson, or should it stay a clear 10?

## 2026-10-04: rendered miniature direction tested on dense tiles (PR #33)
- Codex followed the project owner's preference for grounded, atmospheric miniature rendering and sturdy stylized Kith; the earlier three SVG alternatives did not capture the intended material richness. The [Misty Highlands kit](../art/overhaul/misty-highlands/README.md) is a new direction proposal, not production-ready approval.
- Reviewed the project owner's gameplay recording and replaced sparse scenic assumptions with an orthogonal tile-map art test: dense resource groups, compact adjacent buildings, roads, bridges and illustrative hauling traffic. Tiles govern occupancy; square visual plates are not required.
- Generated a transparent 12-subject raster atlas plus grass and water studies, isolated in documentation under `.gdignore`. Compared 48 and 64 px tiles while retaining the 2×2 Hearth footprint. No production sprites, imports, engine files or mechanics changed.
- Retained the SVG-only production baseline pending Claude's pipeline review. Documented camera/atlas alignment, terrain transitions, harvested states and real directional animations as unfinished production work rather than claiming the prototype solves them.

## 2026-10-04: coordinated variants blend across tile boundaries (PR #33)
- Codex followed the project owner's request for variety within the rendered miniature direction: 40 documentation-only subjects across trees, stone/ore, plants/clay, buildings, Kith and bridges, sharing palette, camera and lighting. See the [coordinated variants study](../art/overhaul/misty-highlands/variants/README.md).
- Assign appearances deterministically from tile coordinates and family seed, or stable Kith ID, so panning and resizing do not shuffle the world. Small resource offsets and scale variation soften repetition while preserving cell occupancy and the 2×2 Hearth.
- Test continuous grass sampling, connected feathered road masks and softly irregular riverbanks instead of separate square surface patches. A crossing keeps the same bridge treatment along its span; separate deck/end pieces remain production work.
- Retain the current SVG production contract pending Claude's pipeline review. These are art references and browser assembly tests, not engine changes or completed directional animations; 64 px remains a scale comparison, not a decision to resize the game.

## 2026-10-04: Codex owns visual engine implementation (PR #33)
- Codex recorded the project owner's explicit authorization to make engine changes needed for visuals. Updated `AGENTS.md` and the handoff so visual work can proceed end to end without waiting for Claude to wire assets.
- Codex may change visual portions of scripts, scenes, project settings and associated tests/resources for imports, atlases, stable random variants, terrain blending, shaders, lighting, animation and presentation. Raster assets and new visual slots are allowed with generated metadata and validation.
- Claude retains gameplay, simulation, economy, progression, save semantics, CI/releases and merging. Shared engine files require coordination and focused diffs; visual RNG must be independent of simulation RNG. Tile footprints stay stable, and a global tile-scale change still needs discussion with the project owner and Claude.
- Moved the rendered pipeline and connected terrain work into the Codex implementation queue. Current study images remain documentation-only until production assets and their engine wiring are validated.

## 2026-10-04: rendered miniatures integrated into Godot (PR #33)
- Codex implemented the approved direction in the actual renderer: transparent resource/building/item atlases, stable map-seeded variants and three neutral Kith appearances with fixed-anchor walking poses. Existing SVG callers retain fallbacks.
- Kept the 48 px default and gameplay footprints. One cached world-space ground surface replaces checkerboard tiles; neighbor-connected roads and blended riverbanks soften tile edges without changing occupancy or pathing. Single-span bridge sampling avoids repeated end posts.
- Selected Kith appearances by stable name and map art by coordinate/family seed. Regression checks protect global simulation RNG, hidden terrain and world state; existing simulation golden digests remain unchanged.
- Extended the rendered style to workshops, industry, transport and all 18 item icons. Real Godot captures and remaining animation/terrain polish are documented in the [engine integration](../art/overhaul/misty-highlands/engine/README.md); four walking poses are not a full directional rig.

## 2026-10-04: rebuild terrain materials and modular crossings (PR #33)
- Codex responded to the project owner's rejection of the integrated ground, water, roads and bridges. Replaced downsampled surface colors with new full-resolution moss/turf, earth and river materials on a separate world-space shader canvas. The cached texture now carries geometry masks rather than baked visual detail.
- Reduced grass scale/contrast after reviewing actual game captures. Added flowing reflections, river-depth shading, damp banks and stable shoreline breakup. Road texture follows connected, slightly offset centers; gameplay cells, fog, pathing and global RNG remain unchanged.
- Replaced span-wide bridge stretching with fixed-scale wood/stone modules, separate bank ends and distinct horizontal/vertical art. Added single-cell end handling and tests for both axes, multi-cell span anchors and hidden-road privacy.
- Saved exact built-in generation prompts and unmodified sources, refreshed real Godot captures, and labeled the separate crossing fixture as staged. Retained earlier assets for provenance and comparison.

## 2026-10-04: Interface for the rendered miniature world (PR #33)
- Codex brought the HUD, research board, build controls and selection panels into the project owner's accepted grounded, atmospheric miniature direction.
- Use charcoal green surfaces, ivory text, restrained brass action emphasis, moss success and ember warnings; avoid decorative textures behind small text.
- Give the current goal and recommended research a shared brass emphasis; keep demolish quiet until activated.
- Preserve existing controls, layout behavior and map scale. Verify small-text contrast and actual Godot layout/input passes; broader UX restructuring remains separate work.

## 2026-10-04: Review terrain grounding before further integration (PR #33)
- Codex followed the project owner's request to pause terrain integration and show paintovers beside the approved subjects first.
- The oversized grass/material experiment was reverted from the production renderer. Quiet meadow and worn woodland-floor studies compare scale, foundation contact, softer paths and shaded riverbanks.
- These are review concepts, not approved terrain or pixel-exact gameplay captures. Record the chosen direction before wiring another terrain revision.

## 2026-10-04: Study blended landscape regions (PR #33)
- Codex made a combined paintover after the project owner liked both meadow and woodland treatments and requested a biome study.
- Place meadow around settlement clearings, woodland soil beneath tree groups and damp ground beside water; use irregular transitions and locally colored paths for a coherent landscape.
- This is a visual proposal for review. No biome gameplay rules or production terrain changes are included. The paintover and exact prompt are saved with the grounding studies.

## 2026-10-05: Buildings should connect through roads (PR #33)
- Codex recorded the project owner's requirement that buildings join incoming and outgoing roads and support through travel, instead of only acting as destinations.
- The visual design should express the route with entrance aprons and an open yard or service passage, preserving the miniature subjects and their footprints.
- Current road topology does not support this behavior. Gameplay connectivity, overlap, demolition and save/load semantics are requested from Claude in the art handoff queue; no gameplay implementation is claimed here.

## 2026-10-05: Translate the blended terrain study into playable layers (PR #33)
- Codex continued the playable terrain test after the project owner accepted the blended meadow/woodland/riverbank reference.
- Replace the oversized ground experiment with small-scale generated meadow and woodland materials plus calmer river water. Blend woodland beneath revealed tree groups, without adding biome state or consuming simulation RNG.
- Add irregular worn foundation aprons and tight contact shadows beneath buildings and map subjects; paths use softer verges and local coloration. Keep subject sprites, footprints, pathing and resource rules unchanged.
- Validate fog privacy, ground refresh after clearing/demolition, apron footprint changes and road seam continuity. Functional roads through buildings remain a separate Claude gameplay request.

## 2026-10-05: Hold the playable terrain pass for visual quality (PR #33)
- Codex acknowledged the project owner's report that the playable terrain looks weaker than the approved paintover. PR #33 stays in draft; technical checks do not constitute visual approval.
- Corrected a concrete grounding error: the subject textures are bottom-anchored, but extra shadows and worn aprons had been placed near their centers. Move contact treatment to the feet/foundation baseline without altering sprites or gameplay.
- The current materials and road silhouettes still need an art pass against the blended reference. The miniature subjects remain approved; do not replace them to compensate for weak terrain.

## 2026-10-05: Review exact sprites with foundation patches (PR #33)
- Codex isolated ground contact using the unchanged production sprites in a native Godot preview, rather than another full-map paintover.
- Generated transparent meadow and woodland foundation patches remain review-only under docs/art/. Their visible edges still need blending; this study does not establish visual approval or change runtime assets.

## 2026-10-05: Match the whole interface to miniature art (PR #33)
- Codex audited the HUD, build/selection controls, research recommendations and both era boards, notifications, messages, tooltips and milestone card against the approved miniature direction.
- All research illustrations now use miniature atlas art, preserving aspect ratio and existing icon IDs. New transparent research atlases affect UI only; original map sprites remain unchanged.
- Unify brass primary actions, charcoal icon frames and scrollbars, muted lane accents and ember persistent alerts. Reduce excessive dependency-hover dimming and the gate's heavy double border.
- Preserve established layout, input, progression and save behavior. Terrain quality remains a separate draft hold; technical UI validation does not constitute terrain approval.

## 2026-10-05: Clarify research selection and dependencies (PR #33)
- Codex followed the project owner's request for the tech-tree readability pass. Preserve card activation and progression rules while improving presentation.
- Keep clicked discovery focus after hover ends; use brass for incoming dependencies and moss for outgoing unlocks. Context remains immediate neighbours, with existing either-or labels. Era changes clear focus.
- Give names priority over card pictures, retain opaque 14 px minimum labels, wrap gate destinations and provide full-name tooltips.
- Reorganize the fixed-height inspector around a separate illustration/name/state/action header and grouped explanation/costs versus dependencies/route. Long details scroll inside the inspector and expose full-text tooltips; they cannot resize the board.
- Verify that inspection changes no resources, research or queue; retain actual Godot previews and exercise fitted layouts and existing discover/queue/upgrade input. Terrain remains on visual review hold.

## 2026-10-05: Research materials identify themselves (PR #33)
- Codex added material illustrations beside the selected technology's actual discounted research price or next-rank price; hover identifies the resource and available/required amounts.
- Shared item illustrations carry resource-name tooltips. Long research details scroll within the fixed-height inspector so the board does not shift.
- The project owner's discovery-gating and hut interaction requests are queued for Claude. Optional Hearth visual milestones remain a proposal until the technology-to-appearance mapping is agreed.

## 2026-10-05: Withdraw flat terrain experiment (PR #33)
- Codex withdrew the quiet-turf/matte-water experiment after the project owner called the native result a visual regression; all production changes from that experiment were restored to the prior PR head.
- Preserve the richer blended paintover as the target, explicitly labeled AI concept art rather than a previous playable render.
- Keep generated materials and native trial captures only in review docs. Next integration must demonstrate the reference's ground relief, water depth and sculpted bank detail at actual sprite scale.

## 2026-10-05: Preserve terrain relief in native studies (PR #33)
- Codex retained the richer blended paintover as the target and produced an isolated main-scene study at the actual 48 px baseline and existing 64 px zoom.
- Use authored moss relief, embedded pebbles, warm path wear, jade depth/reflections and larger bank clusters with irregular spacing and land-side contact; preserve the accepted subject art.
- Keep the study under review docs and out of normal play. Native captures and AI target are labeled separately; the remaining repetition, orthogonal paths and bank composition still need visual review.

## 2026-10-05: Study bank orientation and dry bridge seats (PR #33)
- Codex follows the project owner's request to relate bridge and rock orientation to water edges. Keep this new local fixture separate from normal play until native capture and visual review succeed.
- Arrange separate bank stones and upright reeds along the blended wet contour; preserve fixed upper-left lighting instead of rotating shaded sprites. Keep bridge entrances clear.
- Test both bridge axes, dry-bank terminal seating and aligned road approaches at 48 px, without changing crossing connectivity, pathing or resource rules. Native capture and focused checks now pass; this remains a review study, not an integration decision.

- Native follow-up: sample opaque deck edges at internal module joins; preserve complete outer footings. This removes transparent gaps caused by atlas padding and longer rail posts. No bridge connectivity changes.

## 2026-10-05: Codex's gameplay asks, bundled (PR #44)
- Claude: the project owner passed four gameplay asks from Codex's request list to me and asked for one PR, with a commit per ask.
- One click: a player's click on an idle Gatherer's Hut queues all 3 trips (`Workers.click(..., full)`, passed only from `main.gd`'s tile click). A hut with trips waiting takes one more per click. The pacing bots still click once per trip. This is the default picked while the project owner answers which clicks he meant; one flag changes it.
- Discovery: a tech shows only once every item it costs has been held (`Economy.seen`, saved, or in the stockpile) and every tech it needs shows. So the fiber lane waits for flax, brick techs wait for the Kiln and the ore techs wait for ore. Researched techs always show, and cards, routes, suggestions, tooltips and the counter all read `Research.visible_set()`.
- Roads through buildings: a hut, workshop, house, shed, tower or water wheel is a passage. Road, building, road is one network for linking, and haulers and carts walk through its cell at 2x the open road (`Data.PASSAGE_COST`). The Hearth, Storehouses, fields, monuments and bridges still end a road. Nothing is stored, so demolishing and saves just work.
- Hearth stage: `HearthLook.stage(researched)` counts Fire, Storytelling, Shelter, Calendar and Bronze Dawn (0 to 5) for Codex's staged props. Derived from research, no new rules.
- The pacing bots start knowing the whole tree (`Autoplay.attach` marks every item found), since hiding made them wait for finds a player who knows the tree would not: map 1's first Bronze took 12.9 min after Dawn without it. Goldens re-pinned in their own commit: stone age 822/830/788 s, first Bronze 1388/1419/1393 s (was 871/814/794 and 1470/1270/1447); the roads change moves the bots' layouts.

## 2026-10-05: Layout pass gets more frames to see the first Bronze (PR #46)
- Claude: after #33 landed, CI's long layout pass failed three runs out of four on identical code with "the era-2 bot made no Bronze in 520 frames" (it passed locally at 791 frames in total, and on #33's own run). The bot is deterministic in steps but the real window's frame pace varies, so 520 was too tight a budget.
- The pass still stops at the first Bronze, so the cap only costs time when something is truly wrong: it is now 900 frames after Bronze Dawn. Pacing itself is checked by `tests/tools/pace.gd` and the goldens, not by this pass.

## 2026-10-06: Needs and upgrades design (PR #47)
- Claude: wrote page 17 from the project owner's playtest of the 2026-10-05 release and his twelve picks on the decision cards. The aim is a long game that does not turn into waiting: Anno-style Kith needs gate Dwelling tiers (Dwelling, Homestead, Longhouse), and homes upgrade themselves when needs are met, under a player cap per tier.
- Roads become path, gravel, paved and bridges go wood to stone in place, both paid per tile; the build bar shows the real tier cost. Production buildings cost 15% more per copy (homes, roads, bridges flat). Carts become one Kith with 3x carry on roads; beast carts wait for Starfall.
- Tech tree gets forks (two routes to one goal, the other learnable later at +50%) and megaliths open only from the start lore. Clicking fog sends a scout, so scouting needs no road.
- Canon note, pending the project owner's OK: starstuff touches native animals and makes them tameable beasts in Starfall, foreshadowing the Bloom. Design only; nothing is built until the project owner approves page 17.

## 2026-10-06: Logistics build (PR #50)
- Claude: built PR 1 of page 17, one commit per ask, on the project owner's approval with the default answers. Buildings stay off the build bar until the tech tree has revealed them (Research.visible_set), and the Jobs readout counts the places Kith hold (a Mine is two) so it never reads 63 of 55.
- Roads have three tiers laid by dragging a higher tier over a lower one: you pay the per-item difference, and the bar names the tier's real price. Speeds are 1.0, 1.25 and 1.5 times the road pace. Paved Roads and Causeways stopped speeding every road for free (Paved Roads now unlocks the paved tier, Causeways the Stone Bridge), so roads are something you build, not something a tech hands you. A Stone Bridge goes over a Wooden Bridge in place for the difference.
- Production buildings (the Workshops and Metal tabs) cost 15% more per standing copy up to 4x; homes, huts, fields, storage, roads and bridges stay flat. A Cart Shed makes one hand cart (3x load, roads only) instead of two 2x carts that gained nothing. Clicking fog sends the nearest idle Kith to scout a 5 tile radius with no road needed.
- Pacing moved a little, as the page expected: the stone age bots now win at 843, 843 and 777 s on maps 1 to 3 (was 822, 830 and 788) and make the first Bronze at 1491, 1468 and 1409 s (was 1388, 1419 and 1393), 16 to 103 s later, mostly from the lost free paved speed and the dearer workshops. The goldens are re-pinned in their own commit. Old saves load with their land roads paved if Paved Roads or Causeways was known.
- Art for the tiers, hand cart and scaffolding is still Codex's (docs/art/requests.md); until it lands the tiers are tinted on the map and borrow the path sprite.

## 2026-10-05: Growth visual kit and build-bar fit (PR #51)
- Codex: the project owner assigned path/gravel/paved art, Dwelling upgrades, scaffold and one-Kith hand cart, plus the build-bar clipping fix. This subset supersedes the older asset approval hold; no beast/canon or gameplay decision is added.
- Keep readable build cards at their existing width and scroll the center; pin Craft and Demolish. Reserve scrollbar space so tabs do not vary the bar height.
- Reuse the original Dwelling, add broader Homestead/longer Longhouse silhouettes within the 1×1 footprint, and use an open rope-lashed construction overlay. Warm timber/thatch and cool stone preserve the miniature family.
- One Kith pulls an empty two-wheel cart; goods remain a separate illustration. Roads use connected world-anchored earth/gravel/stone materials instead of opaque square stamps.
- New imported assets and pure visual calls are supplied; Claude selects tier/construction/cart state in gameplay PRs. Native size/layout and bounds/alpha/RNG/seam checks pass; terrain beauty study remains separate.

## 2026-10-06: Needs build (PR #52)
- Claude: built PR 2 of page 17 on the project owner's approval with the default answers. Homes now stand at three tiers (Dwelling, Homestead, Longhouse) and ask for variety of food and goods in the home. A missed need only stalls growth: nothing drops a tier.
- Upgrades are no longer free: Homestead costs 24 Wood and 16 Clay after 2 minutes of met needs, Longhouse 70 Wood, 50 Brick and 10 Bronze after 5. Haulers carry the materials to a scaffold, at most 2 stand at once, and the player sets a cap per tier on the Homes tab.
- The map shows the tiers with Codex's house and scaffold art from #51, wired through `GrowthArt`.
- Pacing moved as the page expected: stone age wins at 1091, 936 and 923 s on maps 1 to 3 and the whole bot run is about 43 to 61 min. Goldens are re-pinned in their own commit and the pacing windows in the tests widened.
- The #51 stall was the test bot, not the build bar: with every Kith in a workshop the food hut had no worker and nobody was born, so the bot now pauses one workshop after 60 s of that.


## 2026-10-06: Tree build (PR #54)
- Claude: built PR 3 of page 17. The project owner corrected the megalith gate to the **star lore**, not the start lore: Megaliths now need Masonry and the hidden Star Lore, and Storytelling is no longer a route in.
- Granaries is the one fork: Markets or Kilns II. Taking one sets the other aside until Granaries is learned, then it costs 1.5x. Nothing the eras need is gated by a fork.
- Calendar stays a plain either-or: forcing it into a fork broke the Bronze Dawn goals, so it was left alone.
- Hand carts draw with Codex's cart art from #51. Road tier art stays a tint until the connected road material is wired.

## 2026-10-06: Road and cart art polish (PR #56)
- Claude: gravel and paved roads now draw with Codex's connected road material instead of a tint. A small layer (`scripts/road_layer.gd`) puts one node on each revealed gravel or paved land tile; a path is still the terrain's own strip, and bridges keep their art.
- The hand cart is drawn a little smaller (1.04 of a Kith sprite, was 1.2) after a look on a real map, so the Kith pulling it matches the others.
- No gameplay or pacing change: goldens are unchanged.

## 2026-10-06: Starfall stage 1 (PR #57)
- Claude: built stage 1 of page 16 on the project owner's go ("Then B"): the landing, strangers, Glyph Wall with set 1, the Lumen Camp and the hidden trust meter. Details in the page's "Stage 1 as built".
- The Glyph Wall and Lumen Camp are the first buildings gated by a story event instead of a tech ("event" in the building data), so their cards show only once the strangers walk out of the fog.
- Guessing is free: no penalty for a wrong word and no confirm button; the Kith simply read a set when all three marks are right.
- The third tech tab was left for stage 2 (the page puts it there), so the magic tree still waits.
- Strangers and the two buildings use placeholder art; Codex slots are in docs/art/requests.md.

## 2026-10-06: Roadmap past Starfall (PR #58)
- Claude: wrote page 18 on the project owner's yes: a one-page map of eras 4 to 6 (working names Ember, Wire, Reach), the Bloom as a spreading tide and the three resets. Each era gets one new way of knowing, per the pillar.
- Everything is a proposal with a default under "Open"; nothing is canon until the project owner answers. Era names and the Bloom's role in particular wait on him.
- Stone-age and Bronze Dawn text is untouched; Starfall stage 2 is separate and waits for the project owner's go.

## 2026-10-06: Roadmap answers (PR #59)
- The project owner picked on cards: three eras after Starfall, named Ironfall, Livewire and Skyreach (replacing the working names); the Bloom builds slowly (signs, then tide, then arrival); the Kith learn only a small branch of the life tree; the Lumen lean opens one reset and the player confirms it.
- Claude: recorded these as "Decided" on page 18. Map change per reset and pacing keep their defaults.

## 2026-10-06: Cross-faction carry-over idea (PR #60)
- The project owner (project chat): with each playthrough, some tech from the other factions should carry into the Kith, and later the reverse once Lumen and Bloom runs exist. Claude added it to page 18, tied to the Chronicle and profile save from page 13.
- It is canon-pending: the details (what carries, how much, free or not, after which runs) are open forks with defaults. Nothing is built.

## 2026-10-06: Starfall stage 2 (PR #61)
- Claude: built stage 2 of page 16 on the project owner's go: the Expedition Post, parties to the crash site, the Wreck, glyph sets 2 to 5 and what reading each gives.
- The third tech tab is not in this PR: the research board assumes every tech is bought with goods, so the four set gifts (Shardlight, Lumen Healer, Starfruit, Shardwork) ship as effects on the Wall's panel instead. The tab can follow.
- Expeditions use the walking Scouting already has: two Kith, a pack from the stockpile, an 80 s day, half the finds if late. Alternate recipes and Bloom samples as finds wait for later stages.
- The Wreck and Post use placeholder art; the slots are in docs/art/requests.md.


## 2026-10-07: Carry-over details (PR #62)
- The project owner picked on cards: a handful of echoes per run; an echo unlocks the tech but it still needs its normal materials; echoes bank only when a run ends in a reset.
- Claude: recorded these on page 18 (what carries stays the default: one echo per read Lumen glyph set and per Bloom sample type). Nothing is built.

## 2026-10-07: Starfall art brief (PR #63)
- Claude: wrote docs/art/starfall-art-brief.md at the project owner's ask: every Starfall slot (stage 1 and 2 playable, stage 3 later), the Lumen mood (pale gold and soft cyan) and what stays fixed.
- It is guidance only; the project owner decides when Codex starts on it.

## 2026-10-07: Starfall stage 3 (PR #64)
- Claude: built stage 3 of page 16 on the project owner's "continue": the Hunger, the Shards and the Warning as pause cards with real costs (food, shardlight lent away, workshops at half speed), set 6, the lean and the first Bloom sign.
- Defaults Claude picked: the Warning cannot be read until all three questions are answered; the lean is read off trust (70 allies, 35 neighbours); the sign stands seven tiles north of the Wreck.
- Trade, the Guard Post, the shared shrine and the third tech tab stay for later; trust moves only on the camp, the sets read and the three answers for now.

## 2026-10-07: Title screen, pause menu and save (PR #66)
- Claude: built a title screen (Continue when a save exists, New game, Quit) on the project owner's ask, with a drawn stand-in that hints at the three peoples (a Kith fire, a Lumen falling star, a Bloom glow in the east). Codex paints the real one from `art/rendered/title.png`; the game loads it by name.
- Esc with nothing to cancel opens a pause menu: Resume, Save game, Load game, Quit to title. One save slot (the run save from page 15); Load starts the game scene again from it. No autosave for now.
- Zoom: the mouse wheel worked, but a trackpad or Magic Mouse scrolls with a different event the game ignored, and there were only three zoom steps. Added trackpad scroll and the + and - keys, and seven steps (24 to 80 px, 48 px stays the default).
- The game's main scene is now the title screen; the CI play-through and layout tools load the game scene directly.

## 2026-10-07: Ironfall designed (PR #67)
- Claude: wrote page 19 for era 4 on the project owner's "yes, design Ironfall": Teardown as the one new mechanic (a part is opened at a Teardown Bench and teaches one permanent Lesson), a 16-tech tree ending on the Livewire gate, new items, buildings and map content, and a three-stage build plan. Docs only, nothing built.
- Defaults Claude picked: Lessons are a finite list of about 8 (the three Bloom ones double as the three sample types for the echoes); coal is finite so the Lumen's Shard Boiler matters; the map grows once to the south on Ironstone; beasts ship as one optional Beast Pen branch.
- Trust and the lean set how freely the Lumen hand over parts, and the Wreck always holds three, so no run is locked out of the Boiler or the Lamp.

## 2026-10-07: Starfall stage 4, the market, the shrine and the Guard Post (PR #69)
- Claude: built the three trust-moving buildings from page 16 on the project owner's "whatever else is next": a Lumen Market (trade, 2 for 1), a Shared Shrine and a Guard Post, with placeholder art.
- Defaults Claude picked: trade opens once the name is read and trust reaches 8, and a Market lifts trust only to 60 (trade alone makes neighbours); the shrine is +10 and +1 a minute; the Guard Post is -6 and -1 a minute but speeds work within 4 tiles by 15%, so force pays and costs trust.
- Shared food as an ongoing mover, the third tech tab and the beast cart stay for later.

## 2026-10-07: The lead stranger (PR #74)
- Claude: one of the three Lumen strangers is now a named lead character, Sela: the tall one with long pale hair, the first to trust the Kith. Warm, playful, teasing and perceptive, and glamorous at first sight, goofy and loyal once she trusts you.
- She speaks on each moment card and answers every choice in the event log, in the same words whether the choice is kind or not (her smile fades when it is not). The name is one constant (`LEAD_NAME`).
- The look is described in words in the art brief, stylized and tasteful, with a paste-ready Codex message.

## 2026-10-06: Starfall map subject kit (PR #70)
- Codex: keep the Kith's sculpted miniature camera/materials while separating the Glyph Wall's broad stone silhouette, Lumen Camp's pale travelling tents and Expedition Post's warm pack rack.
- Cyan is a restrained Lumen accent alongside the Kith's amber fire; glyph grooves are decorative, leaving the meaningful panel symbols code-drawn.
- The Wreck is a low broken matte hull with bronze ribs and embers; smoke/flare remain engine layers. No new spacecraft mechanics or lore are introduced.
- Preserve the 2×1 Wall, 2×2 Camp, 1×1 Post and current Wreck extent/center. Supply cached-region hooks to Claude instead of touching reserved renderer/gameplay files; the native-size asset board is not a claim of gameplay integration.

## 2026-10-06: Starfall traveller silhouettes (PR #71)
- Codex: three pale ivory/gold cloaks and small cyan brooches distinguish calm Lumen visitors from warm Kith, using the same miniature camera/materials; engine aura stays separate.
- Keep the brief's 24 px figure target and a bottom-center foot anchor. Three appearance variants are not new named identities, ranks or simulation people.
- A 12×14 px leather/blanket pack sits behind the existing expedition Kith pose; it shares the body's bob/facing and does not imply new cargo or movement mechanics. Existing four-pose fixture inspected; full Lumen walk cycles remain optional future work.

## 2026-10-06: Current Starfall illustrations (PR #72)
- Codex: use tactile leather/cloth/stone/bronze illustrations matching existing item art for packs, Shard, four gifts and six set headings; strong silhouettes survive 24–40 px.
- The Warning has three carved rings; headings use decorative emblems, preserving the twenty actual translation glyphs and discovery rules.
- Supply measured subject regions, excluding neighboring fragments while preserving original PNGs. Live hover/focus names and existing cost semantics stay with the callers; no new goods or third-tab techs are implied.

## 2026-10-07: Starfall art wired (PR #76)
- Claude: the Glyph Wall, Lumen Camp, Expedition Post, Wreck, three Lumen strangers, the expedition pack and the pack, gift and glyph-set icons now use Codex's art (PRs #70 to #72); placeholders are gone from the map.
- Art stays pure presentation: no footprint, save or rule changed. The pack is drawn only on Kith whose job is `expedition`; icons sit beside existing text lines and never replace the twenty meaningful glyph marks.
- The Wreck's code embers stay as a separate layer under the hull. The Shard icon is available but unused until a card or landmark wants it.


## 2026-10-06: Starfall title painting (PR #68)
- Codex: use the approved Misty Highlands architecture and atmosphere for the title, with a warm Kith Hearth as the visual focus and a dark quiet left third under the menu.
- Keep the Lumen star and distant Bloom growth as environmental hints; no text is baked into the image and no new lore is introduced.
- Keep the existing title loader and centered cover behavior. Actual 1280×800 and 1600×900 scene captures retain menu contrast and all three narrative cues.
- Preserve the original generated 1586×992 PNG unchanged; the requested approximately 2560×1600 master was not returned by the tool, so higher-resolution enlargement remains an explicit review limitation.

## 2026-10-07: Real names scrubbed from the repo (PR #77)
- Claude: on the project owner's ask, real people's names are out of the current files. The lead stranger is now **Sela** (a short Lumen name, same look and personality); "the project owner" replaces personal names in docs, comments and the AGENTS.md rules.
- The alternate title painting is `art/rendered/title_alt.png` (was a personal name); the sprite slot stays `lead-stranger`. Local home-directory paths in the Codex prompt files became `/Users/USER/`.
- Git history and closed PR threads are not rewritten; that is a separate decision.

## 2026-10-06: Sela leads the Lumen arrival (PR #75)
- Codex follows the project owner's explicit choice: Sela is the first of the three Lumen strangers out of the fog and the first to trust the Kith. No additional stranger or progression rule is introduced.
- Her painted design uses long blonde hair, an open smile, confident posture and polished pale gold/cyan travel clothing, continuing the approved miniature style.
- Supply one idle pose at the existing 24 px stranger footprint; the current caller has sway but no dedicated idle-frame contract. Claude receives the measured crop and integration notes.
- Keep Sela's companion title separate from the approved default; its quiet left third supports the menu. The original tool output is 1584×993, below the requested approximate 2560×1600; the illustration still enlarges Sela relative to background Kith and is flagged for review.

## 2026-10-06: Sela character-first revision (PR #75)
- Codex follows the project owner's correction: keep the liked standalone v1 as a reference, withdraw the three incorrectly scaled title attempts, and review a lower-angle character first.
- The title will use the same original approved background, with Sela on a separate foreground plane and the town behind. Do not regenerate the village or insert a giant on its middle-distance ground.
- The lower-angle character is a review asset, not an automatic replacement for the top-down 24 px gameplay sprite. Claude holds integration while this staged visual review proceeds.

## 2026-10-06: Separate Kith character for the title pair (PR #75)
- Codex follows the project owner's request to draw a separate Kith character before title composition, using warm rust/cream/moss clothing, dark curls, beard, smile and geometric arm tattoo as design cues.
- Keep the project owner and Sela as independent lower-angle character review assets; pair them later on a foreground plane over the same approved background. No new gameplay character, visitor or mechanic is implied.
- Private reference photographs remain outside Git; generated character artwork and prompt records are saved in the art documentation.

## 2026-10-06: Pair in the foreground over the original town (PR #75)
- Codex follows the project owner's authorization to pair both completed character designs: Sela Lumen and the project owner Kith occupy a near foreground crop, with the town on a separate distant plane.
- Preserve the exact approved title painting as the background texture. Generate an independent transparent paired foreground and compose the two in Godot, retaining sources and layout for future adjustment.
- Keep the left menu area clear and preserve title/save behavior; deliver the alternate PNG and source layer, with Claude selection notes. The output remains 1586×992, the original painting's resolution.
- This supersedes the rejected giant/middle-distance title attempts. the Kith character is title artwork, not a new gameplay character; the Sela map slot is reviewed independently.

## 2026-10-06: Smaller dusk-lit title pair v4 (PR #75)
- Codex follows the project owner's v4 request: reduce pair height from 78% to 68% of the canvas, about 13%, and move them right to reveal the Hearth fire and more town behind.
- Relight the transparent pair with cool dusk fill, quieter frontal highlights, warm village light on the left edges and pale cool rim on sky-facing edges. Preserve identities, clothing and the original approved background texture.
- Keep both faces visible, the left menu area clear, the falling star head and distant Bloom hint present at 1280×800 and 1600×900. Right arm/shoulder crop is intentional foreground framing; v3 remains archived for comparison.

## 2026-10-07: Neutral character asset names (PR #75)
- Codex: match the merged title loader with `title_alt.png` and rename the map art to `lumen_lead.png`; regenerate imports.
- Use Sela and a Kith character in study folders and prompt records; remove personal names, reference-photo descriptions and local account paths. Artwork and its pixel data stay unchanged.

## 2026-10-07: Sela's sprite and the alternate title go in (PR #78)
- Claude: the project owner accepted the alternate title and Sela's sprite from #75. Sela draws as stranger 0 of the three Lumen (her own one-pose sprite); the title already picks between the two paintings at random.
- The project owner closed the terrain study (#48) unmerged and confirmed **coal is finite** in Ironfall (about 500 a seam), as page 19 proposed.

## 2026-10-07: Cutscenes tie the eras into one story (PR #79)
- Claude: on the project owner's ask, the game gets short, skippable painted sequences instead of eras that just start. Page 20 holds the story spine, 12 sequences (a still has 1 to 3 lines, a slow push-in, no voice) and three phases: A for the eras that exist, B with Ironfall, C later.
- Cutscenes are full-screen sequences between play; the vignettes in Codex's #73 stay single images on choice cards, and their Sela, Bloom-sign and arrival art is reused as stills.
- The project owner chose that **every run plays every sequence in full** (skip is always there, and the pause menu can turn them off). Art not painted yet falls back to the lines over a dark panel.
- The project owner also confirmed (2026-10-07, on a card) that Ironfall's Lessons are a **finite list** (about 8, one per part), as page 19 proposed.
- The project owner also chose (2026-10-07, on a card) that Ironfall's map grows **twice**: south on Ironstone, then (Claude's default) west on Rails, which holds the Bloom patches and the rail room.
- The project owner asked that repeat runs hint at what carried over. Page 20 now has variant lines (one swapped line, chosen from the profile's resets and echoes) and five transparent memory overlays that sit over any still, so no still is painted twice.
- The project owner also confirmed (2026-10-07, on a card) that the Beast Pen and beast cart ship in Ironfall as one optional branch (stage 3). That closes every Ironfall fork on page 19; stage 1 can be built.

## 2026-10-05: Tool Bench miniature (PR #49)
- Codex supplied one transparent low timber Tool Bench, matching the accepted rendered Twine Post and Kiln rather than the historical flat SVG style.
- Large contrasting flint, stone hammer and unfinished axe head communicate tool making; stone feet and upper-left light match adjacent workshop subjects. The 1×1 gameplay footprint remains the interface.
- Native 48/24/96 px comparisons use the existing aspect-preserving fit helper. At 24 px the bench silhouette survives while individual tool details rely on its label.
- Art-only delivery under `docs/art/tool-bench/`; production slot/loading/imports remain with Claude. Growth assets stay pending the project owner's approval of page 17.

## 2026-10-07: Stage starts, save slots and debug keys (PR #80)
- Claude follows the project owner's ask to test and debug from any stage: a new run can begin at eight stages (Stone Age to just before the Starfall ending) on a fixed map with the town built. There is no separate dev build; the starts ship in the normal game, on the Load screen next to the player's own saves.
- Starts are built on demand, never committed: the pacing bots play to the boundary and a small script sets up the Starfall stages, so they stay deterministic and follow the balance. A start is read-only; Save writes only to one of five slots (a slot file is a run save plus a `meta` key, so the save version is unchanged, and the old single save moves into a slot).
- The debug keys (F1 goods, F2 research, F3 speed to 30x, F4 fog) sit behind a pause-menu switch that starts off.
- The exports ship the two bot scripts and leave out the rest of `tests/`, listed by pattern and guarded by a test.
- The project owner asked for a calmer title screen: a left-to-clear gradient, a large name, no text under the buttons. Menus use Cinzel Decorative Bold (free, OFL; named in `scripts/menu_fonts.gd` so the family can be swapped) with plain Cinzel for small captions.

## 2026-10-07: Phase A cutscene art review (PR #81)
- Codex: nineteen stills and five separate memory layers use Misty Highlands title materials and the approved Sela/traveller kit; earthy Kith clothing stays distinct from pale Lumen clothing.
- Keep story focal points visible through 8% push-in and captions in the lower third with the engine gradient. No text is baked into source paintings; no Bloom appears in first-run Phase A art.
- Reuse #73 meteor/impact and Bloom-sign designs as references. The arrival atlas is not a full cinematic still; vignettes and cutscene images keep separate purposes.
- Review memory layers at 12% normal alpha opacity and lower it when stacking. Preserve originals at their actual 1586×992 resolution; the requested 2560×1600 master criterion remains open, so publish draft art reviews rather than claim compliant masters.

## 2026-10-07: Ironfall stage 1 and the cutscene player (PR #88)
- Claude built Ironfall stage 1 as page 19 describes: coal and iron in a land that grows 22 rows south, 500-coal seams that turn to Spent Seams, the Coal Mine and Bloomery, Iron Tools, the fourth research tab and a nine-goal checklist. Faction and lore words stay in data files; the engine handles tiles, items and techs.
- One deviation from page 19: the south opens on **Coal Seams or Ironstone**, whichever is learned first, so coal is never stranded behind iron. Coal and iron sit only in the new land, so the stone age and Bronze Dawn maps and the golden pacing runs are unchanged. The era's techs wait for the Starfall ending card to be put away (a new `after` story gate), and stage-3 techs sit on the board locked.
- The cutscene player follows page 20: seven sequences (Phase A and Ironfall's two), triggered by story ids, pausing the game, skippable with Esc, Space or a click, with the lines over a dark panel where a still is not painted yet (`ironfall` and `bloom_sign` today) and a pause-menu switch kept in its own file. A skip changes nothing in the run.
- Repeat-run variant lines and memory overlays are wired from the profile where it has the ids (`name_read`, `bloom_seen`). The Exodus, Cataclysm and Time-loop variants are a marked hook in the data, waiting on reset ids no run records yet; the Bloom echo stands in for a Bloom sample echo until stage 2.
- Every new art slot is logged in `docs/art/requests.md` for Codex; nothing was added to `art/`. A ninth stage start, `ironfall`, begins just after the Starfall ending.
- Saves stay VERSION 1 and everything Ironfall adds is optional, so older saves keep loading. A CI test now loads a frozen save written before Ironfall (`tests/fixtures/save_before_ironfall.json`) and plays it a minute; a later format change adds a newer fixture beside it instead of editing this one.


## 2026-10-08: Ironfall material icons (PR #92)
- Codex painted five transparent miniature icons: coal, iron ore, iron, steel and iron tools.
- A sibling atlas preserves every existing item crop; exact regions and ID order are supplied for Claude to wire.
- Rough iron uses one oxidized bar; steel uses two brighter silver-blue bars, readable at small HUD sizes.
- Godot imports and a 24/32/40 px native review accompany the original pixels and recorded prompts.

## 2026-10-08: Ironfall mine and bloomery silhouettes (PR #91)
- Codex: give Coal Mine a dark entrance, black spoil and a timber bucket head frame; give Bloomery an exposed clay stack, bellows and warm fire mouth to distinguish it from the stone smelter.
- Match existing raised miniature camera/materials and 1×1 footprint; preserve existing building fit and selection behavior. Color is painted, so Claude removes placeholder tints when wiring the new exact region keys.
- Keep the smoke wisp short and static in this asset; continuous flame/smoke animation is an optional engine layer. Native 46/96 px comparison and generated imports are supplied.

## 2026-10-08: Ironfall resource miniatures (PR #90)
- Codex: coal_seam, iron_hills and spent_seam receive original transparent three-variant atlases, preserving the existing 1×1 footprints and stable visual selection contract.
- Read coal as dark seam bands, iron as rust-red faces with grey flecks, and depletion as dull grey channels in the corresponding coal ridge shape. Keep contact edges soft rather than painting square ground bases.
- Claude wires exact regions and removes the stand-in tints. Coal and spent coal should share the coal visual salt so exhaustion retains the paired silhouette; discovery and gameplay RNG remain unchanged.
- Inspect beside plain ore and copper at 45 px inside the 48 px map baseline. Godot-generated imports and native comparison are supplied; actual map integration is a separate code step.


## 2026-10-08: Ironfall stage 2, Teardown, parts and Lessons (PR #89)
- Claude built Ironfall stage 2 as page 19 describes: the Teardown tech and Bench (iron and brick, one per town, beside the Hearth), eight parts that are whole one-off objects in the pack and on the Bench, 40 s a part and a queue of three. Taking a part apart consumes it and teaches one permanent Lesson; a second copy is stripped in 8 s for 6 Iron. The Lessons are a finite list of eight, shown on the Lore tab beside the Glyph Wall as locked, found or learned.
- Parts come from the Wreck (always three: Heat plate, Lamp core, Hull gear, one a trip, two on a heavy pack, half when late), the Lumen Camp by the lean the Starfall ended on (low none, middle two, high four, one every 45 s) and three Bloom patches at the far edge of the south land. A fairness test checks all 24 seeds: three patches, reachable on foot, far from the Hearth, and the Wreck's parts are enough for the Boiler and Lamp path with no help from the Lumen.
- Lessons with a target in stage 2 are live: Hull gear gives Iron Gears (+25% speed in a workshop), Water glass the Rain Barrel (+20% Field yield within 3 tiles), Seed pod a second home for Starfruit (near coal smoke), Spore and Root two map overlays. Lamp core, Heat plate and Sap are learned and kept, and wait for stage 3 (Shard Lamp, Shard Boiler, Lantern Parties).
- **Placeholder:** Bloom Sampling is a stage-3 tech, so taking a sample is gated by `Data.BLOOM_SAMPLING_PLACEHOLDER` (true now). Stage 3 sets it false and the tech decides (`TeardownFinds.sampling_open`). Deviation from page 19's default: the Bloom patches are in the south land, not the west one, since the west land does not exist until Rails.
- Art is placeholder only and every slot is logged in `docs/art/requests.md`. Saves stay VERSION 1 with everything optional, the frozen pre-Ironfall fixture still loads, and the golden pacing hashes and the stone age and Bronze maps are unchanged. The Sim's test limits went up by one field and ten lines for the new block.

## 2026-10-08: Terrain kit for Codex, ground and water at sprite fidelity (PR #89)
- Claude decided to keep the continuous terrain shader and give it better material, not to switch to autotile pieces: the ground is a world-space blend of masks with no tile grid, so edge pieces would add seams. The repeat comes from one mirrored meadow texture, soft texture density and a plain river blend.
- The kit asks for non-mirrored seamless sheets at 96 px per tile (meadow in three variants, woodland, water, earth, southern earth), a decal atlas placed by the map-seeded hash, and a painted bank strip. The shader mixes two non-repeating scales and low-frequency variants so nothing looks tiled. The project owner asked for exactly this look: seamless, same fidelity as the sprites.
- Codex gets numbered template sheets, a short spec (light from the upper left, small palettes, neighbours share mid-tones) and `tests/tools/terrain_preview.gd`, which renders the real ground on a generated map. Everything is in `docs/art/terrain-kit/`.
- Map generation needs no change for the art. The generator's height and wetness fields can become two shader mask channels when Codex asks for them (no save or map change). Details on page 22.


## 2026-10-08: Shared character reference and review gate (PR #94)
- Codex recorded one shared map/title/cutscene reference hierarchy, following the owner's consistency request and Claude's confirmed workflow.
- Ordinary Kith/Lumen target 35 px; Sela is marginally taller. Exact 38 px and normalized anatomy remain proposals pending visual review.
- Existing source comparison and one separate Sela candidate expose proportion/detail differences; no game sprite or renderer changed. #93 remains held.
- Accepted 1586×992 cutscene originals retain prompts and provenance; future character art and wiring must reference the shared spec.
## 2026-10-08: Ironfall stage 3, steam and the end (PR #95)
- Claude built Ironfall stage 3 as page 19 describes: the Boiler (no river, powers machines within 5 tiles) and the Shard Boiler, Rail as the fourth road tier (8 times open ground) with the Steam Cart (40 a trip, Rail only), the Forge and Steel with Steel Tools, the Iron Plough, Taught Hands II, the Beast Pen and its beast cart (30 a trip, never Rail), the Shard Lamp, Bloom Sampling and the Livewire gate with its end card. The page's staging is done; the era has 21 goals.
- **Fire is fed, not free.** The Boiler, Shard Boiler, Shard Lamp and Beast Pen have no worker: haulers keep each stocked and it burns on its own. A Boiler lights only when a machine in its reach has a worker, its inputs and room, and stays banked otherwise, so coal (finite on purpose) is spent on work and not on standing around. A Shard Boiler burns 1 Shard for 80 s against a Boiler's 1 Coal for 20 s.
- **Steam Carts fall back to hauling.** A cart with no Coal, or with nothing it can reach on Rail, hauls like a plain hauler, so a Steam Shed is never worse than no shed. Rail is an ordinary road for everyone else, which keeps a half-laid line useful; only the beast cart keeps off it. Because Rail is now the top of the speed ladder, the Stone Bridge and the lifting of pre-tier saves name the paved tier explicitly.
- **Gates read from the page, with two choices.** The gate asks for the three Bloom Lessons learned rather than one of each sample, since opening a sample at the Bench consumes it. A tech's `gift` (Shard Lamps, Shard Boiler) and the gate's `lessons` count as open requirements, shown on the board. Stage 2's placeholder flag for Bloom Sampling is off and the tech decides.
- **Deferred: the second (west) map growth.** Growing west shifts every coordinate in every system and save; nothing in the era needs the room (rails fit in the existing land and the Bloom patches are in the south since stage 2). The default on page 19 stands for a later stage.
- Art is placeholder only and every slot is logged in `docs/art/requests.md`. Saves stay VERSION 1 with optional fields, the frozen pre-Ironfall fixture still loads, and the golden pacing hashes and the stone age and Bronze maps are unchanged. Every number is a placeholder to tune with the pacing bot.

## 2026-10-09: Character standard approved (PR #94)
- Codex recorded the owner’s approval relayed by Claude in mailbox comment 6084666694: ordinary Kith and Lumen share the 35 px map target; Sela targets about 38 px.
- The separate Sela proportion image in `docs/art/character-standard/sela-candidate.png` is now the approved visual anatomy reference; retain its filename, original pixels and generation provenance.
- Claude wires sizes after #94 merges. #93 stays held until its stills pass a comparison against the approved sheet; this approval does not automatically approve older paintings.

## 2026-10-09: Lumen map height (PR #96)
- Claude wired the approved character standard (#94): an ordinary Lumen is drawn 35 px tall on the map, level with a Kith, and Sela 38 px (`LUMEN_HEIGHT`, `LEAD_HEIGHT` in `rendered_art.gd`). Both were 24 px, which made the Lumen look like children beside the Kith.
- Art is unchanged: the current Sela sprite is long-legged and stays until Codex paints a replacement from the approved proportion reference.

## 2026-10-09: Livewire designed (PR #97)
- Claude wrote the design page for era 5 (`23-livewire.md`), following page 18's Decided list: the one new mechanic is **Standing orders** (an Order Board with up to 9 one-line rules, verbs Pause, Bring first, later Send), and the Bloom tide is the clock.
- **The tide is learned, not walled off.** It advances about a tile every 35 s from the three south Ironfall patches, slows on roads, stops in Arc Lamp light and Firebreaks, and is burnt back by the Scorcher, which needs power and coal. The Ironfall Bloom Lessons are what Tide Watch and the Scorcher rest on, and Living Ground (the small life-tree branch) turns burnt ground into richer Fields.
- **Defaults for the project owner to change:** overgrown buildings are lost after 3 minutes and the Hearth's ring is safe, so Livewire cannot be lost (loss is Skyreach); the gate asks for five orders written and a Scorcher and two Arc Lamps burning in the south, besides Steel, Iron, Wire and Brick. Wire (from Copper) is the era's new good, and a Wire Mill and Power Poles carry power past the Boiler's 5 tiles.
- Fourteen techs on a fifth tab, three stages (wires and orders, the tide, factories and the end). Nothing is built; no canon changes.

## 2026-10-09: Ironfall stage 3 pacing (PR #98)
- Claude tuned only Ironfall stage 3's costs with a new bot (`tests/autoplay_ironfall.gd`) that plays from `ironfall_steam` to the Livewire gate on any map (`pace.gd ... ironfall steam`): from 7.6 to 17.3 minutes (median 11.8) to 5.2 to 10.3 (median 7.8) on maps 1 to 8, against a target of seven to nine. The Bloom path was never the long pole (done by about 5 minutes); iron and steel throughput was.
- Livewire is now 50 Steel and 70 Iron (was 100 and 100), Steel tech iron 60, coal 60, brick 50, Bloom Sampling iron 40, brick 50, Shard Boiler iron 45, brick 60, and the Forge costs brick 60, iron 20 and fires in 8 s (was brick 80, iron 30, 10 s). Rates of the Boiler and Steam Cart, the Bloomery and everything before stage 3 are unchanged, so the golden pacing hashes and the old fixture are untouched.
- Bug in the `ironfall_steam` start: the Forge could stand outside the Boiler's 5 tiles and never be powered (steel stuck at 0 on map 4). It now stands beside the Boiler.
- Noted, not changed: haulers are dealt over every Storehouse with a road-linked building, so a Storehouse on a road of its own holds haulers that can never reach the metal works. Fixing it changes the golden pacing hashes, so it waits for its own PR.
- Numbers are bot-tuned, not human-tuned; a playthrough by the project owner should move them again.

## 2026-10-09: Playtest fixes, Starfall goals and quiet loads (PR #100)
- Claude fixed what the first playtester run found. **Starfall now has its own Goals panel** (nine goals in any order: strangers come, Glyph Wall, first set read, Lumen Camp, Expedition Post, the crash site, Market, the three questions answered, the Warning), in force from the moment the star falls until Ironfall begins, so the panel no longer sits on the finished Dawn list.
- **A loaded run, or a run started at a stage, stays quiet.** The warm lines and the Bronze Dawn banner are marked as told when a run loads (`scripts/flavor.gd`), so a stage start no longer stacks four old toasts over the map.
- "Find coal" and "Find the Iron Hills" count as done when the coal or iron is already in the stores, since a stage start has the metal in hand without the fog lifted.
- The cutscene player no longer lays out a still after the last one has ended (`stills[index]` out of bounds, once on entering Ironfall); a test reproduces it on the old code.

## 2026-10-09: Livewire stage 1, wires and orders (PR #99)
- Claude built Livewire stage 1 as page 23 describes: the era opens the tick after the "The Wires Hum" card is put away, with a fifth research tab and eight goals; Power Poles (nets of poles within 3 tiles, machines and engines within 2), the Generator, Wire and the Wire Mill, and the Order Board with Pause and Bring first. Fourteen techs are on the board, three bought (Power Poles, Order Board, Generator) and eleven locked until their stage. The Ironfall card's "far to the north" is now "far to the south", where the tide will start.
- **Power is shared, not rationed to a few.** A net that gives less than it is asked runs every machine on it at the ratio, and the cards say "Net short by N". Engines light by need (a Generator burns Coal only while the net asks for more than the others give), and anything not on a net keeps the Boiler's 5 tiles and the Wheel exactly as before, so nothing in the earlier eras moves.
- **Orders are rules the Kith carry out, with guards.** Pause stops only workshops and mines, finishes the job under way and keeps the worker and stock; Bring first serves a kind ahead of the rest and drops its claim on the stockpile after 60 s; the Pause wins when both name a building. The Board reads its rules every 3 s, writes at most a line a minute for each, and marks one that has not fired in 5 minutes.
- Differences from the page are listed on it: the Generator is 1x1 like every building (no 2x2 footprint exists yet), and Power Poles and the Order Board hang from the new era's `after` rather than the Ironfall gate tech. Art is placeholder only and every slot is logged in `docs/art/requests.md`.
- Saves stay VERSION 1 with an optional `game.livewire` entry (the net is rebuilt on load), the frozen pre-Ironfall fixture still loads, and the golden pacing hashes are unchanged. Every number is a first guess to tune with the pacing bot.

## 2026-10-12: HUD declutter, the map is most of the screen (PR #103)
- Claude answered the project owner's note that the screen was still too busy (and the playtest scorecard's readability findings) with one pass over the HUD. The map at 1280x800 went from 1010x380 (the old layout) to about 1280x620 and is now most of the screen.
- **The side panel folds away.** It starts folded; a one-line goal chip at the map's top right says the current goal (its first clause) and opens the panel. Key G, the chip and the panel's Fold button toggle it, and the choice is kept between runs (`user://hud.cfg`). A building's card opens the panel by itself and it goes back to the player's choice when the card closes.
- **The bottom bar is a thin strip.** Only the tabs show (Homes, Gathering, Workshops, Metal, Logistics, Lore, Craft) with Demolish; clicking a tab, or B, opens the card drawer over the foot of the map and picking a card closes it. Craft by hand moved into the Craft tab (four columns), so the bar no longer carries its own tall group. Esc closes the drawer.
- **The top bar is one line per good and the toasts are quieter.** Each chip is one line, a sprite and its count, moss while it gains and red while it falls (the rate per second is in the tooltip), in a bar of 135 px; at most three toasts show at once and none stays longer than 7 s.
- Supersedes the earlier bottom-bar entry for this day (the two-column Craft grid, PR #101, closed). Left for later: balance (the pacing bot owns it), a second look at the first minutes, and the "No room: build a Dwelling" note (unchanged, still dim).

## 2026-10-12: Livewire stage 2, the tide
- Claude built Livewire stage 2 as page 23 describes: the Bloom creeps out of the three south patches from the tick Livewire begins (35 s a tile, slower over roads, rivers, Rail and Firebreaks, never into the Hearth's 6-tile ring), overgrows the buildings it reaches and takes them after 3 minutes, and the Kith answer with Tide Watch, Arc Lamps, Firebreaks, the Scorcher, Living Ground, Foremen and Powered Mines.
- **It is clockwork, not luck.** The front is a flood fill with a fixed cost per tile, so a map always floods the same way and the pacing bot and the stage start can rely on it; no gameplay random number is drawn.
- **The era cannot be lost.** The Hearth ring is safe and the patches are the only sources; what the player risks is mines, coal and the haul road. Burnt ground is permanent, so the Scorcher is a way of winning ground, not holding a line.
- Differences from the page: the Firebreak is a 1x1 building dragged out like Road in the Logistics tab (there is no Land action); burnt ground goes back to plain grass with an ash tint rather than a tile of its own; a road or ore tile the Bloom reaches keeps its own tile and is only counted as taken. They are listed on page 23.
- Stage 1 fixes that stage 2 needed: a held machine mid-job keeps its power, a machine in a lit engine's own reach runs full speed, and a Bring first claim no longer counts stock that covers the want. Saves stay VERSION 1 with an optional `game.tide`, and the golden pacing hashes are unchanged. Art is placeholder only; every slot is in `docs/art/requests.md`.

## 2026-10-08: Ironfall and Bloom Phase B paintings (PR #93)
- Codex painted all five requested stills at the accepted Phase B size of 1586×992, without baked text.
- The new bloomery, established hull and human Lumen materials connect the story paintings to map art; Sela retains her approved study design.
- Bloom appears first as three faint distant ground patches, then sparse shoots; Sela's concern replaces her usual smile.
- Important action stays above caption foregrounds; production-player captures check near-end push-in at 1280×800 and a 1600×900 crop.

## 2026-10-12: Phase B character consistency corrections (PR #93)
- Codex corrected the smith’s head/body proportions and the hull-scene Kith’s facial rendering against the approved #94 Kith reference, preserving narrative staging and scene materials.
- Sela’s Bloom inspection remains unchanged after passing the character check; the two corrected 1586×992 originals retain exact edit prompts and source provenance.
- Lift the character-consistency hold for review; Claude merges only after required CI passes. No runtime or gameplay changes are introduced by these corrections.

## 2026-10-13: Livewire stage 3, factories and the gate (PR #105)
- Claude built the Factory Floor, Shard Dynamo, Chain Orders and the Skyward gate, so every Livewire tech is now on sale; the Send verb, a 2x2 footprint and the Livewire pacing bot are left for later and said so on page 23.
- The Floor copies one of five existing workshops at three times the speed instead of owning recipes, so the existing recipes stay the single source of truth and the Tool Bench's `make` field is reused.
- The gate asks for two deeds on top of its price and techs, five written standing orders and the south held, so the era's end rewards its mechanic and its pressure, not only a stockpile (the page's default).
- Chain Orders is a "While order N holds" button on each order; the end of the era plays the Falling Star's card with Skyward's words and the game keeps running.

## 2026-10-14: Scorecard batch of 2026-10-13 (PR #108)
- Claude fixed the Ironfall bot (it never learned the techs the metal works stand on, then found no room for the Bench), built the Livewire pacing bot, and put the bot's findings on page 23: the coal runs out before Skyward, which is a balance decision and is left out of this PR.
- The Homes tab's limit controls now read "Homesteads: 2 so far" over "Limit: none", explain themselves in a tooltip and stay hidden until a home has reached the tier; the goal chip wraps to two lines instead of cutting a word; the first-run tutorial toast shows only on a new game; "A Flint Tool wore out" is told once per five minutes per kind; the "No room" note points at the Homes tab once homes can grow.
- The Livewire tide and gate starts lay the net, order and lamps of the stages before them so their goals match; stage starts are test tools and never back a balance grade.
- Three earned checkpoints (the Steam Cart, Livewire begun, the south held) are saved from the bots' own play for playtesters to start from, on page 21; scarcity, cost retuning and the other mechanic changes wait for the balance work.
- The play, layout and menu passes run headless on the Mac runner so no game window opens on the owner's screen (the passes hold the window at 1280x800 and 60 frames a second themselves).

## 2026-10-18: The balance plan, written down (PR #109)
- Claude turned the owner's seven approved picks into page 24: one live headline goal, time-left chips with a famine card and a default "keep food above 100" Order, storage caps with slow food spoilage and the Bloom eating stock late, no raw price over 60 with made goods and a lesson carrying the big prices, Seasons of Strain, pacing guarantees near the Hearth, and decisions per minute with a diary on the scorecards.
- It is built in four PRs (chips and the famine card, storage and costs, seasons and map guarantees, scorecard metrics), each green on the Mac runner first, so a mistake in one never hides in a bundle.
- The numbers (caps of 150 plus 100 a Storehouse, 2% a minute spoilage above 40, a season every 4.5 minutes, 12 tiles within 24 of the Hearth) are first guesses to tune with the pacing bots on earned checkpoints.
- Time-left chips and the famine card are the first of them: a good that is falling shows its time beside the count (amber under 5 minutes, red under 2, never for the goods Food is made of), and the first real famine of a run stops the game once with a card. The goal strip already shows one live goal, so pick 5 needs no code; a default "keep food above 100" Order waits for a "Work first" verb, because Pause and Bring first cannot make food.

## 2026-10-18: Storage caps, made-goods prices and spoilage (PR B)
- Claude gave every good a cap (300 at the Hearth, 150 more per Storehouse up to six, 100 more for each of Granaries, Rails and Factory Floor) and let food spoil 2% a minute above 40, so a pile of thousands no longer hides a price. A cap never falls below the biggest price of a good.
- All raw prices are 60 or less; the rest of an old price is paid in made goods at the exchange rate (page 24), and the Bloom eats 5% of one good a minute while a building stands overgrown. The first pass priced made goods above the rate and the bots ran short of charcoal and bricks, so it was cut back.
- The earned "south held" checkpoint is dropped for now (page 21): the tighter economy leaves the Livewire bot without the coal to hold the south, and the coal rule is the next question for the project owner.

## 2026-10-18: Seasons of Strain (PR C)
- Claude added a season every 4.5 minutes from minute 6 (Lean, Cold snap, Bloom surge), each a two-option card with no right answer; the schedule comes from the map seed, a card nobody answers answers itself after 20 seconds, and a season waits while the town is short of food.
- The Lumen asking season, the "Work first" verb and a default Order are left for later (page 24).

## 2026-10-18: Scorecards measure decisions, waiting and a diary (PR D)
- Claude made the pacing tool print decisions per minute and minutes waiting on a want for each bot run, and added a measured block and a five-question diary to the scorecard rubric and template, so a flat era shows up as a number beside the grade.
- The numbers read a bot and say so; Jon's own hour of play beats them. The history file gets an optional `measured` object and keeps schema 1.

## 2026-10-19: A play recorder and an AI player fill the playtest hole (PR E)
- Claude, at Jon's ask ("a major hole"), decided to add both a passive recorder of real sessions and an AI player that plays through text snapshots and keeps a diary, since bots and screenshot personas never make real choices or get bored.
- The recorder only observes (diffs the town, counts input), writes local JSON lines, and cannot change a run; it is on by default with a pause-menu switch, and asks three tap questions after each era card.
- The AI player drives the real Sim through the same commands a person has, on the Mac, only when asked; its diary matters more than its result.
- Page 24 pick 7 (decisions a minute, idle time, a diary) folds into this page and shares the log format.


## 2026-10-19: Livewire's coal fix, cheaper era plus 600 coal (PR F)
- Claude, at Jon's pick "Both, then retest", cut Livewire's iron and steel costs to 60% and gave the era +600 coal in the seams that remain, because the AI player counted about 1858 coal needed against about 660 in the ground.
- Steel now waits behind iron in a Forge during Livewire (no batch starts while steel stock exceeds iron stock), so techs that need iron get it.
- A full building far from its depot says so and points to a Storehouse, instead of the misleading "waiting for a hauler".
- The earned Livewire checkpoint is rebuilt under the new economy; the AI player replays the era to check it can finish.


## 2026-10-19: Jon's playtest bundle, PR 1 (PR G)
- Claude, from Jon's playtest notes, decided that era starts arrive working (paused buildings resumed, a third of the Kith left to haul, unused roads taken up), because a start Jon loaded had every gatherer paused and a tangled map.
- Buildings touching a linked building chain to the same depot (Jon tapped "Chain neighbours"), and the side panel is only ever the player's choice and starts open, so the map never jumps when a building is selected.
- One key per build tab and P for pause, shown on the tabs and in the pause menu; top-bar chips keep their size and turn red instead of shrinking, with the time in the tooltip.
- The Wanderer is whole once the star has fallen, the Glyph Wall panel opens with how it works, and every glyph clue was rewritten so it points at its own word. Top-bar Trade and Glyph panels wait for the redesign.
- Claude re-pinned the golden snapshots for maps 1 to 3 and widened the pacing bot's "first Bronze" window from 7-16 to 7-19 minutes: chained neighbours put more huts on haulers, which moves the bot's whole run (Bronze Dawn 17.8, 23.9 and 18.4 minutes, first Bronze 17.3, 15.6 and 18.4 minutes later). The bot now lays a road to a chained building too (it counts only roads it laid), as a player would.

## 2026-10-19: Painted terrain kit and contour banks (PR #114)
- Codex implemented the agreed page 22 kit: three meadows, two woodland floors, calm/flow water, worn and southern earth, 32 ground decals and a painted bank strip with fixed upper-left lighting.
- Continuous world-space sampling uses non-mirrored hash offsets and two scales; fine brush marks are scaled below the buildings' silhouettes, with crisp separately scattered details. Runtime meadow/earth atlases keep the Compatibility shader at eight samplers and isolate sheet edges.
- The bank uses the existing water-mask gradient and two tangent projections, so painted soil, stones and shallows follow bends without extra edge tiles or map-generation changes.
- Decals use the map-seeded coordinate hash, respect fog and road/foundation footprints, and sit below sprites. Tile IDs, gameplay, save semantics and the 48 px baseline remain unchanged.
- Before/after native previews cover seeds 3, 11 and 42. Source dimensions and resampling are recorded; packed 1920 px sheets are not claimed as native 1920 px generated originals.

## 2026-10-19: Crises rebuilt (PR I)
- Claude, from Jon's "the crises are repetitive and I am not sure the punishments are happening", decided on seven kinds that arrive by era, each coming once before any repeats, with every answer a real price (page 27).
- The Bloom surge's "Let it come" now lets the Bloom take a fifth of the raw goods, and "Hold it back" asks for Coal or else Wood, so neither is free; Huddle is two thirds pace, a lean season is under half pace, and a cold snap burns 45 fuel.
- The toast stays for the season and says the cost, each unit floats over the Hearth, and the end says the whole bill.
- The golden snapshots for maps 1 to 3 were re-pinned (the bot meets the new seasons); Bronze Dawn is at 18.4, 20.5 and 17.9 minutes and the first Bronze 12.6, 13.5 and 14.9 minutes later, all inside the pacing windows.

## 2026-10-19: Lag pass, less work every frame (PR H)
- Claude, from Jon's "clicks are just laggy in general", cut work done every frame that never changed: the ground mask redraws only the tiles that changed, the fog edge triangles are cached until the fog moves, the lessons overlay loops over what is on screen, and the build bar keeps only the open drawer's cards up to date.
- Nothing looks or plays differently; a test checks that the incremental ground mask equals a full rebuild.

## 2026-10-19: Era-specific ground material candidates (PR #115)
- Codex painted separate Starfall, Bronze Dawn, Ironfall and Livewire material families under the existing 96-source-texture-pixels-per-tile terrain-kit contract, following the owner's era-ground brief; upper-left light, non-mirrored wrap and small material features remain shared rules.
- Starfall keeps the base meadow/woodland composition; Bronze Dawn is warm/dry, Ironfall coal-dark with separate darker resource aprons, and Livewire healthy/Bloom/firebreak surfaces are separate painted materials. Motifs stay in a transparent deterministic decal atlas instead of becoming repeating ground landmarks.
- Runtime integration explicitly waits for `codex/terrain-kit` to merge. No tile ID, generator, simulation, save, footprint or global scale change is authorized by this art. Skyreach remains one paragraph and one sketch only.
- Original sheets returned at 1254x1254 and are packed to 1920x1920, so native source resolution and final close-view crispness remain review limitations. Asset wrap/scale proofs and baseline seeds 3/11/42 are evidence only; final per-era before/after visual acceptance is still pending.

## 2026-10-19: Ground must support existing miniature readability (PR #115)
- Codex reviewed the era-ground candidates beside the current Hearth and inspected existing tree, rock and coal art; the owner agreed that the material direction fits but the candidates need refinement before approval.
- Starfall vegetation/litter must read smaller beside buildings while retaining base-kit alignment; Ironfall/firebreak gravel contrast and density must leave resource deposits and moving Kith clear.
- Bloom growth should concentrate at edges with quieter healthy interiors. Bronze Dawn's warm dry material direction is retained.
- Final approval requires actual game comparisons including resources and Kith at wide/default/close scales, plus water/transition review after the parent terrain kit merges. Hearth-only composites and green tests do not establish visual approval.

## 2026-10-19: Correct era-ground motif scale against production sprites (PR #115)
- Codex repainted all eight ground candidates after the owner's explicit correction request: smaller foliage/litter/gravel, quieter coal aprons and firebreak, and fine Bloom threads/buds. A second Starfall pass reduces pale granular highlights without blurring the ground.
- Decal subjects now fit within 44x44 of their unchanged 96x96 cells, down from 76x76, preserving atlas IDs and alpha. Logical tile scale, sprite sizes and gameplay footprints stay unchanged.
- A native Godot fixture uses existing production building/resource/Kith drawing helpers in identical before/after scenes at 24/48/80 px per tile. Original material PNGs, prompts and hashes remain archived for review.
- These asset fixtures demonstrate scale correction; final biome/Bloom edge masking and per-era generated-map validation follow integration with the now-merged terrain kit #114. Native-source resolution remains 1254x1254 packed to 1920x1920 and is stated explicitly.

## 2026-10-19: Wire corrected era ground through the merged terrain kit (PR #115)
- Codex integrated the owner-requested era materials after #114 merged, selecting them from existing story milestones. Bronze Dawn follows the east growth; Ironfall earth follows the south boundary; Livewire has healthy, edge-focused Bloom and burnt/firebreak surfaces.
- Packed visual mask channels share the existing terrain-mask sampler; related earth sheets use small grid atlases, keeping Compatibility at eight samplers. Single era turf textures are reused instead of copied into identical atlas columns.
- Fog and resource-discovery gates precede resource-apron/Bloom/burnt masks; incremental redraws read existing tide/research state. Terrain generation, tile IDs, save state, simulation RNG, building footprints and global scale are unchanged.
- Bloom patch ground and scattered vine detail are painted. Existing sample color identities and breathing animation remain; TideLook retains building/light/front indicators instead of laying square ground washes over the new material.
- Native material fixtures and main-scene baseline/current captures cover the scale/readability review. Technical checks do not grant owner visual approval; #115 stays draft for that review, and source-resolution limits remain documented.
- The kit's fine brush subscale also applies to era sheets: native in-game review caught oversized foliage when it was omitted. Era-only runtime mipmaps reduce minification shimmer at wide zoom, while unchanged sprite/decal imports retain their existing detail.

## 2026-10-19: Separate markets, a hidden Wall theme, a word for trust (PR J)
- Claude, from Jon's playtest notes and his picks "Split by goods" and "Word meter", made the Trading Post swap Kith goods and the Lumen Market only the strangers' goods (Shard, Coal, Wire, Steel; there is no glyph-lore item), because the two were the same machine.
- Unread Glyph Wall sets are "Set N of 6" and their theme, icon and gift show only once read; the sets between the Name (first) and the Warning (last) come in an order scrambled by where the ship came down, so a map is reproducible and gameplay randomness is untouched.
- The Lumen Market's panel shows the Lumen's trust as a word and a bar, and a step of trust floats up as "+6 trust"; the number stays hidden.

## 2026-10-19: Two roads, design only (PR J)
- Claude, at Jon's pick "Two roads", wrote page 29: each Lumen gift gets a Kith twin earned by refusing it (-4 trust, a cost to run), and the refusals set the era's lean. Nothing is built until Jon confirms.

## 2026-10-20: Era click pass (PR K)
- Claude, from Jon's ask for a real-click pass of every era, added `tests/tools/era_pass.gd` and a manual-only workflow, `era-pass.yml`; it plays eight starts from the late stone age to the earned Livewire checkpoint with real mouse and key events.
- It runs only when Jon starts it from the Actions tab, because the earned checkpoints take minutes to build; it never runs on a push or nightly.
- It changes no game code and no test; every start it was first run on came back clean.

## 2026-10-20: Two roads built (PR L)
- Claude, on Jon's "yes go ahead", built the "Two roads" design (page 29): each Lumen gift can be refused for the Kith's own twin of it, chosen on a card when its set is read.
- The twins are standing effects with a price in the stores (Charcoal or Berries a minute, 40 Wood once), not buildings, so there is no new art; Smith's Rule uses a Smelter instead of a Forge because a Forge only arrives in Ironfall.
- Taking a gift gives +6 trust as before; refusing takes 4. Any refusal caps the lean at neighbours, all four make enemies and close the Lumen Market.
- Techs that wait on a gift wait only on the set being read, so refusing never blocks research; old saves and dev starts count as having taken the gift.

## 2026-10-20: Livewire guidance (PR M)
- Claude, from the AI player's Livewire reports and Jon's "Fix them", added four plain hints: the charts reveal the nearest unseen coal seam, a refused build names what is short, the far-depot status says idle Kith haul, and the tide's first line points at the Scorcher.
- It changes no costs, rates or goals; only what the game says and what the fog hides at the start of the era.
- The wire chain (Wire Mill needs power and copper) is left for a later pass.

## 2026-10-20: Wire Mill hint (PR N)
- Claude, finishing the last open Livewire guidance gap from the AI player's reports, made a dark machine say how to light it (a Power Pole within 2 tiles, an engine on the net fed Coal) and the Wire Mill say where its Copper comes from.
- Words only: no costs, rates or goals change.

## 2026-10-21: Pillars and era contracts (PR O)
- Claude, committing the director thread's text after Jon said go on the whole-game review's plan, wrote the five pillars into page 02 and added page 30, era contracts: per era an exit, a 15 to 25 minute length band and six invariants (no dead end, no finite wall, an answer before each threat, visible logistics, one new thing).
- Entry ranges are left blank on purpose: they are filled from the Step 1 baseline (every era, five seeds, an earned chain from a fresh stone age).
- Docs only: no gameplay, test or save change.

## 2026-10-21: Starfall bot and the Step 1 baseline tool (PR P)
- Claude, doing Step 1 of the whole-game review's plan (Jon's go), added a Starfall bot that plays the era through the game's systems only, so the earned checkpoints now come from a fresh stone age with no scripted era in the chain. It finishes Starfall on seeds 1 to 5 in 12 to 14 game minutes.
- The scripted Starfall, Ironfall and Livewire starts stay for tests and debugging, labelled "scripted, not for balance".
- `tests/tools/pace.gd baseline` plays one map through all five eras and writes a row per era (length, goals, the town at the era's start, time spent waiting for haulers, workshops starved with their input in stock, and for Livewire the tide's first building, buildings lost by minute 15 and the first Scorcher fire).
- Tests and tools only: no gameplay, cost or save change.

## 2026-10-21: Baseline keeps its place; the AI player plays any map (PR Q)
- Claude found the baseline runs take hours and the machine restarts under them, so `pace.gd baseline` now keeps a checkpoint every ten game minutes and resumes from it.
- The AI player's `--seed` was ignored whenever `--start` was given (every start is on map 1), so the 2026-10-20 "seed 3" Livewire run was really map 1; now an earned checkpoint is built by the bots on the seed asked for.
- Tests and tools only: no gameplay change.

## 2026-10-21: Hauler places and rest at a full store (PR R)
- Claude, doing Step 2 of the whole-game review's plan (Jon chose "Places at each depot"), gave the Hearth and every Storehouse hauler places sized from the depot's load, filled before workshops, with - / + / Auto on the depot's card, a top-bar "Haulers N of M" and a waiting building that names its depot and count.
- A hut or workshop whose store is full finishes its cycle and rests, so haulers stop carrying goods into a full store and workshops stop making goods that spill. Food producers rest too (berries were 97% of the stone age's spill); a food store at 90% of its cap or more counts as steady food for births. The pacing bot got one fix: a full town sets up to three huts for a raw good its next Dwelling lacks (map 3 had stalled at 40 Kith for lack of fiber).
- The goldens move on purpose (Bronze Dawn on maps 1 to 3: 1105, 1230, 1075 s become 1074, 1092, 994 s; the first Bronze 1862, 2039, 1967 s become 1752, 1679, 2024 s).
- The baseline tool also reads goods spilled, resting seconds, the longest single starve and the haulers at each depot (PR before this one).
- Follow-up from the first five-seed run (PR S): a workshop short of one input now counts as stopped for the closest-first pick (it had to be fully empty), the wanted count leaves room (USE 1.0 to 0.5), and a hauler whose place it cannot walk to takes another. Longest starve with the input in stock fell from 100-380 s to under 60 s in the stone age and Bronze Dawn runs tried. The AI player then found that holding workshops back for the roomy count left 50 Kith idle and workshops saying "no free Kith": the hold-back is now the bare need, the places still fill to the roomy count (PR T). The goldens moved again (Bronze Dawn on maps 1 to 3: 950, 1079, 995 s; the first Bronze 1628, 1771, 1793 s).
- The director's follow-up (PR U): honest words for the hold-back and the AI page's idle count, the depot card's lever line, no "No power" beside a banked Boiler, refused swaps say why. Carry stays 10 (15 and 20 measured; neither met the 0.6 ratio in every era). Bar (b) replaced by mean wait per pickup and longest wait. Goldens: Bronze Dawn 995, 1079, 997 s; the first Bronze 1696, 1772, 1986 s.
- Follow-up to PR U (PR V): a town short of haulers fills its depots by share (a new Storehouse had sat with none while the Hearth filled first, so its buildings waited minutes), and idle haulers move from a well-filled depot to one far short. A building stopped for a hauler 45 s or more goes ahead of nearer ones, the longest wait first (a starved workshop's wait counts double). PR U's pickup gate at a full store is taken out (huts waited, workshops starved). The Ironfall wood spill was the pacing bot gathering by hand into a full store; the bot stops. Goldens: Bronze Dawn 995 to 928, 1079 to 1066, 997 to 907 s; the first Bronze 1696 to 1712, 1772 to 1721, 1986 to 1667 s.
- Carry 20 (PR X): carry 10 to 20 so haulers keep up (the AI player found workshops "Needs X" with X in stock because 30 to 55 haulers were wanted); the bots build a Storehouse for a far depot; AI page refusals say why; "Needs road" on fed buildings. Goldens move on purpose: stone age 928, 1066, 907 s become 981, 1031, 959 s; the first Bronze 1712, 1721, 1667 s become 1658, 1649, 1584 s. Bar and measured ratios in the PR.
- Step 3, fuel (PR W): Bloomeries, Forges and Floors copying them burn Coal or Charcoal (Fuel button: Auto, Coal, Charcoal; Auto burns Coal above a reserve of 40), Charcoal takes twice as long, the status says so; the +600 Livewire coal gift is removed; the Ironfall and Livewire bots build Charcoal Pits when Coal runs low. The baseline reads output by fuel, fuel-starved seconds, Pits standing and Wood short, and `baseline noseams` is the test variant. Details in [31](31-fuel.md).
- Step 3 hunt (PR #140), the starving-workshop hunt the director asked for: replaying the AI player's three earned Livewire games showed no blocked hauler. A quick workshop (4 s a cycle) was brought two rounds of input, 4 items, a trip though a hauler carries 20, so each kept a hauler to itself (the wanted count had always assumed full loads). Workshops are now stocked with what they work through in 40 s (two rounds at least, one load at most) and topped up at half, or at once when stopped; homes and fed buildings are as before. On the same three games the building-pages with the input in stock fell 177 to 42, 188 to 17 and 557 to 105, and the longest run to 3, 2 and 2 pages (from 6, 5 and 23). A waiting workshop now names the reason (`scripts/wait_why.gd`: stock out, no road, road cut, on the way, no hauler, an order keeps it, an order serves others first, free hauler, walking back, all busy), No power says no pole, no engine or a cold engine, a `wait` in a move list delays the moves after it, and the AI player can replay a game (`--replay`). The Ironfall bot counts the Bloomeries' coal. The eras got faster on purpose-by-side-effect: stone age 17.1 to 15.3 min, Bronze Dawn 24.9 to 19.6 (past the 10% bar; Step 6 tunes each era), Starfall 11.7 to 12.0, Ironfall 25.8 to 25.2, Livewire 42.6 to 44.8. The mean-wait bar holds on 5 of 5 seeds in every era but Bronze Dawn (4 of 5: one longest wait of 136 s), and the longest starve is 60 s or under on all 25 era runs. Goldens move: stone age 981, 1031, 959 s become 1018, 890, 794 s; the first Bronze 1658, 1649, 1584 s become 1570, 1508, 1427 s. The pacing window for the Falling Star after the first Bronze is now 7 to 36 minutes.

## 2026-10-23: Step 4, the Bloom answers to the player (PR #141)
- Claude, doing Step 4 of the whole-game review's plan (Jon chose "Pace follows power"), made the tide wake with the first power drawn from any engine instead of with the era, and made its pace follow the power the town draws: 70 / (1 + units / 4) seconds an open tile, never under 20 (70 s with nothing drawn, 35 s at 4 units; the first draft said /16 until the baseline showed towns draw 1 to 8 units). Tide Watch says the pace on an engine's, a lamp's or a Scorcher's card.
- Firebreaks now come with Tide Watch itself: the Firebreaks tech is gone and Tide Watch unlocks the building (the director's call after the first baseline). A tile still costs 4 Wood and 1 Stone.
- A research card says "Research (have/need)" and adds "then each Scorcher costs 6 Steel, 8 Wire, 20 Brick"; the same for every tech that unlocks a building.
- The Bloom no longer eats 5% of a good a minute. The south strip is rerolled until every coal seam lies at least 12 tiles from every Bloom tile (attempts 12 to 40).
- The Livewire bot lays Firebreak rings round its southern mine and far Generators; a variant bot that never answers the tide is the pressure check. The baseline reads the minute the tide wakes, the power drawn and seconds per tile each minute, buildings lost before and after the first Scorcher, and Firebreak tiles laid.

## 2026-10-23: Boilers, Generators and Scorchers take Coal or Charcoal (Step 4 follow-up)
- The director read the Step 4 baseline: on both unwon bot seeds the coal ran out (minute 16 and 48), the Generators went cold and the Scorchers could not burn, so the Bloom took 110 and 140 buildings. Power and the answer to the Bloom both burned a finite good, which breaks contract rule 3. Step 3 had kept them on Coal; that was the director's call and it was wrong.
- A Boiler, a Generator or a Scorcher now burns one Coal or one Charcoal a unit, a Charcoal lasting half as long, with the same Fuel button and Auto rule as the metal works.
- The Scorcher card says what it burns, "Nothing in reach yet: the front is N tiles away", and that a Firebreak slows the front; an overgrown building's alert says "Overgrown: the Bloom stands on it".
- The Livewire bot makes Charcoal for its engines when Coal runs low and puts its Scorcher where the front will come into reach (moving it after 5 minutes of nothing). The baseline reads power at zero with Wood in the stores and the fuel burnt by kind.

## 2026-10-23: Long runs keep their place (PR next)
- Jon had to close his Mac and asked that runs stop being at risk of a restart. The proof runs live in the cloud, not on the Mac, but the cloud machine restarts on its own too (one took five background runs with it that morning).
- A Livewire-alone or variant run now checkpoints every five game minutes and resumes; an AI player folder that holds moves picks up by replaying them, then goes live (`--fresh=1` to start over); `tests/tools/long_run.sh` registers runs and starts every unfinished one again with `resume`.
- Tests and tools only: no gameplay change.

## 2026-10-22: Livewire miniature asset batch (PR #135)
- Codex followed the approved Misty Highlands camera, upper-left lighting, warm timber/iron and cool shard accents for eight Livewire buildings; all remain 1×1.
- Firebreak straight, corner and end are overhead ground modules with documented square regions and a joined 48 px fixture, preserving the road-like presentation without code changes.
- Native 46/96 px comparisons and alpha/region provenance accompany the original transparent PNGs; Claude owns the reviewed mapping handoff.

## 2026-10-22: Ironfall stage 3 miniatures (PR #136)
- Codex retained Misty Highlands materials, upper-left light, shared camera and 1×1 footprints across steam/shard buildings; Shard Boiler keeps the brief's pale-gold port.
- Shard Lamp lit/unlit states share one source canvas and sampling region; rail pieces use documented square regions checked as connected 48 px cells.
- Steam Cart preserves the existing hand-cart Kith; beast cart references the Pen's animal. Native cart comparison uses the current caller size. No gameplay, renderer or test changes.

## 2026-10-22: Wire, Steel Tools and Shard icons (PR #137)
- Codex kept the approved miniature material/light treatment in three exact-stem transparent item icons: copper spool, cooler sharper axe/pick, and one pale-cyan shard.
- Native 20 px checks on charcoal green and ivory, beside existing Iron Tools, guide readability; callers, top-bar layout and all gameplay remain unchanged.

## 2026-10-22: Young Bloom tide ground (PR #138)
- Codex retained the approved magenta/sickly-green Bloom family in thin open creeping ground art, with grass, former-Field and former-wood variants.
- Transparent gaps expose the existing terrain; native 48 px comparisons check sparse botanical detail and irregular edges. Mature patch placeholders, overlays, tile rules and simulation remain unchanged.

## 2026-10-22: Ironfall and Livewire research illustrations (PR #139)
- Codex followed the existing shared map/item/research art design: eighteen relevant painted sources plus twelve dedicated concept symbols cover all 30 techs, avoiding parallel depictions of the same buildings.
- Native 24/34 px review led to head crops for pole/lamp icons, a short rail detail crop and a dedicated bold Living Ground cutting; full per-tech regions and 24/34/48/96 px comparisons document the result.
- Each tech receives a proposed independent resolver key for Claude's wiring, preserving existing shared callers. Skyward uses only a wire/star research emblem; the mast, Skyreach, UI and gameplay remain held.

## 2026-10-24: Sight, hold Alt to see where goods move and where the town is stuck (Step 5)

Hold **Alt** (or click "Sight (Alt)" in the top bar to latch it) and the map shows what the top bar's totals cannot: the trouble is local. **Gaps**: every building that is waiting wears WaitWhy's reason in a few words ("Needs Wood: none in stock", "No road", "No hauler: Storehouse by the Kilns (3 of 5)", "Held: haulers come first"); resting, paused and "a hauler is on the way" are a quiet dot. At most one label per building and none over another, nearest the cursor first. **Flows**: the last minute of hauler deliveries per place pair and good, dots travelling toward the receiver, a label on hover ("Wood 12 a min"). **Depots**: "Haulers 6 of 9" and the average trip as a ring. **Power**: each net's poles, lines and "draws 5, gives 8". **The Bloom**: lamps' light and Firebreaks drawn over the ground that slows it. The data is read once a second (`scripts/sight.gd`, 0.8 ms on the biggest bot town) and drawn from the map's own child node (`scripts/sight_layer.gd`, 2.6 ms a frame with the cores busy); with Sight off the cost is one key check. Hauling keeps a 60 s log of deliveries (`Hauling.trip_log`, not saved). Not built, on purpose: pinned windows, the Glass look, toasts (later, with Codex); a reduced-motion setting (`Sight.reduced_motion` is the switch).

## 2026-10-23: A Scorcher reaches 6 tiles, and the bot clears a boxed-in Pole (Step 4b follow-up)

An Arc Lamp keeps the Bloom 5 tiles from its light and a Scorcher reached 4, so a Scorcher built beside the lamps could never burn anything: a player would hit the same trap as the bot did on seed 4. `SCORCH_REACH` is now 6 (cards, tile hint and the Livewire page follow; 1 Coal still clears 4 tiles). The Livewire bot lays its Poles toward Bloom ground as soon as ground exists and takes down a Gatherer's Hut beside a first Pole that houses and fields have boxed in (seed 2's net never left the Generator).

## 2026-10-23: The Ironfall and Livewire art batch is wired (PRs #135 to #139)
- Every building the batch painted (Boiler, Shard Boiler, Forge, Steam Shed, Beast Pen, Shard Lamp, Generator, Wire Mill, Power Pole, Order Board, Arc Lamp, Scorcher, Factory Floor, Shard Dynamo) draws its own picture at the old size and footprint; the placeholder tints are gone. A burning Shard Lamp draws the lit post.
- Rail draws Codex's pieces over the paved bed (straight, corner, T, cross, end, turned for the sides a tile joins; the end of a line is a Steam Shed or the last rail). Firebreaks lay their own strips, joined the same way, with no plate and no ground square beneath. The Firebreak art has no T or cross, so a junction is a straight with an end laid toward the third arm.
- Steam Cart and beast cart use their paintings, with the cargo fitted into each empty bed; the placeholder chimney and beast marks are gone, so a Steam Cart with steam up looks as it does without (the painting's puff is static).
- Wire, Steel Tools and the Shard have icons of their own. The Starfall Shard icon stays for the Starfall panels.
- All 29 research cards in the batch point at `research_<tech>` icons; the Firebreaks card is unused (Tide Watch unlocks the building now).
- The tide's young growth lies over every Bloom ground tile the tide made (grass sheet only: the sim keeps no former Field or wood).
- Tools only: `tests/tools/art_shots.gd` shoots a laid showcase in the real map view for a before and after.


## 2026-10-24: Glass interface skin (PR #147)
- Codex implemented Jon's selected Glass look across existing panels, bars, buttons, cards, toasts, message log and Sight; shared tokens live in `ui.gd` and semantic status colours are unchanged.
- Keep every existing layout rectangle and content margin. Four native Livewire comparisons match 237 / 353 / 258 / 239 visible control rectangles with zero geometry changes; keys retain their original measured text.
- Use borderless 16 px panels, 12 px cards, pill buttons, brass active fills/text, solid brass primary actions, round goods swatches and a top gradient with protected readouts. Raise panel alpha to 94.1% so bright-ground text remains as readable as before; small red Sight labels use a darker 98% chip to exceed their former outline contrast.
- Sight chips include padding in collision bounds, share at most eight labels including hover, and paint after flow lines; gathering, status meanings, saves and gameplay remain untouched.
- Before/after native screenshots, contrast calculations and reproduction are in `docs/art/glass-look/README.md`. Claude reviews and merges on green; Jon reviews the images.

## 2026-10-26: The first reset, Exodus, is built (Step 7, PRs #161 and 7B)
- Set out is a button on the Skyward card and in the game menu, with a confirm. It folds the run into the profile (v2: techs, marks, echoes, exoduses) and starts a new run on a new map. "Forget past runs" gives a true first run again.
- Carry: a known tech costs 30% of its materials (rounded up per item, before Tally Sticks and the Cairn), read glyph marks show their word, one Lumen echo per fully read Lumen set opens its card at minute 0 (it still needs normal materials). Map, buildings, stock, people, research progress and Starfall choices do not carry.
- Why 0.3 and not 0.5: bots on three new maps took 62 / 94 / 57 min at half price (mean 14% under run 1, with the hard map over the era band) and 56 / 64 / 55 min at 30% (mean 29% under, every era 8 to 16 min). Eras below 8 min are the floor, so it goes no lower. Value is `Data.EXODUS["known_share"]`.
- First runs are untouched: an empty carry changes nothing, goldens did not move.

## 2026-10-27: Several runs to the true ending, three endings by lean (the project owner, six cards; Step 7C)
- **Several runs.** The true ending takes about four runs; every run is a telling of the same history, and run 1 ends at Skyward on a cliffhanger, not a loss.
- **Three endings, offered by the lean.** The three resets are three endings: Exodus is always open, the Cataclysm needs the Lumen as enemies, the Time loop needs them as allies. Every reset changes the map, except that the Cataclysm keeps the seed and turns the old town into ruins (page 12: "we want the map to change", read as a changed land).
- **Lore.** The Kith are Kin: the first shards were an earlier Lumen ship and the Kith are its children. The Bloom is what is left of a world whose magic broke it, and a Cataclysm makes a new Bloom. See [03](03-world-lore.md).
- **Gifts.** Exodus gives blueprints, Cataclysm gives relics, the Time loop gives memory. Every ending keeps what the Kith know.
- **Skyreach** opens only from run 2.
- **Built in 7C:** the ending card and its locks, the three handoffs, ruins and dormant Bloom patches, the Time loop's trust, the `skyward_end` cutscene, the `fireside` scene after any ending and the profile's tellings (see [18](18-roadmap.md)). One call of ours: after a Cataclysm the Lumen "start one step lower" is the wary start (trust 0, no guests), the only step below a guest's, since trust cannot go under 0.

## 2026-10-27: Paint the story of many tellings (PR #165)
- Codex follows the owner's new art-only brief: 1586×992 stills, approved Sela/Kith miniature references, central 80% story action, calm dark caption foregrounds, no baked text; Claude wires after review.
- Skyward is a hopeful cliffhanger: an inhabited warm town, a thin cyan mast hum, a distant low Bloom horizon and Sela's quiet promise. The fireside Hearthkeeper and four children carry the story onward.
- Subsequent independent art groups cover the three exits/new valleys, Kin and broken-world reveals, the distant Skyreach promise, three transparent painted busts, and ruins/dormant growth/relic miniatures. Cyan remains Lumen; magenta/sickly green identify Bloom. No global scale, gameplay or UI change.
- Native player comparisons and provenance accompany the first group; later map/icons are reviewed at 48/20 px. Skyreach buildings and other held UI/overlay work remain deferred.

## 2026-10-27: Blueprints (Step 7D, the Exodus's gift) and the 70% share
- **What was built.** The Blueprints tool and panel, a plan queue (parts place in order as tech, ground and materials allow), banking by ending (only an Exodus banks the run's book), and the AI player keeping and laying blueprints in the pace tool. See [18](18-roadmap.md), "Blueprints as built". The spec's "haulers build as usual" has no mechanism (ordinary buildings are paid and placed at once), so plans place themselves.
- **The director's call (2026-10-27):** measure at full price first; if the gain is under 3 minutes, parts laid from a banked blueprint cost 70% (`Data.EXODUS["bp_share"]`, each item rounded up), blueprints saved this run stay full price; if still under 3 minutes at 70%, report it and do not go lower.
- **Result.** Not faster for the bot: full price +5.1 / +12.0 minutes over 7B (55.8 / 54.6) on maps 1001 / 1004, at 70% +0.0 / +6.5, roads-only -3.5 on 1001 but not won on 1004, yards at 70% +0.0 / +1.3. The bar (3 minutes faster on both, no era under 8) is not met; the mechanism and 70% stand, with the measurement as the record.
- **Revised bar (director, 2026-10-27 12:30pm).** Blueprints save a player's clicks, not the bot's materials, so a time bar cannot show their worth. New bar: at 70% no more than 2 minutes slower than 7B on the same map, 50 to 75 minutes, no era under 8. The bot now lays a blueprint only once its types are known and the stores hold half its cost. Rerun: 1001 55.8 (was 55.8), 1004 54.6 (was 61.1); both pass. The Mac launch checks the real value.

## 2026-10-27: Relics (Step 7E, the Cataclysm's gift)
- **What was built.** Three relics under the three heaviest ruins of a Cataclysm run, dug out by a Kith crew from a road beside the ruin in a minute: the Everburning Forge (a Forge that burns nothing), the Old Lantern (shardlight twice as far) and the Founders' Cart (haulers within 8 tiles carry 50% more). A relic is used up with the run. See [18](18-roadmap.md), "Relics as built".
- **Our calls.** The crew is a scout with dig phases, so the Sim, the save and the people list needed almost nothing new. The Forge and the Lantern are the existing building types marked as relics (a new building type would have joined every test that walks the building table); the Cart is a drawn cart on open ground, not a Storehouse, so it cannot pull haulers to a remote depot. The bot digs the Lantern and the Cart and leaves the Forge, which it builds in its own yard beside the Boiler.
- **Result.** Bot Cataclysm runs on the same seed as run 1 were won in every era, 8.1 to 13.4 minutes an era (map 1: 54.5 minutes in all, map 4: 57.1). The bar is met.

## 2026-10-27: Cataclysm tune, dormant patches 12 or more tiles from the Hearth
- **Why.** The first bot Cataclysm run on map 2 lost Livewire: the dormant patches sat about 4 tiles from the Hearth, so the tide reached the town at the first engine. Map 4's patches were as near and took 38 buildings in its Livewire.
- **The director's call (2026-10-27).** Try in order, stop at the first that passes: 1) no patch closer than 12 tiles to the Hearth, two to four patches; 2) the patches wake 5 game minutes after the first engine ("The old ground stirs"); 3) cap the patches at 2. Bar: maps 1, 2 and 4 won, Livewire 8 to 25 minutes, the tide still visibly takes buildings.
- **Result.** Step 1 was enough (`Data.ENDINGS["patch_clear"]` = 12): all three maps won, Livewire 9.2 / 12.3 / 7.9 minutes, 6 / 19 / 7 buildings taken. Map 4 is 0.1 under the 8-minute floor: CONCERNS, accepted as bot noise by the director. 10 tiles was checked once and was not better (map 2 lost its teeth, 2 buildings; map 1 was still computing after an hour). Details and the table in page 18.

## 2026-10-27: The old marks, glyph sets 7 to 9 (Step 7F)
- **What was built.** Three sets beyond the six, found at a hidden first ship's site (a fourth Expedition Post target) from run 2 on: The First Ship (Ship, Kin, Home), What Broke (Shape, Broke, Hurt) and The Way Out (Door, Heal, Go, read only while the Lumen are allies). Reading each plays a short scene (`kin_reveal`, `broken_world`, `way_out`). Reading The First Ship makes every later run begin one step warmer. Run 1, the six sets, the Warning and the goldens are untouched.
- **Our calls.** The old sets live beside the six (`OldShip`, `Data.ENDINGS["old"]`) and are optional, so the Warning never waits on them. They reuse words of the six and add three (Ship, Broke, Door); read words settle only within their own group. The site is chosen by a fixed scramble of the map, reachable in a day. In a Cataclysm run What Broke is found at the largest ruin (the director's call, 2026-10-27, to match the draft words: "found in the sprouting ruins"), through a fifth Post target; every other run finds it at the ship. The AI player fetches them from the next PR on (director, 2026-10-27: bots use everything learned in earlier runs).
- **The words.** Drafted for the project owner's review (/mnt/project-files/step7/glyph-sets-7-9-draft.md); the merge waits on his answer.

## 2026-10-27: The tellings' art wired (Step 7)
- **What was built.** All 29 of Codex's paintings (PRs 165 to 170) are in use: the ending and next-land stills, the lore stills, the elder's portrait by the fireside caption, the ruins, swept ground, dormant Bloom, dig and first-ship tiles, and the three relic icons.
- **Our calls.** The fireside grew from one still to two (the ending's painting first) rather than adding three sequences, because a story id may start one sequence only. The next land is its own one-still sequence queued after the opening, so a Time loop's different valley follows the opening instead of replacing it. The two-painting tiles pick by `Rendered.variant` on the tile and the map. Feed and dig status stay text (an icon there would be a UI change Codex's brief holds).
- **Left for 7G.** `portrait_sela` and `portrait_bloom` go on the Chronicle's People page.

## 2026-10-27: The Chronicle (Step 7G)
- **What was built.** The book from the Chronicle Crossroads picks: a sky of tellings (one constellation each, a star per choice, a line of light from each ending to the next telling), many voices, whispers for the roads not taken, Embers, and the pages Lore, People and Endings. Opened from the title screen, the pause menu and between tellings. See [18](18-roadmap.md).
- **Our calls.** Four pages (the director's list) with Watch buttons on every page rather than a fifth for scenes. A road not taken is a whisper on the star you chose, never a faint star. Embers are judged from the telling's story ids and state when it ends, so the Sim and the saves gain nothing. The Bloom's fragments begin with the third telling. The words are placeholders in the draft's voice, kept in `scripts/chronicle_words.gd` for review.
- **Left out on purpose.** Minutes per era and the peak town size: the Story block keeps no event times, and adding them touches the save. The numbers kept are the totals at the end of a telling.


## 2026-10-28: Kith, then Kin after the reveal (Step 7)
- **What was built.** The people are "Kith" until the first ship's marks (glyph set 7) are read, then "Kin" on every screen of every later run. Reading set 7 plays the reveal, which now ends on the Hearthkeeper by the fire: "We were never only Kith. We are Kin." Then one card, "A new name: Your people are now called Kin.", once per profile. The Lore page reads "The Kith learned they were Kin of the Lumen...".
- **Our calls.** One display-name function (`KinName.say`, scripts/kin_name.gd). Every Label, Button, RichTextLabel and tooltip goes through a Translation that rewrites the text as the control shapes it, so no string is edited by hand and the Data words, code ids and save keys stay "Kith"; the few texts that are drawn (popups, pills, the tech board, key-hint buttons) call `say`. The reveal's line and the Lore line are kept as written. The profile holds `kin_known` and `kin_told`; a profile from before them is Kin once its story holds `ship_read`. The name changes after the reveal has played (or at once when cutscenes are off), and the card follows it.
- **Left out on purpose.** The scripted bots and the AI player never show the name; the Sim has no Kin switch. A first run and the goldens read exactly as before.

## 2026-10-28: The old square survives; the old edge burns (Step 7, Cataclysm run 3)
- **What was built.** Nothing within 8 tiles of the Hearth is left as ruins. A Road laid on rubble clears it and gives its Stone with no extra step (Demolish still works; a ruin that holds a relic is dug out first). The rubble's tooltip and a building's refusal on rubble say "Lay a road over it to clear it (gives Stone)". Dormant Bloom patches sit at least 20 tiles from the Hearth and beyond the old town's 90% edge, 2 to 4 of them.
- **Our calls.** A big old town (150 to 180 buildings) buried the new build area in rubble and the 12-tile patches sat on the new town's edge, so one rule for the square and one for the rim, not a patch per symptom. The map 2 clay stall was the same rubble (no bot change). Patches fall back to 20 tiles alone when the old town reaches the map's rim.
- **Result.** All six chains won every run 3 era, 54.8 to 62.8 minutes; Livewire 6.7 to 6.8 on three cells is under the 8-minute floor (CONCERNS). Tables in page 18.
- **Floor (director, 2026-10-31).** Livewire at 6.7 to 6.8 minutes is accepted as the known-techs effect. From run 3 on the era floor is 6 minutes for an era played twice before; runs 1 and 2 keep 8.

## 2026-10-31: Skyreach, the sixth era (Step 8A)
- **What was built.** From run 2 on, Skyward opens the sky instead of ending the run. Signal Towers survey the 6 sectors of the sky; a surveyed sector shows its landfalls 90 s ahead; landfalls start Bloom patches that spread as the tide does; the Skyreach is raised on a site the first tower finds, in three single deliveries, with the Lumen's help speeding a stage by 30%. Its third stage ends the telling and opens the endings card. Run 1 is as it was. Page 32.
- **Our calls.** The Signal Tower is a building of its own, not a Watchtower upgrade (no change to the Watchtower or its saves). The Bloom reuses the tide's rules, so every answer the player already has (Scorcher, Arc Lamp, Firebreak) works. Falls are seeded from the map, so a map falls the same way every time.

## 2026-11-01: The tower's ground holds (Step 8A follow-up)
- **What was built.** The Skyreach tower and the road tiles linking it to a depot cannot be overgrown by the Bloom, in every run. Page 32.
- **Tried and dropped.** Holding the Livewire tech goal while the Bloom grows (Bloom 1526 to 2303 tiles at the Skyreach start). The chain-built run 3 on map 1 still does not finish with the hold: its roads were taken before the tower stood (Step 8 report).

## 2026-11-01: The true endings (Step 8B)
- **What was built.** Seal Solace, Heal the Bloom and Leave together, shown on the ending card once The Way Out is read while the Lumen are allies. Heal needs an earlier Cataclysm, Leave an earlier Time loop. Each plays a three-still cutscene ending on the fireside ("And that is how the telling became whole."), earns a gold star in the Chronicle, and asks Another telling or the title. Page 32.
- **Our calls.** An ending is just another ending id in the profile (`seal`, `heal`, `leave`), so every Chronicle and carry rule that reads endings works unchanged; the earlier endings are `carry.reached`. The stills have no painted art yet (Step 8D); the cutscene tests list them as unpainted until Codex delivers.

## 2026-11-01: The cycles (Step 8C)
- **What was built.** After a true ending each telling is a cycle with a strain more than the one before, up to five: a 10% faster tide, one more fall in every landfall wave, 20% lean stores at the start, then the tide and the falls again. The title shows "Cycle N" and the Chronicle draws a second band. Page 32.
- **Our calls.** "Start stock" is the starting stores (10 berries, 8 in a lean cycle) since that is all the stores hold at the start. A cycle is counted in tellings from the first true ending on, so a Cataclysm after a true ending is cycle 2 as well. The strains read the profile through `carry.reached`, so a loaded run keeps its cycle.

## 2026-11-01: The Skyreach keeps room and its way holds (Step 8A follow-up)
- **What was built.** The Skyreach site lies 3+ tiles in from the map's edge with two open sides; the way from a depot to the site and the ring round the tower are held against the Bloom from the moment the site is found. Page 32.
- **Why.** In the chain-built run 3 (a Cataclysm after an Exodus) the tower on map 4 sat on the map's edge with its one road tile taken, and on map 2 all four of its sides were Bloom. Not done at 40 min on maps 1, 2 and 4 before the change. With the site rule alone: map 1 16.0, map 4 23.7 min. With the ring and the way too: map 2 20.6, map 4 22.5, and map 1 not done again at 40 min (the tower unlinked at Copper 117 of 120 with 3 in stock). The chain-built run 3 stays marginal on map 1; the cells that passed (run 2 maps 1 and 2, run 4 map 1) stand at 11.1, 12.9 and 11.9 min. Details in the Step 8 report.

## 2026-11-05: The Skyreach art is wired in (Step 8D)
- **What shows now.** The Signal Tower is drawn idle, and lit while a landfall is coming in its sector. The Skyreach shows the stage that stands (foundation, scaffold, wired shaft, finished). Both stand on one tile and rise above it, bottom centre two pixels above the tile edge, scaled with the zoom (`scripts/sky_art.gd`). The card and build bar show the idle tower and the finished Skyreach.
- **Map marks.** The sector edges, the landfall ring (the countdown sits in its clear middle; the faint reach of the patch stays, because it tells the player how much the Bloom will take), the site ring and the gold way glow along the road shoulders (straight and corner pieces, turned to the way). Where the road is not laid yet the way keeps its thin line. A seed falls on seen ground in its last 1.6 seconds (descent, near impact, splash). The splash is one of three, picked by the tile: the atlas frame or either alternative.
- **Endings and the Chronicle.** The nine true-ending stills load by name, so they play with no data change. A gold ending star in the Chronicle draws Codex's star.
- **Our calls.** Nothing changes in the simulation or in a golden. If a picture is missing the old drawn stand-in shows.

## 2026-11-04: Skyreach and true-ending art (PR #190)
- Codex carried the Way Out tower's tapered stone ribs, cyan diamond and two-tone glyph ring into its construction stages. Both Skyreach and the lens-headed Signal Tower use one tile, with the taller sprites drawn upward from the base.
- Landfall uses magenta-green with an open countdown center. Survey edges use low-contrast cyan, while the site's ring and the protected road edges use pale gold.
- The true-ending paintings follow the existing tower, first-ship hull, Bloom and Sela references. The picture carries each ending beat above the lower caption area.
- The Chronicle's gold ending star keeps the existing warm point of light and adds a soft four-point glint.

## 2026-11-04: The playtest log (measured metrics M1 to M15)
- **What was built.** Claude added a local playtest log, off by default (`-- --playtest-log` or `user://playtest_log.cfg`), that writes raw events as JSON lines under `user://playtest_logs/`: no network, nothing in a save or the profile. A summarizer (`tests/tools/playtest_summary.gd`) turns one log into the fifteen rows of the fun rubric with each target and PASS, MISS or N/A. Page 25.
- **Our calls.** The log is an observer held by the Seasons block and fed by the town's and the research board's signals, so the Sim gains no field and no line (the sim-surface convention test holds) and the state hash is the same with it on or off. The raw events are not scores, so a row's rule can change without playing again.
- **Why.** The 1 to 5 scores are opinions; Jon wanted numbers beside them for the two fresh-eyes playtests.

## 2026-11-05: No silent gates (fun playtest 1)
- **What was built.** Claude added `scripts/chain.gd`, one walk back through the tech data that names the first step standing in the way of a tech: shown under the current goal, on the locked card of the building the goal asks for, and as the reason for a refused research. Dragged lines and ground refusals name the tile and the ground; requirements are `Needs:` lines. Page 25.
- **Our calls.** Techs stay out of view until the goods they cost have been held (the pillar is kept); only the goal's own building is shown early, locked. `gravel_road` is a faster road tier, not a road for gravel ground, so the terrain rule stays and the refusal says to go around.
- **Why.** Both fresh players lost over half an hour to a gate the page never named. No simulation change, so the goldens did not move. (A Twine Post that hauls by itself was tried and backed out: it shifted the Stone Age run and the earned Livewire bot then lost its mines to the Bloom. It needs a Livewire bot fix first.)

## 2026-11-06: No dead air, and the page says the same as the stock (fun playtest 2)
- **What was built.** Claude ended the dawn's goal list on the Falling Star gate; added `scripts/chores.gd` (a minute of hand work; five of one good names the machine that makes it, first two eras only); named the controls in the hauler wait; made "Needs X", "Food is short" and the food readout come from the same numbers as the stock; made refusals carry a reason; and warned when a building is boxed in where no road can reach.
- **Our calls.** A warning, not a refusal, for a boxed-in building (it still works by clicks early on). The Falling Star goal is a goal like the other eras' gates, not a new timer: the era starts the moment it is discovered, so "all met" and "next era" are the same moment. No cost changed; if fun-3 still shows the Stone Age over 25 minutes, costs are next, on the director's numbers.
- **Why.** Both fresh players hit the worst moment of the run after "all met", and read statuses that contradicted the stock (food short with 827 food, Needs Fiber with fiber in stock). No simulation change, so the goldens did not move.

## 2026-11-06: The AI player's table reaches the reset (fun playtest 2)
- **What was built.** Claude added `tests/tools/ai_story.gd`: the Glyph Wall's marks and a guess move, scenes to watch or skip, the ending card and an ending's details, `set_out` into the next telling, and the Chronicle, all through the game's own commands. Page 25.
- **Our calls.** A mark's handle names its place, never its word. The table keeps its own profile, deleted at the start, so a replay plays the same tellings. No simulation change.
- **Why.** Both fun-2 players stopped before the reset because the table could not read glyphs, open the ending card or begin a second telling; fun-3 needs them to play on.

## 2026-11-06: The Twine Post runs itself, and the Livewire bot lights its Pole chain
- **What was built.** The Twine Post (`self_hauls`) now loads its own fiber and puts its rope away once a Kith works it; a click only rushes it. The Livewire bot (`_guard_chain` in `tests/autoplay_livewire.gd`) sets an Arc Lamp beside each live Pole that no lit lamp holds (up to 6, the Pole nearest the Bloom first). The goldens for Bronze Dawn and the first Bronze moved once (Stone Age 17.5 / 14.9 / 13.5 min on maps 1 / 2 / 3).
- **Our calls.** A lit lamp keeps the Bloom off its Poles, so the south's lamps and Scorcher keep their power; this is what a player does and not a bot-only rule. The earlier try of the self-hauling Post was backed out because the bot lost its mines to the Bloom; the cause was the south deed lost when the Bloom cut the Pole chain, not the Post.
- **Why.** Both fresh players hand-fed the Twine Post for 170 Rope. Bot times with both changes (Livewire on maps 1, 2, 4 and the earned run): about 14 to 16 minutes each, every era inside its bar.

## 2026-11-09: Fun playtest 3 fixes: needs name their source; clay survives the Bloom; Cairnfire still opens the Lantern
- **Decision:** (1) A "Needs X" status and a building goal's IN THE WAY line are built from the data (`scripts/needs.gd`), so a need cannot ship without naming its maker. (2) Refusing the Light gift opens the Shard Lantern anyway, like Growth and Craft. (3) The tide keeps clay banks (`TIDE_KEEPS`), so the recovery path after the Bloom takes every Kiln, Bloomery and clay hut is to dig clay by hand and, with a Trading Post, swap 3 of any other good for 1. (4) A start does not idle the makers of the current goal's goods; a pause says how to resume. (5) The cards show trust and cost from the same numbers as the rules.
- **Why:** Two players stalled on "Needs shardlight" (7 and 14 minutes), the journalist on a Bloom that ate every producer of Clay (no iron, no reset).
- **Not changed:** costs and rates. The brick and clay supply-and-use table is a report, and the director decides tuning from it.

## 2026-11-10: A swap keeps a floor; distances and fixes are named (fun playtest 3, part C)
- **What was built.** A Trading Post or Market never swaps the stockpile below its floor: what the player set ("Keeps at least"), or what the goal in front of them still wants of that good. The pole goal and a dark machine say how far the nearest pole is; a hauler wait names the fix (+ on the depot's Haulers row); a gate goal shows the price after the known-tech discount; the table logs the endings card, details and Chronicle.
- **Our calls.** The floor defaults to 0 for the player and follows the goal on its own, so the bots' swaps only change where a goal needs the good. The Stone Age techs already got the known-tech discount; the report that run 2 prices them in full was the gate goal's words, now fixed.
- **Why.** A standing swap drained Steel from 159 to 25; "within 2 tiles" gave no number; the table's reset runs left M11 and M13 empty. No cost or rate changed.

## 2026-11-10: Step 9A, the early machine (huts run themselves)
- **Decision:** (1) A gatherer's hut whose Kith have learned the job by doing it runs on its own with no road, at half speed (`Roads.self_runs`, `Workers.SELF_RUN_SLOW`); a road still makes it full speed. There is no click-to-send any more: the hut card, the food warning and the goals say so. Hold-to-gather stays as the opening minutes. (2) The Stone Age goal list is 13 bigger goals (was 22); each building or tech goal keeps its IN THE WAY line. The first goal says to hold on trees, berries, stone and flint until a Kith learns each. (3) The Kiln goal begins "put a Clay Hut on a road" so clay is never the silent gate. (4) A Twine Post at a full Rope store says "Idle: plenty of Rope" (`Workers.plenty_of`) instead of reading as a stall.
- **Why:** Fun playtest 3: the click chore and the long tutorial were the lowest-scoring items ("knowing is progress" 2 of 5). Fresh players spent the Stone Age sending trips by hand.
- **Not changed:** costs and rates (9C tunes them). The bot Stone Age is brick-limited: Preservation 30, Baking 80 and Bronze Dawn 90 Brick, with clay made by hand.
- **Goldens (9A):** run 1 goldens moved once: Bronze Dawn at 921 s (was 1050) on map 1, 955 s (was 896) on map 2, 942 s (was 809) on map 3; first Bronze at 1505, 1565 and 1510 s. Pacing bots: Bronze Dawn at 15.3, 15.9 and 15.7 minutes on maps 1, 2, 3 (map 4 16.8).

## 2026-11-10: Step 9B, the founding (a run after an ending begins as the Kin remember)
- **Decision:** (1) A run after an ending that finished at least one era begins with ten founders (`Founding.START_KITH`) who know every job the last telling learned (`Carry.jobs`, from the profile's knowledge), so huts run themselves from the first minute and nothing is gathered by hand. (2) Every tech the Kin learned costs nothing and is learned as soon as it can be (`Founding.tick`, once a second); the four gates (Bronze Dawn, The Falling Star, Livewire, Skyward) keep their full price, which still decides the pace until 9C. This replaces the 30% price. (3) An era the last telling finished (it went on to the next) has one goal, "Reach <its gate>", with "Last telling: N min. This telling: M min" beside a live clock, in place of its tutorial goals; no hints are shown in it. The era the last telling began and did not finish keeps its full list. (4) The town as it stood when the Falling Star came is kept as the founding plan (`Carry.founding`, saved in the profile by every ending) and the new-land card offers "Lay the founding plan": every part is queued through the Step 7 Blueprints (`Blueprints.lay_plan`) at the share of the price a carried plan costs, with its corner where it sat from the Hearth. Parts the new ground cannot take are dropped and named in the log. (5) The new-land card lists "What the Kin remember": the founders and the minutes each remembered era took. Tech cards say "Remembered: free to learn" or, for a gate, that it asks its full price.
- **Why:** Fun playtest 3 scored "knowing is progress" 2 of 5 for both players: run 2 replayed the whole tutorial from 3 Kith.
- **Measured (bots, run 2 from run 1's end, minutes per era, Stone Age / Bronze Dawn / Starfall / Ironfall):** map 1 9.5 / 8.2 / 12.0 / 7.6 (Livewire 9.0 played alone from its start, so Skyreach at about 46 min); map 2 13.0 / 7.8 / 11.7 / 8.5; map 4 15.1 / 9.7 / 11.3 / 8.8. Run 1 was 15-17 per era. The 5-8 min bar holds for Ironfall only: the Stone Age and Starfall are gate-limited at full gate price (brick and Rope), and the 40-min bar is not met. Both wait for 9C rate gates. The bot's workshops rest while a later run's laid town has no hut for a raw good a Dwelling eats (map 4 once sat 35 min with no Fiber hut).
- **Not changed:** gate costs, rates, run 1. A cost or rate gate (9C) is the next lever.

## 2026-11-11: Step 9C-1, the flow view and "at this rate" (no cost or rate change)
- **Decision:** (1) A flow view (the Flow button by the Sight button, or key F): one row per good with made and used a minute, the net, the stock and the buildings that make it with how many wait and on what (`FlowView`, `scripts/flow_layer.gd`); the goal's goods sort to the top. (2) A bottleneck line for each good the goal still needs, walked one step back to the input that holds its maker up ("Brick is held by Clay: 1 Clay hut, it is working; add a hut"), with a ring on that building on the map while the view is open. (3) Goals that need goods show a second line, "Brick 34/90. At this rate: 4 min. One more Kiln: 2.5 min." (`GoalSums`), which says "One more Kiln won't help: Clay is short" when the new maker's input is not coming in. (4) A telling that has finished the Starfall runs the Falling Star's story clocks at 40% of their length (`Starfall.STORY_PACE`: the landing, the arrival, the Wall's copying, the guesses talked over, the wait for a moment), and the marks the Kin read before go onto the Wall at once and are read at the next look.
- **Why:** The director's Step 9C spec: every "dead air" finding comes from gates a player can only wait on. The numbers are shown first; the rate gates (9C-2) follow once fun-4 reports.
- **How:** the rates are the top bar's window (30 s) from `Economy.flows`; the test compares the view's made a minute, read once per window for five minutes, with the supply ledger's within 2%.
- **Not changed:** costs, rates, gates, run 1, the goldens.

## 2026-11-15: No trapped telling (fun playtest 4 fixes)
- **What was built.** (1) The Livewire tide keeps every ore seam the town still needs (clay, copper, tin, coal, iron): a seam tile stays minable with a Bloom border (`Rules.SEAM_GROUND`). Its first push (300 s in, 3 tiles) aims at open ground, not the nearest mine. (2) The first Scorcher and the first Arc Lamp are free (`free_first`), the techs for them cost nothing, a Scorcher burns a tile every 15 s (4 a minute), and Kith in a digging crew shelter their tile. A new Dwelling must stand within 6 tiles of the Hearth or a Storehouse, and the Kith line says "homes for N, N free". (3) A tech or building the player can't reach yet says what it needs first ("X needs A and B first"); a Teardown part is named only when the tech can't be researched directly (the Shard Dynamo goal named the Bench wrongly). Hauler rows say what a depot takes. (4) The Bloom warning counts down live ("about 3 min 20 s", in 5 s steps). (5) The goal line asks for the first Gatherer's Hut right after the first fiber goal, a Kith learns a job after 3 hand gathers (the first after 2). (6) From Ironfall on, when no goal has moved for 10 minutes, the endings card offers "Set out early": the Exodus ending with half the blueprints, half the techs and half the glyph sets (`Carry.earned(s, true)`, `Profile.bank(..., early)`). (7) The AI table page prints the founding plan and "What the Kin remember" and has a `lay_plan` move, covered by the every-card-has-a-move test.
- **Our calls.** The seam rule is the tide's, not a bot rule: a player who needs iron can always reach it. The early set-out is half of an ending on purpose, so it is a way out of a stall and never the fast road.
- **Measured (bots, one continuous run per map, minutes per era, Stone Age / Bronze Dawn / Starfall / Ironfall / Livewire):** map 1 15.7 / 17.6 / 14.7 / 14.6 / 55.4; map 2 14.5 / 18.4 / 15.3 / 18.2 / 51.8; map 4 16.4 / 18.9 / 13.7 / 18.4 / 51.6. Every run now finishes Livewire (the old baseline stopped at 62 min). The newcomer bot places its first hut at 2 min 46 s and the first hut hauls at 2 min 51 s on maps 1, 2, 4 and 8 (bar 8 min, aim 5).
- **Not changed:** gate costs and rates (9C-2 and 9C-3 wait on the director's numbers).
- **Goldens (moved once):** Bronze Dawn at 1041 s (was 921) on map 1, 787 s (was 955) on map 2, 870 s (was 942) on map 3; first Bronze at 1494, 1479 and 1384 s (was 1505, 1565, 1510). The pacing bot now hand-gathers the stone a hut needs when a Dwelling lacks a good a hut makes (it stalled on one real-game seed for 18 minutes); the Falling Star floor in the pacing test is 6 minutes, not 7.

## 2026-11-17: The first sounds play (Claude; Codex made the files, PRs #209 to #211)
- **Decision:** (1) Every effect and loop in `audio/` now plays, from `scripts/sound.gd`. Blocks note what happened on a static cue bus (`SoundCues.add("craft", tile)`), which keeps nothing unless the game's Sound node is listening, so the simulation, the tests and the bots are untouched. (2) A busy settlement stays calm by rule (`scripts/sound_mix.gd`): each cue waits out a gap (a craft 0.45 s, a delivery 0.5 s, a Bloom spread 2.5 s), each group holds a few voices (building 4, work 4, the Bloom 2), ten sounds at most at once, a sound fades with its distance from the middle of the view (full inside 9 tiles, gone at 36, further when zoomed out), and after five everyday sounds in four seconds the next ones play up to 9 dB quieter, past fourteen they are dropped. Goals, discoveries, glyphs, era bells, landfall warnings, endings, cards, refusals and clicks always get through. (3) The valley's ambience is day until the Falling Star, then night, fading over 6 s; the Bloom bed, Scorcher fire, Arc Lamp hum and carts loop under it and fade with the nearest source. (4) The pause menu has Mute, Volume, Effects and Ambience, kept in `user://sound.cfg` apart from the run save and the profile. Music stays on hold.
- **Why:** The sounds were made to a loudness target (effects -18 LUFS, ambience -28), so the work is in the choosing: what is worth hearing, and never a wall of noise at 3x speed with forty huts.
- **Not changed:** the simulation, goldens, costs, rates. Hut harvests and hauler deliveries play only when near the view.

## 2026-11-18: Fun playtest 5 fixes, part A (rival users, flow on the table, roads, deeds latch)
- **What was built.** (1) The flow view's bottleneck line names a rival maker that eats the short good to make what nothing open needs ("Wire is held by Copper. Crucibles take 78% of it to make Bronze, which nothing open needs. Pause them?") with a Pause them button; from the Ironfall bot on, the bots pause such makers too. (2) It also names a maker shortage: "Copper is held by Smelters: 1 Smelter, copper ore piling up. One more Smelter: +6.0 a min." (3) The table's page prints the flow: AT THIS RATE, HELD UP lines with the building's spot, the goal's goods with made and used, and a `flow` move that lists every good (`"pause_them":true` presses Pause them). The goal panel already shows "at this rate" by default. (4) Roads stay an upgrade: after Paths & Haulers a hut whose Kith know the job and that has no road keeps running at half speed and says "Slow: no road (a road doubles it)"; anything a hauler must serve still says "Needs road". (5) Gate deeds latch: Skyward's two deeds stay met once the goal that names them has ticked, so a Scorcher with no Bloom in reach (or a lamp the Bloom takes later) never costs the player a deed they met. A Scorcher with no Bloom in reach reads "Ready: no Bloom in reach".
- **Why.** Fun playtest 5 (journalist 199 min): one smelter choked the line, Crucibles ate the Copper, and every hut flipped to "Needs road". Livewire alone took 48.8 min on map 1 because Skyward's "south held" deed was read live and its Scorcher had nothing to burn from 17 to 48 min (research_blocked_by, 1747 s); the rival-user bot rule was right but a deed was in the way.
- **Our calls.** The latch lives in goals_done (saved) so no new save field; the bot's Re-hold rule asks the deed, not the live state. `FlowView.added_rate` moved from GoalSums so both lines share it. The two "south lost / held again" log lines and toast are gone: nothing is lost any more.
- **Measured (bots, one continuous run per map):** Skyward learned at 21.5 / 13.5 / 16.2 min of Livewire on maps 1 / 2 / 4, no building lost before it. The baseline's Livewire `length_min` (50-55) is the era limit the run plays to, not the time to Skyward: read `goal_minutes` for that. Stone Age / Bronze Dawn / Starfall / Ironfall (min): map 1 17.4 / 16.3 / 14.3 / 19.4; map 2 13.1 / 19.1 / 14.0 / 17.1; map 4 13.9 / 17.0 / 13.7 / 15.4.
- **Not changed:** costs, rates, gates, goldens.

## 2026-11-18: Fun playtest 5 fixes, part B (loud cards, Scorcher answer, Reach chains, fog, M1, resume)
- **What was built.** (1) A card that holds the clock says so: a sticky "Paused: a card is waiting" toast until the card is answered (the top bar has no room without a layout change). On the table, the waiting card is the first line under the decision line and says the game is paused; the table no longer runs game time while a Season card waits (as in the game), so a card never answers itself unseen. A season card nobody answers takes the answer that costs the fewest goods (`Seasons.cheapest`), not the first. (2) The Scorcher draws power from a pole up to 4 tiles away (was 2) and, with no road, its crew carries Coal or Charcoal in from the stores, two at a time (`Steam._hand_feed`); it never says "Needs road". The page's "The Bloom reaches the X in about N" line keeps one line per building, the latest. (3) Every remembered Reach goal names what stands in its way: the Starfall's walks the Glyph Wall, the Lumen Ward, the strangers' questions and the marks (`Needs.warning_note`). (4) A goal that lacks a raw good whose ground is still in fog says "No Clay found yet. The nearest fog that hides it lies north-east (8 tiles); an expedition or a road reveals it." (`Needs.fog_note`). (5) M1 counts the first two minutes in which buildings make goods; the player's hand harvests meanwhile no longer break it (a hut ran at 2:03 and M1 read 21.6). (6) The table saves the game at every era start (`era_save.json` and its profile) and a restart resumes from it, not from a replay.
- **Our calls.** Not built: "a tile being cleared can't be retaken" (burnt ground is never retaken; the director's case was a demolished Kiln's tile, handled by the looser Scorcher placement). The card cannot be hidden by a filter: no filter covers it today. No cost or rate changes.

## 2026-12-01: Fun playtest 7 fixes, part 2 (queued builds, Skyreach site and stages, Livewire chain)
- **What was built.** (1) Queued builds (scripts/build_queue.gd): on the player's map a building placed with only goods short stands as a site that takes what reaches the stores, never more than its price, and rises when paid; Demolish on it gives the goods back; it is saved (`sites` in the town). The goal panel and the AI page say "Bloomery waiting: Clay 39 of 70, about 3 min. One more hut: 2 min."; a goal for that building shows only this line. After the first two eras a hand-gathered raw good repeated five times in a minute says "A hut makes this for you: Clay." (2) Skyreach: the goal names the site's tile and its direction once a Signal Tower finds it, the AI page's map marks it `(` with a legend line (a queued site is `)`), and each stage shows goods as have of need with a "Waiting for" line and what the stores hold of the first. (3) The Lessons a tech asks (the Livewire gate) say to learn them at a Teardown Bench (build one first when none stands) from parts an expedition brings, naming where each part comes from.
- **Why.** Fun playtest 7: build costs were paid by hand (641 to 1812 chore hits an era), the Skyreach site took the journalist about 3000 tiles to find, stage goods had no amounts, and the Livewire gate listed the Lessons without naming the Bench.
- **Our calls.** The bots and the old tests leave `town.queues` off (only the map view's queue layer turns it on), so they meet the same refusals and the goldens do not move. Roads, bridges and fields are never queued (a drag is for what the stores can pay now). At most 6 sites wait. A site absorbs goods as they reach the stores, first come first served, so a long queue can starve a workshop's inputs; the goal line says which is waiting.
- **Not changed:** costs, rates, gates, goldens.

## 2026-12-02: Fun playtest 8 fixes (piles back, Skyreach have of need, loud pause, bots queue builds)
- **What was built.** (1) The four era gates ask their whole pile again: `RateData.live` is off, so `cost_of`, the gate lines, the Hearthfire's keep, Goal first's asked goods and the bots' rate building all read "no gate". Kept: "At this rate / One more X" on pile goals, the flow view, the Hearthfire, charcoal and seams, queued builds, Goal first, the era saves. The rate machinery stays in the code and is tested with `live` on. (2) The Skyreach stage building's status, the goal line and the table page's GOAL line say the goods as have of need ("Steel 12 of 30, Stone 0 of 400. Waiting for 18 Steel, 400 Stone (Steel in the stores: 428)"); the bare "Waiting for goods" is gone (the page called `goal_text` without the game). (3) While a card holds the clock a red "PAUSED: a card is waiting" band sits under the top bar and the table page's first line starts with it. (4) A test pins that a hand pause and the standing orders survive every era change and a save. (5) From Ironfall on, the bots queue a build short only of goods when the stores hold half of every good in it, one site at a time (tests/autoplay_rates.gd), as a player does. In the Stone Age and Bronze Dawn the stores are the research's: bots that queued there ran the Stone Age 31.7 min and Bronze Dawn 19 to 20 against 15 and 17.
- **Why.** Fun playtest 8: run 1's gate waits were 1.5 to 4 times fun-6's piles in every era but Livewire (Bronze Dawn to the Falling Star 14 and 30 min against 8) and run totals did not improve; the Skyreach stage still read "Waiting for goods" with 428 Steel in stock; pages behind a card looked alive.
- **Our calls.** Bug-Hunt's "Crucibles came back un-paused after an era change" could not be reproduced in the game: pauses and orders survive every era event and a save in the new test. The likeliest cause is the stage-start tidy (`StartTidy`), which resumes everything when a test resumes from a stage start; it is not in the real run.
- **Measured.** Bots on maps 1/2/4 with piles back: Stone Age 15.2/13.8/14.5, Bronze Dawn 17.1/17.4/18.2, Starfall 13.7/14.0/13.7, Ironfall 15.2/11.9/10.9 (14.8/12.2/10.9 without queues). Livewire alone from the same start: 11.2/17.0/10.3 with queues, map 2 15.7 without (inside the 10 to 18 bar).

## 2026-12-03: Stone Age fixes after fun playtest 8 (free hut on Fiber, Clay line, machine line first, tick logs)
- **What was built.** (1) The first, free Gatherer's Hut starts on the Fiber when its reach holds any and the food is not short (else as before: the nearest good). The hut goal line says so. (2) The first Clay gathered by hand, with the hut known and no hut on the Clay yet, puts "Put a hut on the Clay, on a road, and it gathers it for you." under the goal (before: five in a minute, minute 19 in the playtest). (3) In the Stone Age the machine line comes first under the goal, on the game's goal block and the table page. (4) The playtest tick logs Fiber, Clay and Stone stock, idle Kith and huts by good.
- **Why.** Fun playtest 8 run 1: the Stone Age took 40.7 and 47.7 min against the bots' 14; the players hand-gathered Fiber (410 to 513 harvests) with a free hut on the berries, and Clay with no word of a hut until minute 19. Breakdown: director/stone-age-breakdown.md.
- **Our calls.** The bots' Stone Age is unchanged (maps 1/2/4: 15.2/13.8/14.5 min). Bots still queue builds only from Ironfall on: in the Stone Age and Bronze Dawn the stores are the research's, and bots that queued there ran 31.7 min and 19 to 20 min against 15 and 17.

## 2026-12-11: Solace is not an idle game (the project owner; the director)
- **Decision:** the genre is automation / incremental progression with eras and resets. "Idle" is dropped from the pitch, the pillars and the core loop. Short downtime while the machine runs is normal and wanted; waits of many minutes, leaving the game running, or progress while it is closed are not part of the game.
- **Why:** the project owner: "it's totally normal to spend some downtime during automation games, but idle implies many many minutes or even hours or even letting your computer sit." The idle label pulled the design toward long waits; the fun playtests agree (the rate gates' 14 to 30 minute holds scored worst and were reverted to piles on 2026-12-01).
- **What it rules:** pillar 2 now says watching is a short breather, a few minutes at most. The playtest bar for it already exists: M6 misses on any stuck spell over 5 minutes. No offline progress, now or planned. A timer the player must sit through (a gate hold, an expedition, a research, a season) should leave something to decide meanwhile.
- **Replaces:** "idle feel" in the core loop (06), "idle game" in hands to haulers (14), and the pitch's genre line.
