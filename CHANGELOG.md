# Sharpie's Gear Judge - Version History

## 🚀 v3.16.1

### 🐛 Fixes
- **Wearing your off-spec set:** an item could look like a main-spec upgrade while you had something better in your bags, because upgrades are compared with what you wear. The tooltip now adds "You already own better" and names the item, and loot alerts and loot roll arrows skip it. The score and % still compare with what you wear.
- **Off-spec upgrades:** fixed a few wrong answers: rings and trinkets could be compared with the wrong one of the two you own, two versions of an item with different suffixes could share one result, and a weapon or off-hand that needs a partner now looks in your bank too.
- **Set bonuses (WoW Forever):** some versions of set pieces weren't counted toward their set: the Dungeon Set 0.5 variants sold by Mokvar and Deliana, the item level 60-61 Tier 1 pieces, and some PvP cloth gloves. Their set bonuses now count in scores and tooltips.

## 🚀 v3.16.0

### 🐛 Fixes
- **Spell Power in Gains and Losses (WoW Forever):** the Spell Power on "of Healing" items was missing from the tooltip's Gains and Losses for damage casters. Swapping such a weapon for a staff with the same Spell Power showed it as a gain. The upgrade score was already right.
- **Off-spec upgrades:** item tooltips now say when an item is no upgrade for any off-spec you ticked. Before, there was no line at all, so it looked like the ticks did nothing.
- **Tooltip Sections:** the sample tooltip shows an off-spec line only once you tick a profile under Off-Specs, and tells you to do that first. Before, it always showed one. The sample also fits its card now: its right side was cut off, and it covered the Off-Specs boxes when you scrolled down.

### 🔧 Behind the scenes
- The addon's files are sorted into Core, Engine and UI folders, and notes that aren't part of the addon are no longer in the download. Nothing changes in game. Restart the game (not just /reload) once after updating.

## 🚀 v3.15.1

### 🐛 Fixes
- **Hit from set bonuses (WoW Forever):** hit from a set bonus was counted twice, so two Devilsaur pieces showed 4% hit instead of 2%. The hit cap was reached too early for anyone wearing such a set, and hit on other gear was valued too low.
- **Stat Logic descriptions:** Agility now says it gives Attack Power for Rogues, Hunters and Druids (in Cat Form), and Strength no longer mentions Block Value for them. The weights already counted this; only the text was wrong.

### 🔧 Mage (WoW Forever)
- Spell Impact shows the December 22 spell changes.
- Leveling weights are measured again on the December 22 spells and the new AoE talent orders. Arcane: Spirit and Mp5 are worth more from the mid 20s.
- Frost solo, PvP and dungeon leveling weights count the cooldown Ice Lance and Fire Blast share: in the 50s Crit is worth about a quarter less, and Hit a little less. For Frost AoE leveling, Stamina is worth more, mostly from the mid 30s to 55.
- Fire solo and PvP leveling weights follow the new Fire talent orders: Crit is worth more, mostly from 35 to 55.
- Arcane and Fire raid weights are measured again, Arcane with the new Arcane: Raid talents.

## 🚀 v3.15.0

### ✨ New
- **Spell Impact (WoW Forever):** the Live Spell Matrix always shows each spell's rank. The name was cut off before the rank, so ranks of the same spell looked alike. New **Short ranks** option in the Spell Impact tab (on by default): ranks are short (R4, R2 eff.) in the table and the tooltip, and each spell fits on one line with narrower number columns. With it off, each spell takes two lines: the full name and rank, then the numbers. `/sgj spells`

## 🚀 v3.14.0

### ✨ New
- **Tier 1 raid weights (WoW Forever):** level-60 raid weights now keep adjusting past pre-raid best in slot, up to Tier 1 (Onyxia, Hyjal Summit, Barrow Deeps), as your gear improves. `/sgj gearpoint` names the step you are at.
- **Bank Alt Mode** (Settings > Interface Options, saved per character): hides a bank character's own scores, upgrade arrows and loot alerts. Roster's upgrade lines for your other characters and the disenchant mark still show.

### 🔧 Raid Weights (WoW Forever)
- Every class's raid weights are measured again on the updated simulation and real raid gear, from a fresh level 60 through pre-raid to Tier 1. Biggest moves: Discipline Priest and Restoration Shaman mana stats, Fire Mage Intellect and Mp5, Arms Expertise and Hunter Crit.
- Pre-raid gear now includes Pix Xizzix's wares and the Dungeon Set 0.5 vendor pieces, so the raid weights count them from pre-raid up to Tier 1.

### 🔧 Leveling Weights (WoW Forever)
- Every class except Mage: the solo, dungeon and PvP leveling weights are measured again on updated leveling gear. Biggest moves: Stamina counts for less around level 10 for most melee, and for more on Rogues at 25-35 and Warlocks in the 50s. For Mage, only the dungeon weights change.
- Druid: the Bear dungeon weights no longer jump in the 30s, because Lacerate is only used where it helps.
- Shaman: the dungeon tank weights are steadier from one level to the next.
- Warlock: the Demonology and Destruction solo and PvP leveling weights now measure the wand, Crit and Hit in the model, as Affliction does. Their wand weight drops once Drain Life takes over in the mid 20s.
- Priest: the healer leveling weights value Spell Power the way the Druid and Shaman healer weights do (no more spike at level 20), and heal spells grow with your level as in the game data. Discipline raid weights are measured again with it.
- Priest: Mana Burn and Dispel Magic are in the duel model, and the Priest PvP leveling weights are measured again.
- Mage: the AoE solo and AoE PvP leveling weights are measured again, with corrected Mage health and more realistic leveling gear and pull sizes. Hit is worth more at most levels.
- Mage: the Frost, Fire and Arcane solo and PvP leveling weights are measured again on the corrected health. Stamina is worth more, and the wand counts for less in Frost and Fire.

### 🐛 Fixes
- Feral Cat and Bear raid weights corrected (the simulation under-counted their weapon damage).
- Defense no longer reads as 0 on clients where the game's Defense value comes back empty: Gear Judge reads it the way the Skills window does, and the Defense cap ring counts it on WoW Forever too.
- Stat Logic: Hp5, Melee Weapon DPS and other stats that had no description (off-hand and wand DPS, spell school damage, weapon skill, weapon speed, thorns and block effects) now show one.

## 🚀 v3.13.1

### 🔧 Leveling Weights (WoW Forever): December 15 class update
- Warrior: Mortal Strike's 150% weapon damage, Spearing Strike's 15 Rage and the new Enrage are in the models. The solo, dungeon and PvP leveling weights are measured again with the new Arms and Fury talent orders (Talents 1.5.2).
- Warrior: weapon speed on a two-hander without Mortal Strike is worth about half the Arms value from level 40 (was a third), and Spearing Strike, Bloodthrill and Improved Slam no longer add speed on top of weights that already count them.
- Paladin: Holy Shock and Oath of Light healing, Illumination's 70% refund, Infusion of Light and Light's Vigil are in the models. The healer leveling weights and the Holy raid weights (with the new Holy: Raid build) are measured again; Illumination's share of Crit and Intellect follows the 70%.
- Priest: Soul Warding, Penance healing and Power Infusion are in the models. The healer leveling weights are measured again with the new Discipline talent orders, and the Shadow and Smite leveling weights with them.
- Shaman: Riptide, Purification, Tidal Focus and Mana Tide Totem are in the models. The healer leveling weights are measured again, and Purification also counts its faster Healing Wave and Chain Heal.
- Level 60: the pre-raid weights of the Arms, Holy Paladin, Discipline Priest and Restoration Shaman raid builds are measured again for December 15. Discipline values Crit and Intellect less.

### 🔧 Spell Impact (WoW Forever)
- Numbers from the December 15 game data: Holy Shock and Penance heal for more, Riptide gets more from spell power, Mortal Strike hits for 150% weapon damage and Spearing Strike no longer costs Rage. Also the earlier hotfixes to Mend Pet, Health Funnel, Judgement of Fury, Eviscerate, Rupture, Garrote, Hemorrhage and Mutilate.

### 🐛 Fixes
- Shaman dungeon tank weights: Parry was worth far more than Dodge from level 50. It now matches Dodge.
- Paladin dungeon tank weights: Dodge and Parry in best gear are measured again.

## 🚀 v3.13.0

### ✨ New
- **Tooltip Sections** (Settings): switch each part of the item tooltip on or off: Judge's Score, Upgrade/Downgrade %, Item Score, Verdict Profile, off-spec and other-spec lines, set bonus warnings, Spell Impact, Roster's alt lines, Judge's Notes, projected enchants and gems, Gains/Losses, the Equipped tag and the safe-to-disenchant line. A sample tooltip beside the boxes changes as you tick them. Everything stays on until you untick it.

### 🔧 Changes
- **Show Other Spec on Tooltips** moved from Buff Assumptions to Tooltip Sections.

### 🔧 Leveling Weights (WoW Forever)
- Warlock: the December 11 hotfix is in the models (Drain Life ranks 1-5, Health Funnel +25%, Healthstones +25%). Every Warlock solo, dungeon and PvP leveling weight is measured again, with the new Affliction and Demonology solo and Destruction PvP builds. Talent builds: see Talents 1.5.1.
- Hunter: Mend Pet +25% (December 11). The solo, dungeon and PvP leveling weights are measured again.
- Mage: Ice Barrier ranks 1-3 absorb more (December 11). The solo, AoE, dungeon and PvP leveling weights are measured again.
- Bear Druid: the Bear solo and PvP leveling weights now use Dire Bear Form from level 40 and the December 7 Thick Hide; Stamina, Hp5, Spirit and Intellect moved, Armor and Defense did not.

### 🐛 Fixes
- **Scroll to Scale:** the mouse wheel now resizes the window anywhere on it, including the footer where the hint is. Before, it only worked over the title and tab row. Lists still scroll and the character model still zooms.

## 🚀 v3.12.0

### ✨ New
- **Home page.** A new first tab: your name, level and total score on top, and a card from every installed Sharpie's addon below it.
  - The top is a banner with your portrait in a class-colour ring, your class art and how many upgrades are in your bags.
  - **What's New** is now a card at the bottom of the Home page instead of a popup after each update. After an update, one line in chat points to it and the window opens on Home. /sgj whatsnew, the minimap menu and the Options page take you there.
  - Your total score counts up when it changes, the upgrades-in-your-bags line pulses gently, and items listed on the cards show their icon.
  - Each card has its own colour along the top, an icon by its title, and lights up when you hover it. XP, talent build and Leveling Guide progress show as bars.
  - **Your Gear:** your profile, total score and the biggest upgrades in your bags with their gain (hover for the item, Shift-click to link), and an **Equip Best Upgrade** button.
  - **Talent Builds** (Talents 1.5.0): your build, how far along you are, the next talent and points to spend, or a nudge to pick a build.
  - **Roadmap** (Roadmap 3.6.0): the biggest upgrade per slot from your last Calculate Roadmap, with where it comes from.
  - **XP Tracker** (XP Bar 1.3.0): XP, rested XP, XP per hour and time to level.
  - **Sharpie's Leveling Guide:** the chapter, your step, the time left and the next level goal, with buttons to show or hide the guide and open its options.
  - **Sharpie's Loot Tracker** (1.2.0): this session's time, value, gold per hour and best drop, with a button to open it and a Settings button that lists its settings commands in chat.
  - **Sharpie's Addons:** every addon in the suite with its version, or "Not installed".
  - The page updates every 5 seconds while it's open. Players who have opened the window before keep landing on the tab they used last.
- **Stat Logic: Why panel.** Click a stat to see where its weight comes from: the model's number for your level without your talents, what each of your talents adds or takes away, a hit cap you've reached (and what hit would be worth below it), and the rest. It also shows the weight at the next levels and what the stat is worth on the gear you wear.
- **Minimap button tooltip.** Hover the button for your profile, total score and how many upgrades are in your bags. With Talents 1.5.0 it also shows talent points to spend and the next talent; with XP Bar 1.3.0, the XP and time to your next level.
- **Score on Titan Panel and ElvUI.** The button is now a data source, so Titan Panel, Bazooka and ElvUI's LDB DataTexts show your total score and, with upgrades in your bags, a green arrow and how many.
- **Right-click menu.** Besides the pages, right-clicking the minimap button opens Zone Quests (with Roadmap), What's New, and Sharpie's Leveling Guide and Loot Tracker when they're installed.
- **Keybind to open the window** (Key Bindings > AddOns > Sharpie's Gear Judge), the same as `/sgj`.

### 🔧 Changes
- **The Receipt tab is now My Gear.** It no longer repeats the profile, score and bag upgrades the Home page shows, and gets things only it has:
  - **Caps and Key Stats:** your hit caps (and defense for tanks) as bars, the same numbers as Stat Logic's rings.
  - **Roadmap targets:** with the Roadmap installed and calculated, each slot shows the Roadmap's best item for it and how much it adds. Hover it for the item and where it drops, click it to open the Roadmap.
  - Missing enchants as an orange row that flashes their slots in orange. Slots have a thin edge in the item's quality colour, flat score badges, and a soft class-colour stage behind your character. Your total score stays on Home.
  - Stat Totals rows have a mark in each stat's colour.
  - **Home:** the Your Gear card shows missing enchants and has a **Details** button that opens My Gear.
- **Cleaner look.** The red buttons, checkboxes, dropdown boxes and scrollbars in every tab (plugins too) are now flat and use your class colour, like the Roadmap's buttons. Scrollbars are slim and hide when there is nothing to scroll.
  - The window is less see-through (nameplates no longer show through it), has a soft shadow and a faint glow behind the title, and fades in when it opens.
  - Tabs show an underline when you hover them.
  - Your class crest shows faintly at the bottom of the side columns on Weapon Thunderdome, My Gear and Settings.
  - **Settings > Classic Blizzard Buttons** keeps the game's own buttons instead (needs a /reload).
- Escape closes the Gear Judge window.
- The window's tabs keep one order whatever order the plugins load in: the Gear Judge pages, Spell Impact, Roadmap, Talents, Lab, Roster, XP, and Settings always last (it was in the middle).
- What's New only lists a plugin's changes if you have that plugin.

### 🐛 Fixes
- **Equip Best Upgrade** no longer picks a weapon you haven't trained yet (such as a gun before you learn Guns), which only gave a "required proficiency" error. The Home page's upgrade count now matches its Your Gear list.
- **Spell Impact, Compare an Item:** Clear now empties the box (it kept showing the last item you hovered), and the spell list no longer steps further right with each spell.
- **Moving the window:** it could jump a couple of inches to the side when you started dragging it, mostly after changing its size with the mouse wheel. It now stays under the mouse, and the mouse wheel resizes it from its top-left corner.
- Set bonuses that only improve healing (such as "Increases your chance of a critical hit with Prayer of Healing by 25%") counted as spell power for damage specs too. They now count as healing, so only healer profiles score them.
- "Fetching item data..." no longer shows on reagents, quest items and other things that aren't gear.
- With Baganator, bag arrows are redone after login once item texts have loaded, like the other bags.
- With Roster, its alt lines now go in with the Gear Judge's own lines, so Daylight UI's Rich tooltip card is laid out once instead of twice (it could flash).

### ⚡ Performance
- Bag arrows: looting, drinking or any bag change that doesn't change the gear you carry no longer re-scores every owned item for the off-spec arrows.
- Gear swaps no longer re-read every bag item's tooltip to check whether you can wear it. That's only checked again when you level up or learn something.
- Off-spec and other-spec checks score your saved gear for that spec once, not again for every bag item and tooltip.
- Tooltips look up Daylight UI's Rich card once instead of for every line.

## 🚀 v3.11.4

### 🔧 Hunter and Warlock (WoW Forever)
- December 8-10 hotfix: Hunter and Warlock pet auto attacks deal 17% less. Every Hunter and Warlock solo, dungeon and PvP leveling weight is measured again with the cut, and the raid weights for Beast Mastery, Marksmanship, Survival, Demonology and Affliction (raid damage 2-6% lower, stat values within 5%). Destruction is unchanged (the Imp only casts). Talent builds: see Talents 1.4.17.

### 🐛 Fixes (WoW Forever)
- Tier 1 sets: the December 10 4-piece bonuses count (+24 Attack Power on the physical sets, +14 spell power on the caster sets), and the Raiments of Conviction 5-piece reads Shadow Word: Death.
- Lesser Deflection (bracer and necklace) counts +5 Defense, as since the December 9 hotfix (was 2).

## 🚀 v3.11.3

### 🐛 Fixes (WoW Forever)
- The melee hit target at level 60 (and from 50 with Gear for Raiding) is now 8%, as the game's hit tooltip shows for raid bosses; it was 9%, the Classic number, so hit items kept showing as upgrades past the real cap. The dual-wield white-hit target moves with it (28% to 27%). Spell hit (17%) and the leveling targets were already right.

## 🚀 v3.11.2

### 🐛 Fixes
- Opening your bags could cause a brief stutter (since 3.11.0). Each bag item's off-spec arrow is now remembered until your gear, talents, level, settings or ticked Off-Specs change, and your other spec's talents are read once per bag redraw instead of once per item.

## 🚀 v3.11.1

### 🔧 Leveling Weights (WoW Forever)
- Druid, Paladin, Priest, Rogue and Shaman: the December 7 class tuning is in the models (Righteous Fury, Seal of Fury, Holy Shock, Mutilate, Hemorrhage, Rogue poisons and finishers, Dual Wield Specialization, Shadow Weaving, Improved Mind Flay, Call of Thunder, Maelstrom Weapon, Lightning Mastery, Natural Reaction, Thick Hide, Lacerate). Every solo, dungeon and PvP leveling weight for these classes is measured again, with the talent orders of Talents 1.4.16.
- Druid and Shaman healer leveling weights now value Spell Power the same way the healer dungeon weights value Healing.
- Rogue PvP leveling weights are measured on swords.

### 🔧 Raid and Farming Weights (WoW Forever)
- Druid, Paladin, Priest, Rogue and Shaman raid weights are measured again with the December 7 tuning. Elemental Shaman values Intellect much less and Spirit and Mp5 not at all: with Call of Thunder's cheaper Lightning Bolt, it no longer runs out of mana in a raid fight. Of the healers, only Holy Paladin moved. Their gear points moved with them.

### 🔧 Changed (WoW Forever)
- The Gear for Raiding setting's tooltip now explains it better: it only changes scores at levels 50-59, what it does when on, and what turning it off does.

### 🐛 Fixes
- WoW Forever Hunters: a ranged Beast Mastery Hunter whose talents matched the melee Beast Mastery dungeon build on shared filler (Ferocity, Intimidation, Bestial Swiftness) was scored with melee weights and labelled "Survival: Solo Leveling". A melee build now needs a talent the closest ranged build doesn't take. The melee leveling profiles are renamed Melee: Solo Leveling and Melee: Dungeon Leveling, since every Hunter tree has a melee build.
- WoW Forever: trinkets with "Reduces chance to be Dodged or Parried by X%" (the Undermine trinkets, such as the Adaptive Combat Assistant) now count it as Expertise (1.1% = 11 Expertise Rating). This wording was not read before, so the trinket scored as if the bonus were missing.
- Priests with Spiritual Guidance and Shamans with Nature's Blessing: the tooltip's Gains and Losses lines counted the talent's bonus twice in Healing. Only the shown stat lines were affected, not scores or arrows.

## 🚀 v3.11.0

### ✨ New
- Off-spec bag arrows: an item that is an upgrade for one of your ticked Off-Specs, or for your other spec with Dual Specialization, but not for your main profile gets a blue arrow in your bags and bank. It uses the same check as the tooltip's off-spec lines (each spec's own talents, against the best gear you own for it). The green arrow still wins, and the blue arrow takes the place of the red arrow and the disenchant mark. Works in every bag addon the arrows support. New setting: Off-Spec Upgrade Arrows (on).

### 🐛 Fixes
- Right after login, before your worn gear had loaded, an item could briefly show a huge upgrade (or a wrong arrow) because the worn gear counted as no stats. The tooltip, bag arrows, Equip Best Upgrade and the loot alert now wait for your gear to load, and scores taken too early are dropped.

## 🚀 v3.10.1

### 🔧 Leveling Weights (WoW Forever)
- Hunter: the December 4 hotfix is in the models: Arcane Shot about 30% weaker, Hunter's Mark 90 and Trueshot Aura 90 at top rank, Lone Wolf 15%, Volley on a 30 s cooldown, and Summon Hawk about 25% weaker with 4% of ranged attack power. Every Hunter solo, dungeon and PvP leveling weight is measured again, with the new talent orders of Talents 1.4.15. PvP leveling weights also use the Hunter leveling gear without caster items (picked again in 3.10.0).
- Hunter: Summon Hawk lowers Crit and Hit less than before on the solo and PvP leveling weights, and not at all at 35-40, where Arcane Shot now beats the Hawk.

### 🔧 Spell Impact and Buffs (WoW Forever)
- Hunter: Arcane Shot and Summon Hawk damage, and Trueshot Aura, use the December 4 hotfix values.

### 🔧 Raid and Farming Weights (WoW Forever)
- Hunter: raid weights are measured again with the December 4 hotfix, on the new Survival: Raid talents of Talents 1.4.15. Survival values Crit about 11% less; Beast Mastery and Marksmanship value weapon damage a little more. Their gear points moved with them.
- Raid tanks (Protection Warrior, Protection Paladin, Bear): Stamina counts at 15 health a point (December 1 hotfix), so the other tank stats are worth about 11% less next to it. Their gear points moved with them.
- Farming weights are measured again with the December 1 hotfix (Stamina 15 health a point, stronger food and drinks, outdoor mobs 20% harder) for the Frost AoE Mage, Protection Paladin, Shadow Priest, Demonology Warlock and Balance Druid: mana and health regen count less. The Mage, Priest and Druid farming gear sets are picked again.

### 📦 Item Data (WoW Forever)
- Tier 1 set bonuses updated for the December 4 hotfix: Battleplate and Battlegear of Glory, Manaflare Regalia, Wildstalker Armor, The Spiritcaller's Storm, Grovekeeper Rage and Grovekeeper Raiment. The Manaflare Regalia 5-piece bonus counts at full value.

### 🐛 Fixes
- Rings and trinkets that can't be worn together (Don Julio's Band and Don Rodrigo's Band now share one unique-equip slot in WoW Forever) are compared against each other, so the upgrade arrow and Equip Best Upgrade no longer suggest wearing both.

## 🚀 v3.10.0

### 🔧 Leveling Weights (WoW Forever)
- Dungeon leveling weights are measured again for every class with the December 1 hotfix (Stamina gives 15 health a point, stronger food and drinks; mobs in dungeons from level 50 hit 10% harder): damage dealers, healers and tanks. Priest's were done in 3.9.9.
- PvP leveling weights are measured again for every class with the hotfix, with the new PvP talent orders of Talents 1.4.14. Priest's were done in 3.9.9.
- Tanks: health on items counts as Stamina at 15 health a point in the Paladin and Shaman dungeon tank weights too (it was 10).

### 🐛 Fixed (WoW Forever)
- Hunter: Spell Power and Nature damage no longer count in any Hunter leveling weight. Hunters' Serpent Sting doesn't scale with Spell Power, so caster items (such as Swinetusk Shank, +39 Spell Power) showed as Hunter upgrades while Spell Impact showed every shot getting weaker. The Hunter leveling gear Gear Judge measures on is picked again without those caster items, and the solo and dungeon Hunter weights are measured again on it.

### ✨ New
- Bag upgrade arrows now show in **EllesmereUI** bags and bank (top-right corner of each item).
- **Spell Impact Only With Shift** (settings, under Show Spell Impact): the upgrade or downgrade verdict always shows, and the Spell Impact block only while you hold Shift.

## 🚀 v3.9.9

### 🔧 Leveling Weights (WoW Forever)
- The December 1 hotfix is in the models: Stamina gives 15 health a point above 20 (was 10), food, bandages and healing potions heal 25% more, drinks give 25% more mana, and outdoor mobs hit 20% harder. Every class's solo leveling weights are measured again. Most casters and healers value Stamina more, and Spirit and Mp5 a little less.
- Priest: the dungeon, dungeon healer and PvP leveling weights are measured again too. The other classes' dungeon and PvP weights follow in the next update.
- Warlock: Demonology and Destruction leveling weights now price Stamina and Spirit with the hotfix's food and drink.

### 🔧 Changed (WoW Forever)
- Health on items counts as Stamina at 15 health a point (it was 10), in every weight and in the PvP survival score.

## 🚀 v3.9.8

### 🐛 Fixed
- "of Healing" items on WoW Forever (such as Opulent Gloves of Healing, "+35 Healing, +12 Spell Power") give 35 healing and 12 spell damage: the game shows its spell damage stat as Spell Power on these. Gear Judge counted the 12 as healing too (47), so healers overrated every "of Healing" item. Damage values were already right.

## 🚀 v3.9.7

### 🐛 Fixed
- Items that list healing and spell damage separately ("Increases healing done by up to 94 and damage done by up to 31 for all magical spells and effects", such as Hand of Righteousness or Whitemane's Chapeau) counted their spell damage twice since 3.9.6 on WoW Forever, and their healing above the shared part too. Casters saw some upgrades as downgrades (and the reverse), and Spell Impact moved the wrong way. The game's own item stats now only add what the tooltip read missed. Thanks Jack for the report.

## 🚀 v3.9.6

### 🔧 Farming Profiles (WoW Forever)
- AoE farming (Frost: AoE Farming, Protection: AoE Farming, Balance: Hurricane Farming): no health or mana comes back while you gather a pack (it was counted as regen over the whole gather). A sit-down to eat and drink lasts as long as the longer of the two (the shorter one used to add part of its time). Protection and Hurricane weights move a little: Spirit counts less.
- Frost: AoE Farming is measured half on open-world mobs and half on packs with 1.8x their health (elites such as Hearthglen or Tyr's Hand, dungeon AoE packs: 5-6 Blizzards, about 5,500 mana a pull). Running out of mana with a pack on you counts as a likely death, with a growing penalty past a 1% chance (no pull above 10%). Intellect and Mp5 lead, Spirit stays below Intellect and Hp5 counts less. Its gear set is mostly the Magister's set with Argent Crusader.

### 🔧 Leveling Weights (WoW Forever)
- Frost: AoE Leveling and Frost: AoE PvP Leveling are measured again with the same AoE fixes: Ice Armor on AoE pulls (not Mage Armor), no regen while gathering, Hp5 counted once, and running out of mana mid-pull as a death risk instead of a wand finish. Intellect counts more from level 30, Stamina and Hp5 less. The other Mage leveling weights (Frost, Fire, Arcane, Dungeon) and every talent order stay the same.

### 🐛 Fixed
- Damage-only spell items on WoW Forever (such as Seascale Bracers, "Increases damage done by magical spells and effects by up to 10") were read as Spell Power and counted as Healing for healers. Damage-only wordings now map to Spell Damage (never folded into Healing), while "damage and healing" and Spell Power lines still count as Healing.
- Gear could drop to a 0 score when a large raw stat like Armor had a tiny positive weight (under 0.02, such as at levels 50-59 with Gear for Raiding on as Armor fades toward 0, or on Demonology: AoE Farming). The old useless-stat ratio cutoff is removed so items keep their real score.
- Spell Penetration worded in the singular ("Your spells pierce 3 Magical Resistance.") now counts; only the plural was read.

## 🚀 v3.9.5

### 🔧 Farming Profiles (WoW Forever)
- Redone with a new farm model: Frost: AoE Farming, Protection: AoE Farming, Shadow: Multi-DoT Farming, Demonology: AoE Farming and Balance: Hurricane Farming. A death now costs a long corpse run, so pulls stay under a 4% wipe chance (risky pulls were scored as a small cost); Shadow Priests and Warlocks farm in chains of 2-3 mobs; the Druid heals with Healing Touch and drinks between pulls; Frost Mages get Fingers of Frost from Blizzard; Paladins can use Seal of Light. Each build's weights are measured on the gear set it farms best with.
  - Frost Mage: Mp5 and Spirit lead (Hp5 was the top stat by mistake: gear Hp5 counted as extra health against dying).
  - Hurricane Druid: Stamina leads. Shadow Priest: Stamina has a floor (Vampiric Embrace keeps 3-mob chains safe in the model).
- Protection: AoE Farming scores item procs: thorns ("when struck" damage), damage when you block, Force Reactive Disk and Skullflame Shield's AoE, health when struck (Demon Forged Breastplate, Skullflame Shield, Uther's Strength) and shield spikes. Values are the client's where the tooltip differs (Vile Protector, Unearthed Barrier; Girdle of Extracted Answers and Bandsaw Wristbands have a 5 second cooldown). Other profiles score thorns as before.
- Removed: the Warrior Protection: AoE Farming and Arms: Two-Hander AoE Farming, Paladin Retribution: AoE Farming, and Shaman Elemental: AoE Farming and Tank: AoE Farming profiles. A saved choice or an alt's profile with one of them now scores with Protection: Raid, Arms: Raid, Retribution: Raid, Elemental: Raid or Enhancement: Raid. The five farming profiles above are the ones that stay.
- A Shaman shield-tank build at 60 is no longer detected as Tank: AoE Farming; it scores as Enhancement: Raid.

### 🐛 Fixed
- AllClassPlan conflict (GitHub issue 27): AllClassPlan's "Upgrade check in tooltips" adds lines such as "Spell power: -4 vs equipped" and "Worse overall (all stats weighted): -3.7" to every item tooltip, Gear Judge's hidden scan tooltip too, where they read as the item's own stats (Robe of the Keeper, +4 Stamina, scored as a big upgrade with spell crit). The conflict check now offers to turn that option off, as it does for Pawn, RestedXP and Zygor.
- Talent detection (WoW Forever) reads talents by the current client's spell IDs again (client 71139): Mutilate and Venom had new IDs, so on a client whose talent names differ from Gear Judge's translations a Mutilate Rogue wasn't recognized. Talents removed in the November reworks are dropped from the list.
- With a fishing pole in your main hand, every weapon in your bags looked like a big upgrade, so Equip Best Upgrade or a loot alert could put your weapon back on mid-fishing. While a fishing pole is equipped, weapons and off-hands aren't judged: no score, no bag arrow, nothing to equip; the tooltip says so.

## 🚀 v3.9.4

### 🔧 Level-60 Raid Weights (WoW Forever)
- Every raid profile (all 29: each DPS spec, tank and healer) is measured again on its new raid build, with the current simulator and a pre-raid gear pool that includes the 4 new level-60 dungeons. Expertise and weapon skill now come from the simulator.
- At 60 the weights slide with your gear: from a fresh level 60 (the level-59 best leveling kit) to pre-raid best in slot. They were the pre-raid weights sliding toward Tier 1; Tier 1 comes back once it is measured. `/sgj gearpoint` shows where your gear sits.
- Healer weights follow Forever's Spirit regen: a level-60 healer runs short of mana, so Intellect, Spirit and Mp5 count about twice as much. Restoration Druid heal crit counts (HoTs can crit).
- Warrior DPS: Expertise counts well below Hit, since each dodge it removes is also an Overpower lost.

### 🔧 Leveling Weights 50-59 (WoW Forever)
- Leveling weights now move toward your level-60 weights while you play instead of being built into the leveling weights. With Gear for Raiding on (and PvP off), solo and dungeon weights slide toward the matching level-60 raid weights from 50 (90% at 59), as before; with it off they stay pure leveling weights through 59. Hunter melee, Mage AoE and Shaman tank weights no longer slide toward a farming or other-role profile.
- PvP leveling weights now slide toward the matching level-60 PvP weights from 50 while PvP weights are on: Feral, Balance and Restoration Druid, Hunter, Frost Mage, Retribution and Holy Paladin, Shadow Priest, Rogue (by Hemorrhage or Cold Blood, else Combat), Elemental Shaman, Demonology and Destruction Warlock, Arms Warrior (the other PvP builds have no level-60 PvP weights for their role and stay pure). Dungeon Bear weights now slide toward the Bear raid weights too.
- Talent adjustments fade by the same share, and keep full strength when nothing slides.
- The Gear for Raiding tooltip says so.

### 🔧 Paladin Weights (WoW Forever)
- Holy dungeon leveling weights count heal crit as Spell Crit, so Illumination and Healing Light now adjust it (they only change Spell Crit, which these weights lacked).

### 🔧 Paladin Weights (WoW Forever, November 25 hotfix)
- Holy dungeon leveling weights: Oath of Light lasts 60 minutes (was 5), so its recast no longer costs mana every 5 minutes. Mana stats count 1-2% less (Holy: Dungeon Leveling levels about 0.8% faster in the model; its talent order stays the best).

### 🐛 Fixed (Enchanters)
- Bind on Equip gear that is already bound to you (worn once, or crafted bound) now gets the disenchant mark in your bags and the "Safe to disenchant" tooltip line; it used to keep the red arrow while "Include Bind on Equip Gear" was off. Unbound Bind on Equip gear still needs that option.

### 🐛 Fixed
- A character whose logins all came while the game gave no realm name was saved under realm "Local", and its settings (tracked specs, spec gear, bank gear, talents) would look lost once the realm name came back. It now takes the realm name from another of your characters on the same realm, and data saved under "Local" moves to the real realm.
- Defense on gear showed as a percent in the tooltip's Losses list ("Defense (5.00%)" on a +5 Defense shield); it is skill points.
- Stats of 1,000 or more scored 0 (a player's Putridus Wall, 1,739 Armor): the tooltip groups thousands with the language's separator ("1,739", "1.739", "1 739"), and the parser read only the first digit. The separator is now dropped between a digit and the last three digits of a number, so decimals like "Speed 2,60" stay as they are.

## 🚀 v3.9.3

### 🔧 Mage Weights (WoW Forever)
- AoE leveling weights (solo and PvP) are measured again on the reworked Frost AoE model and the new Frost: AoE talent orders: Permafrost's slow by rank, Frost Nova and Blink timed per cooldown, Ice Barrier in full, Cone of Cold as a choice with its mana, Ice Block against deaths, and lower-level mobs while that levels faster.
- Hp5 on those weights is capped at Spell Power's value and never above Stamina (it reached 70 at level 34, from eating back between the pre-40 pulls).

## 🚀 v3.9.2

### 🔧 Druid Weights (WoW Forever, November 25 hotfix)
- Balance and Restoration leveling weights (solo, dungeon and PvP) are measured again with the new talents: Starlight Wrath, Moon and Stars, Improved Starfire's stun, Eclipse's Wrath crit and Moonkin Form's +10% Arcane and Nature damage. Hurricane gains from Genesis.
- Gear Judge reads the renamed talents (same spells) and no longer counts Moonfury.

### 🔧 Hunter Weights (WoW Forever, November 25 hotfix)
- Dungeon leveling weights (shooting and melee) are measured again with Summon Hawk's +5% crit and the reordered Beast Mastery: Dungeon Leveling build.
- Shooting leveling weights (solo and PvP) with Summon Hawk: Crit and Hit count less (x0.84-0.93 and x0.70-0.88 by level), since the hawks' damage doesn't use them. The model now uses the Hawk at most levels (it used to keep Arcane Shot in that cooldown); the dungeon weights already include it.

### 🐛 Fixed (Enchants)
- Projected Enchant names the recipe for the item's own slot. One enchant can come from several recipes (+4 Stamina: Enchant Chest - Stamina, Enchant Bracer - Lesser Stamina, Enchant Boots - Lesser Stamina), and bracers and boots showed the chest recipe, with "learned" checked against it.
- The level a suggested enchant needs and the "suggest only enchants I can make" option use the slot's own recipe too.
- Recipe tooltips show only the slots that recipe enchants, and the Bracer and Boots versions of a shared enchant now show their values.
- Enchants the list was missing are back (boots: Minor Stamina, Minor Agility, Lesser Agility, +5 Agility; chest: Minor Intellect; off-hand: Greater Spirit, Lesser Strength).
- "Safe to disenchant" no longer shows on items you're wearing.

## 🚀 v3.9.1

### 🔧 PvP Leveling Weights (WoW Forever)
- Every class's PvP leveling weights are measured again from its new PvP leveling build, on quest gear and on best gear, and stay pure PvP weights up to 59 (they no longer slide toward the level-60 profile from 50).
- With PvP weights on, your talents keep their full effect on the weights at 51-59 (before, it faded out from 50 toward the level-60 profile).

### ✨ Daylight UI Rich tooltips
- Spell Impact and Roster section titles are drawn boxed, like the card's tags. If a Daylight UI update changes what this uses, they fall back to plain titles.

### 🐛 Fixed (Enchanters)
- Soulbound gear an alt could use is marked safe to disenchant: alts only count for items that can still be sent to them (a soulbound Tear of Grief stayed unmarked).
- The disenchant mark in your bags is as big as the arrows, with a black frame, so it's easier to see on the item's icon.
- Tooltips of items marked safe to disenchant no longer flash with Daylight UI's Rich tooltips: the line is drawn with Gear Judge's own lines, in one pass.

### 🔧 Changed
- The Protocol tab is now called Settings, in every language.

### 🐛 Fixed (RestedXP)
- The offer to turn off RestedXP's Item Upgrade tips shows again. It looked the character up by name and realm, and missed it when the game reported an empty realm name (WoW Forever) or the RestedXP profile had no saved changes.

### 🐛 Fixed (Gear for PvP, WoW Forever)
- Gear for PvP, or a PvP build picked in Talents, no longer puts PvP weights on your PvE off-specs (dungeon, raid, solo leveling). An off-spec gets them only when it is a PvP profile itself.
- Tank profiles with little Attack Power and no spell power now get the PvP adjustments; they were skipped.
- Your other spec's hand-picked PvP profile now also uses the PvP hit targets.
- The Gear for PvP tooltip says 4% spell hit, the target it uses (it said 3%).

## 🚀 v3.9.0

### ✨ Enchanters (WoW Forever)
- Enchanting recipe tooltips show what the enchant is worth on the item you wear in that slot, against the enchant on it now, plus your off-specs and your alts (with Roster). Option: Enchant Recipe Values.
- In Daylight UI's profession window, the best Enchanting recipe for each of your slots gets the green arrow.
- Projected Enchant says "(you know this)" or "(not learned)" for enchanters. New option, Enchanters: Only Enchants I Can Make, projects only recipes this character has learned (read when you open the Enchanting window).
- Safe to disenchant: in your bags, gear that is no upgrade for you, your off-specs or your alts gets a disenchant mark instead of the red arrow, and a line in its tooltip. Only for characters with Enchanting; Bind on Equip gear is left out unless you turn it on.


### 🔧 Enchant and Set Data (WoW Forever)
- Enchants and set bonuses are read again from the current game client (build 1.60.1.71091).
- Minor Stats (chest) gives +1 to every stat; it was counted as +2.
- New enchant suggestions: Lesser Spirit (+4, bracers and boots) and Lesser Intellect (+3, bracers).
- Enchants that share a name show their stats, e.g. Lesser Spirit (+5 Spirit).
- The 9 Tier 1 sets (Arcanist, Felheart, Prophecy, Nightslayer, Cenarion, Earthfury, Giantstalker, Lawbringer, Might) count their set bonuses.
- Set bonus estimates for the item level 65 sets are updated now that their item level is known.

### 🐛 Fixed (French client)
- Bonus armor ("+100 d'armure") is counted; it scored nothing (GitHub issue 24, thanks guisrno-fr).
- "Équiper :" lines are read as well as "Équipé :", and Defense with a plus sign ("Défense augmentée de +3") is counted (issue 25).
- "Augmente vos chances de coup critique de 1%", the spell version, and "+5 régénération de mana toutes les 5 s" are counted (issue 26).
- Weapon skill with a plus sign ("Dagues augmentées de +4"), "+X régénération de vie toutes les 5 s", and dodge, parry and block chance written the other way round ("Augmente de 1% vos chances de parer") are counted.

## 🚀 v3.8.1

### 🔧 Solo Leveling Weights (WoW Forever)
- Solo leveling weights are rebuilt for Warrior, Hunter, Mage, Warlock, Priest, Paladin and Druid, for the new solo builds (Talents 1.4.6) and the model fixes behind them:
  - Frost AoE Mage: Intellect, Spirit and Mp5 count for much more and Hp5 for almost nothing, now that pulls are sized to what you survive; Stamina counts for no more than Intellect.
  - Hunter: ranged weapon DPS is measured on the leveling model and counts for about half what it did.
  - Two-hander Warrior: weapon speed counts for less from 40.
  - Affliction Warlock: Spirit counts for about a quarter more.
  - Balance and Restoration Druid: Intellect and spell crit count for about a tenth more.

## 🚀 v3.8.0

### ✨ Daylight UI Rich Tooltips
- With Daylight UI's Rich tooltips, Gear Judge's lines draw as the card's own rows: the Upgrade / Downgrade verdict is a colored tag in the card's header, and what the score is worn with gets a line of its own.
- Spell Impact gets its own section on the card, each spell's full name on a line with its numbers under it (they were cut to "Lightnin...").
- The game's tooltip and Daylight UI's Simple look show the lines as before.

### 🔧 Retribution Dungeon Weights (WoW Forever)
- Retribution dungeon weights are rebuilt for the new Retribution dungeon build (Talents 1.4.5): Mp5 and Spirit count for more now that mana matters over a run of pulls, and Spell Power for about a fifth more; crit and hit a little less.
- Warlock, Shadow Priest, Balance and Enhancement dungeon weights are rebuilt for the new dungeon builds (Talents 1.4.5):
  - Warlock: Spirit counts for about a third less from 25, Intellect a little less.
  - Shadow: Spirit counts for more at 20-30, and for nothing from 45 (mana stops running out once you have Shadowform).
  - Balance: spell crit about doubles from 40, Spirit counts for more in the 20s and 30s and less from 39.
  - Enhancement: hit counts for about twice as much from 50.
- Hunter dungeon weights are rebuilt for the new Hunter dungeon builds: crit counts for 10-20% less from 40, Intellect for about twice as much at 40-50, and Spirit for more in the 20s and 30s and less in the 40s.
- Feral Cat dungeon weights are rebuilt for the new Cat dungeon build: hit counts for 20-70% more and weapon DPS for about a fifth more, now that Rip and Rake stop ticking when a trash mob dies.

### 🐛 Fixed
- With a Talents build picked, the profile name shows that build (a Marksmanship build said "Beast Mastery: Solo Leveling", whose leveling weights it shares).

## 🚀 v3.7.0

### ✨ Spell Impact: Add Your Own Spells (WoW Forever)
- New Add Spell button in the Spell Impact tab (`/sgj spells`): pick any other damage or healing spell you know, such as Blizzard, Cone of Cold, Fire Blast, Rend or Prayer of Healing. Added spells show in the spell list and in tooltips, and don't count against the tooltip row limit.
- Ground spells (Blizzard, Consecration, Hurricane, Rain of Fire, Volley) and Tranquility are worked out too; with Count extra targets on, ground spells count 3 mobs.

### 🔧 Dungeon Tank Weights (WoW Forever)
- Protection Warrior, Protection Paladin, Bear and Shaman tank dungeon weights are rebuilt for the new tank builds (Talents 1.4.4), on the tank model checked against dungeon logs.
- Block value counts for less (about half for Warrior and Paladin). Bear Dodge and Defense count for more.
- Paladin: Stamina is lower at 20-30 and higher from about 50; Intellect is lower.
- Shaman: Intellect now rates above Stamina at 30. The weights still hold level 30's after 30.

### 🐛 Fixes
- Spell Impact's Rows choice is saved per character. It was shared by the whole account, so a Paladin's "melee" showed on a Mage as an untranslated "Rows: melee".
- WoW Forever: the game can now give no realm name for a whole login (a change against layer hopping). Per-character settings, saved bank gear and tracked specs would have looked reset. Each character now keeps the realm it was last seen on.

## 🚀 v3.6.1

### 🔧 Dungeon Healer Weights (WoW Forever)
- Holy Paladin, Priest, Restoration Druid and Restoration Shaman dungeon healer weights are rebuilt on the new healer model, measured on gear a dungeon healer would wear (they used to share the solo healer's gear).
- Stamina and Armor now come from how often dungeon healers really take damage (rarely, in the logs), so they count for much less; dodge, parry, Agility and damage stats never rate above Stamina.
- From level 48 the weights follow the model instead of holding level 48's (spell crit counts for more at 59).

## 🚀 v3.6.0

### ✨ Spell Impact Tab (WoW Forever)
- Spell Impact has its own tab in the Gear Judge window: open it with `/sgj spells` or the Spell Impact Options button under Tooltip Visuals.
- Live Spell Matrix: every main spell you know with your current gear, per cast, per second and per mana. Tick a spell to show it in tooltips.
- Compare an item: drag one in, shift-click a link, or leave the box empty to follow the last item you hovered.
- New options: which rows (from profile, spells, heals, melee), how many tooltip rows (1-6), target level (your level to boss), the most mana-efficient heal rank, extra targets for Chain Lightning, Chain Heal, Multi-Shot, Swipe and Holy Wrath, and spell rank on or off.

### 🔧 Mage PvP Weights (WoW Forever)
- With PvP weights on, Frost, Arcane and Fire PvP leveling weights follow the solo weights again: Stamina moved by up to about a quarter (up for Frost and Fire, down for Arcane), the rest under 5%.
- The new Frost and Arcane AoE PvP builds (Talents 1.4.2) use the AoE leveling weights, which value Stamina, Intellect and Spirit much more.

### 🔧 Warlock PvP Weights (WoW Forever)
- With PvP weights on, Affliction PvP leveling weights follow the solo weights again: in the 40s Stamina is down and spell crit, hit and Mp5 are up, all under 10%. Demonology and Destruction did not change.

## 🚀 v3.5.0

### ✨ Spell Impact (WoW Forever)
- New tooltip block, on by default (turn it off with Show Spell Impact under Tooltip Visuals): your main spells at the highest rank you know, now vs. with the item.
- Casters: damage per second and per mana; healer profiles: healing per second and per mana. Melee: auto-attack damage per second (Hunters: Auto Shot) and damage per use of the main abilities, including Holy Strike for Retribution and Protection, Stormstrike for Enhancement, and Claw, Rake and Ferocious Bite (Maul and Swipe in Bear Form) for Feral.
- Now in yellow, with the item in green (better) or red (worse). Against a mob of your level, before talents; mana cost and cast time come from the game.
- Spell values are read from the Forever client tables with the live hotfixes.

### 🔧 Druid PvP Weights (WoW Forever)
- With PvP weights on, Feral Druid PvP leveling uses Cat weights, as the build now fights in Cat Form (Talents 1.4.1): Agility counts about twice as much and Armor much less than the Bear weights it had.
- Bear, Balance and Restoration PvP weights follow the solo weights again: Stamina and Spirit moved up to about 20%, the rest under 10%.

## 🚀 SharpiesGearJudge:Collection (v3.4.0 - v3.4.7)

### ✨ Features
- **Equip Best Upgrade**: a keybind and /sgj equip put on the biggest upgrade in your bags, one item per press, out of combat only; works in macros.
- **Expertise** counts properly on WoW Forever: 10 rating means 1% fewer dodges and parries, with a cap like hit.

### 🔧 Weights (WoW Forever)
- Every class's leveling weights measured on real leveling gear (quest rewards, and quest plus dungeon gear) with its own blessings and buffs, rebuilt with the Spirit regen fix (five-second rule): casters and healers value Spirit less, Warriors and Rogues more.
- Solo, dungeon, PvP, farming and raid weights are kept apart, so a change to one never moves another.
- Dungeon weights use damage taken from live dungeon logs; every tank is measured in its own tank gear, and healer weights follow the healing a pull really needs. Fury dual wield, Rogue swords, Bear and the Shaman tank got their own dungeon weights.
- Class models followed the November hotfixes: Judgement as a ranged attack (Judgement of Command melee again), Windfury Totem from Stormstrike, Cat and Bear hitting with the held weapon, Firestone and Spellstone, Warrior and Priest PvP leveling back on their solo weights.

### 🐛 Fixed
- "Equip:" lines on German, French, Spanish, Portuguese, Russian, Korean and Chinese clients read nothing or the wrong stat; every Forever item was checked in all 8 languages.
- Parry Rating uses Forever's 15 per 1%; percent hit and crit lines count in full; Shockadin no longer counts Spell Power's healing twice.
- Tooltip Gains and Losses list weapon DPS for every spec; the breakdown window matches the tooltip for Hunter melee weapons; French Compact Equip Text shows school damage (thanks DevForlaxos, issue 23).
- An "addon forbidden" error with the controller UI when turning in quests.

## 🚀 SharpiesGearJudge:Collection (v3.3.0 - v3.3.3)

### ✨ Features
- The window reopens on the page you used last, and right-clicking the minimap button jumps to any page.
- Roadmap 3.3.0: an optional QuestieDB companion shows which rewards need earlier quests or reputation.
- The stat weights are under CC BY 4.0 (free to use in other addons with credit); the code stays MIT.

### 🔧 Weights (WoW Forever)
- Paladin, Enhancement, Discipline and Druid weights followed the new talent orders; Hunter, Mage, Druid, Warlock and Shaman followed the November 9-10 hotfixes.

### 🐛 Fixed
- Spell power on a late-loading Equip: line counting as nothing; negative item stats ignored; tooltip lines blinking at the auction house; Mutilate and Venom builds read as the wrong build.

## 🚀 SharpiesGearJudge:Collection (v3.2.6 - v3.2.14)

### ✨ Features
- **Loot Upgrade Alerts**: an upgrade you loot or get as a reward pops a small alert; click to equip.
- **Off-Specs**: tick the profiles a character also plays and tooltips show an upgrade line for each; Dual Specialization works on Season of Discovery and TBC Anniversary.
- **Gear-aware weights**: leveling in quest rewards vs best gear (WoW Forever) and raid tiers at 60 (WoW Forever and Classic Era); /sgj gearpoint shows where you are.
- New look in your class color; bag arrows on by default and matching the tooltip's hit, Defense and set bonus logic.
- DaylightUI: upgrade arrows in its bags, bank, NPC quest rewards and profession window (WoW Forever).
- Your profile comes from the shipped build closest to your talents, no Talents plugin needed (WoW Forever).

### 🔧 Weights (WoW Forever)
- Every class rebuilt on Blizzard's launch notes and the new Talents builds; from 50 leveling blends into your level-60 profile.
- Resting re-measured the way Forever works (fixed food and drink, 0.25 mana a second per Spirit); spell values checked rank by rank against the game files.
- Model updates: pet attacks use your Hit, Deadly Poison grows with Attack Power, Rip counts only ticks that land, Hammer of the Righteous at 40, Unbridled Wrath on specials, the 2-second Chain Lightning, Hyjal flasks.

### 🐛 Fixed
- Healing, spell power and Mp5 missed after login; quest rewards losing Equip: stats; arrows in the bank (default and ElvUI); a mouse-wheel error over the character model; data folders moved (restart the game after that update).

## 🚀 SharpiesGearJudge:Collection (v3.2.0 - v3.2.5)

### ✨ Features
- **Gear for PvP** option (WoW Forever): scores gear for fighting players at every level, with rebuilt and new PvP profiles.
- Ready for Dual Specialization: PvP setting, profile and gear kept per spec, with upgrade lines for your other spec.
- Gear is judged without buffs; Assume Raid Buffed and Assume World Buffed work on Classic Era and WoW Forever.
- New Item Score line; damage procs scored as an Attack Power estimate; bonuses vs one creature type count by how common those mobs are.
- Item sets, procs, trinkets and enchant lists rebuilt from each game's own client; new Shield Tanks: No Two-Handers option.
- Fully translated into every WoW Forever language, including new Korean, Traditional Chinese and Latin American Spanish.
- Bigger main window (900x700) with redesigned Receipt, settings, Stat Logic and Weapon Thunderdome tabs.

### 🔧 Weights (WoW Forever)
- Leveling weights use every ability's cooldown, duration, cast time and cost from the client; dungeon weights rebuilt from 63 beta dungeon runs; raid profiles re-simulated.
- Weapon racials removed to match the October 15 beta patch; Feral values weapon DPS in forms.

### 🐛 Fixed
- Era weapon DPS counting for nothing, healers counting Spell Power twice, many Era and TBC weight gaps, tooltip reading of Mp5, Dodge, Parry, Block and feral Attack Power, a login error from locked buffs (thanks dasper), and talent weights on non-English clients.

## 🚀 SharpiesGearJudge:Collection (v3.1.0 - v3.1.2)

### ✨ Features
- Profiles carry the Talents plugin's build names (such as "Arms: Raid"); Gear Judge can take its role and level-60 profile from a build chosen in Talents.
- New Dungeon Leveling profiles for most classes, plus Beast Mastery: Raid, Arcane: Raid and AoE or multi-DoT farming profiles.
- Forever hit and tank caps follow your level (new Gear for Raiding option); /sgj hitcheck shows your hit and targets.
- New: an options page in the game's AddOns settings, a What's New window, upgrade arrows in profession windows, and GudaBags support.

### 🔧 Weights (WoW Forever)
- Leveling weights for all 28 specs rebuilt level by level from 10 to 59, with about 80 talent hooks; level-60 weights from each build's own talents (wowsims Forever for DPS and tanks, a healing model with downranking for healers).
- All Forever librams, idols and totems score for the specs that use them.

### 🐛 Fixed
- Level-60 spec detection follows your main tree; hybrids no longer switch to healer or caster weights while leveling; relics counted twice or never; hit caps, weapon speed and tank weapon scoring.

## 🚀 SharpiesGearJudge:Collection (v3.0.0 - v3.0.18)

### ✨ Features
- **WoW Forever support**: runs on the modern engine with its own data and profiles, so Era and TBC stay untouched.
- Spec profiles from level 11 from your tier 1-3 talents, with weights changing smoothly level by level; tank and healer leveling profiles with role detection.
- Group loot rolls show a recommended roll and the upgrade percentage; empty slots show (New).
- Bag arrows work in Blizzard bags, the combined backpack, Bagnon 10+ and Baganator; the minimap button works with button collectors and square minimaps.
- XP plugin shows where rested XP ends; /sgjscalar works out Forever combat rating conversions from your gear.

### 🔧 Weights (WoW Forever)
- All 9 classes re-weighted after BlizzCon 2026 and audited against the talent changes; hit and crit count across physical and spell for hybrids; Forever ratings convert at Forever's flat rates.

### 🐛 Fixed
- Many beta client crashes (item hover, loot, combat "secret number" values, removed talent functions, corrupted settings) and hidden healing score for non-healers.

## 🚀 SharpiesGearJudge:Collection (v2.2.8 - v2.6.5)

### 🛠️ Core Engine & Performance
- **Initialization Overhaul**: Moved to a "Pending Module" registration system. The addon now uses PLAYER_LOGIN and ForceInit to detect class modules, wiring up profiles only when needed to save memory.
- **Micro-Optimizations**: Extensive localization of Lua and WoW APIs across all files to reduce global lookups.
- **Update Throttling**: Replaced old OnUpdate logic with a C_Timer based debounce system to handle UI refreshes efficiently during bag/event changes.

### 🔍 Parser & Data Accuracy
- **Parse.lua Overhaul**: Expanded TermMap and EquipPatterns to support Era/TBC phrasings. Improved right-side tooltip scanning to fix missing weapon speed/damage data.
- **Pawn Integration**: Added a robust Pawn v1 string parser, allowing users to import external weight scales directly into the addon's DB.

### ⚖️ Evaluator & Mechanics
- **Dynamic Caps**: Added talent and racial detection to dynamically adjust hit, expertise, and defense caps for the UI rings.
- **Set Bonus Logic**: Rewrote the item set system to use a fast itemID->setID lookup. The evaluator now accurately calculates set bonus gains or breaks when comparing gear.

### 📺 UI & User Experience
- **Multi-Spec Tracking**: Introduced the ability to track secondary profiles simultaneously, showing upgrade deltas for off-specs in the item tooltips.
- **Quest Overlays**: Added QUEST_COMPLETE handling to visually mark the best upgrade choice among quest rewards.
- **Tooltip Improvements**: Added a "Shift Key Only" toggle, fixed minimap anchoring/draggability, and refined the score breakdown to include proc contributions.
