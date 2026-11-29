# Sharpie's Gear Judge - Version History

## 🚀 v3.9.5

### 🔧 Farming Profiles (WoW Forever)
- Redone with a new farm model: Frost: AoE Farming, Protection: AoE Farming, Shadow: Multi-DoT Farming, Demonology: AoE Farming and Balance: Hurricane Farming. A death now costs a long corpse run, so pulls stay under a 4% wipe chance (risky pulls were scored as a small cost); Shadow Priests and Warlocks farm in chains of 2-3 mobs; the Druid heals with Healing Touch and drinks between pulls; Frost Mages get Fingers of Frost from Blizzard; Paladins can use Seal of Light. Each build's weights are measured on the gear set it farms best with.
  - Frost Mage: Mp5 and Spirit lead (Hp5 was the top stat by mistake: gear Hp5 counted as extra health against dying).
  - Hurricane Druid: Stamina leads. Shadow Priest: Stamina has a floor (Vampiric Embrace keeps 3-mob chains safe in the model).
- Protection: AoE Farming scores item procs: thorns ("when struck" damage), damage when you block, Force Reactive Disk and Skullflame Shield's AoE, health when struck (Demon Forged Breastplate, Skullflame Shield, Uther's Strength) and shield spikes. Values are the client's where the tooltip differs (Vile Protector, Unearthed Barrier; Girdle of Extracted Answers and Bandsaw Wristbands have a 5 second cooldown). Other profiles score thorns as before.
- Removed: the Warrior Protection: AoE Farming and Arms: Two-Hander AoE Farming, Paladin Retribution: AoE Farming, and Shaman Elemental: AoE Farming and Tank: AoE Farming profiles. A saved choice or an alt's profile with one of them now scores with Protection: Raid, Arms: Raid, Retribution: Raid, Elemental: Raid or Enhancement: Raid. The Mage, Paladin Protection, Priest, Warlock and Druid farming profiles stay and are being redone.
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

## 🚀 v3.4.7

### 🔧 Warrior PvP Weights (WoW Forever)
- With PvP weights on, Warrior leveling weights follow the solo weights again, now with Expertise (Talents 1.4.0 PvP builds are close to the solo builds). They had been copies of the 11-17 solo rows: Stamina and Spirit in quest gear were up to half too high around 40-45, and Expertise counted for nothing.

### 🔧 Priest PvP Weights (WoW Forever)
- With PvP weights on, Priest leveling weights follow the solo weights again (Talents 1.4.0 PvP builds are close to the solo builds). Wand DPS counts about a quarter less; the other stats moved up to about 14%.

## 🚀 v3.4.6

### 🔧 Dungeon Healer Weights (WoW Forever)
- Druid and Shaman Restoration dungeon weights follow their new talent orders (Talents 1.3.8). Druid healers value spell crit up to a quarter less around 40 and Spirit and MP5 a little less at 40-45; Shaman healers value MP5, Spirit and Intellect 5-15% less at 20-30. Warlock dungeon weights moved under 2%.

### 🐛 Fixes
- The score breakdown window (click an item) showed weapon DPS at the profile's main Weapon DPS weight, so a Hunter's melee weapon got the ranged weight (13.88 instead of 2.08). Each line now comes from the scoring engine, as on the tooltip, which was already right.
- French: Compact Equip Text turned "Équipé : ... dégâts d'Ombre ... 34" into "+34 Spell Power", because the no-break space before the colon kept the prefix on the line. It now uses the scanner's prefix strip and shows "+34 Ombre". Scoring was already right (3.4.5). Thanks DevForlaxos (issue 23).
- With Shorten Stat Names off, school damage shows its full name ("+34 Shadow Damage") like the other stats.

## 🚀 v3.4.5

### 🐛 Fixed: Stats Missed on Non-English Clients
- French stat lines with an apostrophe, such as "Dégâts d’ombre" and "Puissance d’attaque", scored nothing. They count again.
- Stat names containing some accented or Asian letters (French and Portuguese "à", many Korean and Chinese names) were broken while reading the tooltip and scored nothing. They count again.
- WoW Forever: spell school damage (Shadow, Fire, Frost, Arcane, Nature, Holy) is also read from the item's own data, so it counts even when its tooltip line is missed.

### 🐛 Fixed: Shockadin Spell Power (WoW Forever)
- Shockadin counted the healing part of Spell Power twice, so Spell Power items scored half again too high. Each point now counts once for damage and once for healing.

### 🐛 Fixed: Expertise (WoW Forever)
- Expertise Rating was counted as Weapon Skill, which most profiles value at little or nothing, so expertise items scored close to nothing (Protection Warriors noticed first).
- 10 Expertise Rating now means 1% fewer dodges and 1% fewer parries. Melee profiles value 1% of it like 1% hit; tanks twice that, because they attack from the front and lose parries too. Ranged attacks can't be dodged, so Hunters' bows and guns get nothing from it.
- It has a cap like hit: about 50 rating against mobs your level, 65 against raid bosses. Tanks keep half its value past that until bosses can't parry either (140). Past the cap it stops counting, and gear that drops you below it shows a red cap tag.
- Rogue Weapon Expertise counts toward the cap.

### 🐛 Fixed: Parry Rating (WoW Forever)
- Parry Rating was read at 20 per 1% parry; Forever's rate is 15. Parry items scored 25% too low for every tank.

### 🐛 Fixed: Percent Hit and Crit Lines (WoW Forever)
- Items still worded in percent ("Improves your chance to hit by 2%", "... critical strike by 1%") scored a tenth of their hit and crit. They now count as 10 Hit Rating / 14 Crit Rating per 1%, like the rest of Forever's gear.
- "Critical strike with melee and ranged attacks" (Blackhand's Breadth) and Forever's "critical strike with melee attacks" (127 Classic items) were not read at all; they count as crit now.

### 🐛 Fixed: Classic Items Forever Reworded (WoW Forever)
- Forever rewrote "+30 Attack Power when fighting Undead" as "against Undead" on 29 items; those bonuses count again (at the share of mobs of that type, as before).
- Weapon skill lines like "Increased Daggers +4", "Decreases the magical resistances of your spell targets", "Increases melee and ranged attack power", "+30 Attack Power, doubled against Mechanical units" and "Adds 2 fire damage to your melee attacks" now count.
- Percent lines that aren't flat stats ("Fire damage taken increased by 10%", "Increases Spirit by 5%") no longer score as +10 fire damage or +5 Spirit.
- Lines that only look like stats count nothing now: class ability bonuses (Judgement of the Crusader, totem mana cost, Healing Touch cast time), pet lines, "Spell Damage received is reduced" and death effects. They were scored as Spell Power, Holy damage, Healing or mana per 5.
- Rune of Perfection's "Your spells pierce 3 Magical Resistances" counts as spell penetration.

### 🐛 Fixed: "Equip:" Lines on Non-English Clients (WoW Forever)
- On German, French, Spanish, Portuguese, Russian, Korean and Chinese clients, most Classic "Equip:" lines read nothing or the wrong stat: percent hit, crit, dodge, parry and block, mana per 5 (143 items in German alone), school spell damage, block value, defense, weapon skill and more.
- French spell school damage ("…effets magiques de feu d’un maximum de 34") counted as Spell Power, so those items scored far too high.
- The "Equip:" prefix is now recognised from the game's own text in every language (French "Équipé :", Portuguese "Equipado:", Russian and Chinese were missed before).
- Every item a Forever character can wear was checked in all 8 languages against the English reading; what is left differs only on class-ability and proc lines.
- Portuguese mana per 5 "Restaura 9 de pontos de mana por 5 s" (Royal Seal of Eldre'Thalas) was taken for a 5-second buff; it counts now.

### ⚖️ Subtlety Rogue Weapon Speed (WoW Forever)
- Subtlety's solo weights no longer value a slower dagger at level 50. Hemorrhage, Backstab and Ghostly Strike use normalized weapon speed, so speed at the same damage per second gains nothing; the value at 50 was left over from an older model.

### ⚖️ Solo Leveling Weights (WoW Forever)
- Melee solo weights (Warrior, Paladin, Rogue, Cat, Enhancement and melee Hunter) now get their Expertise value from the leveling models.
- The leveling gear these weights are measured in was picked again with expertise, and the weights rebuilt on it. Most stats barely move; Cat Stamina counts up to about a quarter less at 20-30.
- Retribution Paladin follows its new talents (Sanctified Judgement at 17): Intellect and MP5 count less at 19-30, crit a little more.
- Protection Paladin solo weights now come from the current tank model: Stamina and Intellect count about a quarter less at 20-40, and the defensive stats 10-15% more at 59.
- All nine classes' solo weights were rebuilt on leveling gear picked again with the latest Forever item changes (11-16 and 11-17 hotfixes). Gear with attack power or spell damage against one creature type (Beasts, Undead...) now counts for what it's worth while leveling, and parry at Forever's 15 per 1%.
- Biggest moves: Mage AoE Intellect about a quarter less at 20-33, Priest healer MP5 20-35% more at 15-30, Priest wand damage 15-30% less at 10-35, Holy Paladin Spirit about a quarter less at 15-20. Most other stats move under 10%.

## 🚀 v3.4.4

### ⚖️ Separate Dungeon Weights (WoW Forever)
- Solo, dungeon, PvP, farming and raid weights are now kept apart: a change for one never moves another.
- Four dungeon builds that borrowed another row now have their own dungeon weights: Fury dual wield, the Rogue sword builds, Bear and the Shaman tank. Their solo, PvP and farming rows stay as they were.
- The Shaman tank's dungeon weights end at 30 with its build and stay there: Stamina, dodge and block count for more, and Spirit and Mp5 about three times as much at 20.
- Mana stats in the dungeon weights now come from the group models for Mage, Warlock, Shadow Priest, both Hunter rows and Cat (they were copied from solo or from older estimates).
- Warlocks get a mana budget in groups for the first time (Life Tap between pulls, eaten or drunk back): Mp5 about doubles from 30 and Intellect counts for less. Mage Spirit and Mp5 rise in the 30s and 40s; Shadow Priest Intellect drops; Hunters value mana stats less early and more from 40.
- The Bear dungeon weights now come from the Bear tank model: Stamina at the same tank value as Warrior and Shaman, and dodge, crit and hit about twice as much from 40.

### 🛡️ Dungeon Tank Weights (WoW Forever)
- Every dungeon tank is now measured in its own tank gear (with a shield for Warrior, Paladin and Shaman), with how often tanks die on a pull and how much group damage hits other mobs in a pack taken from real Forever logs.
- Each tank's Stamina is now worked out by its own model, with a floor per class so tank gear stays ahead of caster gear.

### ⚖️ Hunter Dungeon Weights (WoW Forever)
- Dungeon weights for shooting and melee Hunters are measured on real leveling gear (quest rewards, and quest plus dungeon gear). Hit counts for a little less near 60 in dungeon gear; the rest barely moves.

### ⚖️ Rogue Dungeon Weights (WoW Forever)
- The dagger dungeon weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear). They move very little.

### ⚖️ Warrior Dungeon Weights (WoW Forever)
- Dungeon weights for Arms, Fury and Protection are measured on real leveling gear, with Battle Shout on (the tank had none).
- Protection tanks value block rating two to three times as much, dodge and Defense about half again as much from 40, and hit about half as much at 40-50. Arms and Fury barely move.

### ⚖️ Priest Dungeon Weights (WoW Forever)
- Dungeon weights for Shadow, Discipline and Holy are measured on real leveling gear, with Power Word: Fortitude and Divine Spirit on.
- Healers value Spirit and Mp5 about 10% less (Divine Spirit covers some of the mana) and crit a little more. Shadow barely moves.

### ⚖️ Shaman Dungeon Weights (WoW Forever)
- Dungeon weights for Enhancement, Elemental and Restoration are measured on real leveling gear, with your own totems: Mana Spring, and Strength of Earth for Enhancement.
- Enhancement values Mp5 and Spirit two to five times more in the 20s, since Improved Stormstrike now keeps mana coming while you cast.

### ⚖️ Druid Dungeon Weights (WoW Forever)
- Dungeon weights for Cat, Bear, Balance and Restoration are measured on real leveling gear, with Mark of the Wild on yourself and Tiger's Fury in Cat groups.
- Restoration healers value Intellect, crit and Mp5 more around 40, and Spirit and Mp5 less from 50 in quest gear.
- Cat, Bear and Balance weights barely move.

### ⚖️ Paladin Dungeon Weights (WoW Forever)
- Dungeon weights for Retribution, Protection and Holy are measured on real leveling gear (quest rewards, and quest plus dungeon gear), with your own blessing on.
- Protection tanks value Stamina two to four times as much at 20-30, block and spell power more in the 20s (Consecration and Holy Shield are much of your threat), and Intellect, Spirit and Mp5 much less from 30: real tanks cast Consecration about half as often as the old model did, so your mana lasts.
- Holy healers value Mp5 and crit a little less at high level in dungeon gear (Blessing of Wisdom covers more of the mana).

## 🚀 v3.4.3

### ⚖️ Shaman Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear). Windfury Totem now procs from Stormstrike too.
- Enhancement values Intellect about 30% less from 40, and Agility and crit a little less.
- Elemental and Restoration value Spirit and Mp5 more (about 20-50%) and Stamina less from 40. Healers value mana stats and spell crit more.

### ⚖️ Priest Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear), with Power Word: Fortitude and Divine Spirit on.
- Shadow and Smite builds value Spirit and Mp5 more (about 30-50%) and Stamina and health regen less (about 40%). Spell hit and crit count for more from 40, and wand damage for less.
- Healers value mana stats much more up to 30, and a little less from 40.

### ⚖️ Warlock Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear), with the best Firestone or Spellstone on the weapon at each level.
- Affliction values Spirit and Mp5 more (about 40% more at 30-40) and health regen more.
- Demonology and Destruction value Stamina less in the 20s and 30s, and spell hit and crit more near 50.

## 🚀 v3.4.2

### ⚖️ Paladin Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear), as for Warriors, Rogues and Hunters.
- Each build now plays the blessing that suits it at each level (Might, Kings or Wisdom). Solo Protection had none, so its weights move the most: Intellect and Mp5 count for much less, health regen and Spirit more.
- Judgement of Command is a melee attack again (Nov 13 hotfix): it can miss, be dodged and be parried.
- Retribution values Intellect and spell power a little more at 20-30, Spirit and health regen less.

### ⚖️ Druid Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear).
- Cat and Bear now hit with the weapon you hold, as they do in Forever. They used a fixed paw damage by level before, so weak quest weapons were overrated.
- Mark of the Wild and Tiger's Fury are part of the play now.
- Feral values Stamina much less from 20 and hit and crit a little more. Balance, Restoration and healer rows value Spirit, Mp5 and health regen much more, since quest-reward gear runs short of mana.

### ⚖️ Mage Weights (WoW Forever)
- Leveling weights are measured on real leveling gear (quest rewards, and quest plus dungeon gear), with Arcane Intellect up.
- Frost, Fire and Arcane value Spirit and Mp5 much more (up to double at 20-30) and spell hit and crit about a third more; Stamina and health regen count for much less.
- Frost AoE values Intellect about a third as much at 30-50, and Stamina and health regen more.

### 🐛 Fixes
- The tooltip's Gains and Losses now list weapon DPS for every spec. It was always in the score, but specs that price it as Melee Weapon DPS (Feral Druids and others) left it off the list. The Stat Logic hover for Melee Weapon DPS shows your main-hand DPS instead of 0.

## 🚀 v3.4.1

### ⚖️ Warrior Weights (WoW Forever)
- Leveling weights are now measured on real leveling gear: quest rewards for the lower row, quest plus dungeon gear for the upper row, picked from the current items. Before, they used an older gear estimate with weapons well above what levelers find.
- Arms values Spirit about half as much (1.1-1.6 attack power, was 2-3.3), and Stamina and health regen less. Hit and crit barely move. Protection rows barely move.

### ⚖️ Rogue Weights (WoW Forever)
- Measured on real leveling gear the same way (sword / mace kits and dagger kits). Spirit is worth about half as much (0.6-2.0 attack power, was 1.9-3.7) and health regen a third to a half. Hit, crit and Agility barely move.

### ⚖️ Hunter Weights (WoW Forever)
- Measured on real leveling gear. Melee Hunters now have their own gear set (Hunter two-handers and mail from 40; they used to share the Feral Druid set). Spirit counts up to 45% less at 20-30, Intellect up to 30% less at 40-59 and Stamina up to half at 30-50. Agility barely moves.

## 🚀 v3.4.0

### ✨ Equip Best Upgrade
- A new keybind (Key Bindings > AddOns > Sharpie's Gear Judge) and `/sgj equip` put on the biggest upgrade in your bags, one item per press. They pick from the items with a green bag arrow, judged for your active spec, and rings, trinkets and weapons go in the slot the tooltip compares against. Bind-on-Equip items show the game's bind confirmation first. Out of combat only. Works in a macro, so controller addons can use it.

### 🐛 Fixes
- Fixed an "addon forbidden" error (SetPreferredGamepadInteractTarget) with the controller UI when turning in quests. Gear Judge no longer replaces a Blizzard quest reward function.

### ⚖️ Leveling Weights, All Classes (WoW Forever)
- Every class's leveling weights are rebuilt with the Spirit regen fix: Spirit's regen counts only after 5 seconds without casting. Casters, Hunters, Enhancement Shaman and healers value Spirit about 30-50% less. Warriors and Rogues value it more (it's their health regen between fights), Rogues up to 2.5x at 59.
- Dungeon weights use damage taken from live dungeon logs. Dungeons hit harder from level 35, so damage dealers and healers value Stamina and other survival stats up to twice as much at 55-60.
- Healer dungeon weights follow the healing a pull really needs. Restoration Druids value Spirit and Mp5 up to 65% less at 50-59. Priests value Spirit up to 75% less below 40, and Mp5 more from 50.
- Tanks get Spirit regen only between pulls. Shaman tank weights are rebuilt from the tank model: mana stats count several times more from 30.
- Warlock dungeon: Spirit, Mp5 and Intellect barely matter (Life Tap covers the mana). Demonology and Destruction solo value Stamina, Mp5 and health regen about twice as much.
- New talent orders change some rows too: Frost AoE values Intellect up to 4x at 20-25 (packs start earlier), Balance values Intellect 40% less at 59 (Moonkin Form now at 60).

### ⚖️ Paladin Weights (WoW Forever)
- Judgement is a ranged attack since the November 11 hotfix: it can't be dodged or parried, so it lands about 5% more often (10% from the front). Protection solo leveling: Intellect, Stamina and health regen count for up to 30% less at levels 30-40. Most other Paladin weights move by under 15%.

### ⚖️ Mage Weights (WoW Forever)
- The models cast Frost Nova at rank 1 at every level: the root is what counts, and rank 1 costs far less mana. Frost AoE: Intellect and Spirit count for up to 11% less at levels 35-40, Stamina for up to 12% more at 50. Most other Mage weights move by under 10%.

### ⚖️ Shaman Weights (WoW Forever)
- Windfury Totem can proc again 0.1 s after its last proc, as the logs show (was 1.5 s). Enhancement dungeon: Crit counts for up to 14% less and Hit for up to 10% less at levels 35-45. Solo weights move by under 6%.

## 🚀 v3.3.3

### 🗺️ Roadmap 3.3.0
- Optional QuestieDB companion: the quest list shows which rewards need earlier quests or reputation first (see the Roadmap changelog).

### 📜 License
- The stat weights (weight tables, leveling curves, gear points) are now under CC BY 4.0: free to use in other addons with credit. The code stays MIT. Earlier versions stay MIT.

### ⚖️ Hunter Weights (WoW Forever)
- Leveling weights follow the November 10 hotfix (Arcane Shot and Summon Hawk cost 11% of base mana) and the new talent orders. Crit, Hit, Intellect and Mp5 move by under 10%, Stamina by up to 13%.
- The later November 10 hotfix (the Hawk's melee damage about 80% higher, pets at 115% health) is in too. Beast Mastery dungeon now takes Summon Hawk, so Hit counts for up to 42% more and Crit for up to 30% more at levels 40-50.
- Spirit's mana regen now starts 5 seconds after each fight (the five-second rule), as in the other class models; the Hunter models had it from the moment the fight ended. Ranged Hunters: Spirit counts for about 20% less at every level and Intellect for up to 40% more at levels 10-25. Melee Hunters: Spirit counts for up to 45% less at 30-50, and Mp5 and Intellect for more at 10-30.

### ⚖️ Mage Weights (WoW Forever)
- Arcane leveling follows the November 9 hotfix: Arcane Concentration now gives about one Clearcasting chance per Arcane Missiles cast, not one per bolt. Intellect counts for up to 50% more at levels 25-33, Spirit and Mp5 for up to 20% more. Frost and Fire are unchanged.

### ⚖️ Druid Weights (WoW Forever)
- Bleeds crit in WoW Forever: Rake, Rip, Lacerate and Pounce, with Natural Instinct's bonus, which the November 9 hotfix extended to Lacerate and Pounce. The Druid models now count those crits: Cat leveling Crit is worth 20-50% more and Agility 8-21% more. Bear is unchanged.
- Restoration dungeon follows its new talent order: Intellect and Mp5 count for up to 47% more at levels 35-45.

### ⚖️ Warlock Weights (WoW Forever)
- Leveling weights follow the November 10 hotfixes: Wrack adds ticks to your damage over time effects while you channel it, Soul Siphon no longer counts your curse, the Imp's Firebolt hits harder and demons have about 15% more health.
- Affliction leveling: Spirit and Mp5 count for up to 22% more at levels 10-15, Stamina up to 17% less at 15-20 and spell Hit up to 17% less at 45-50. Demonology, Destruction and dungeon weights move by under 10%.

### ⚖️ Shaman Weights (WoW Forever)
- Enhancement leveling weights follow the November 10 hotfixes: Stormstrike hits for 100% weapon damage on an 8-second cooldown, Mental Dexterity gives 33/66/100% and Maelstrom Weapon procs 6-10 times a minute by rank. Windfury Totem now counts beside Windfury Weapon when questing and in dungeons.
- Enhancement solo: Crit and Agility count for up to 13% more at levels 35-50 and Stamina up to 63% less at 45-50. Enhancement dungeon: Crit up to 28% and Hit up to 22% more at 35-45, Intellect 14-29% less at most levels.
- Elemental, Restoration and shield tank weights move by under 10%.

### 🐛 Fixes
- WoW Forever: after the latest update, Mutilate and Venom have new spell IDs, so Rogue builds with them could be read as the wrong build. Build detection now uses the new IDs.

## 🚀 v3.3.2

### 🐛 Fixes
- Auction house: Gear Judge's lines on item tooltips blinked on and off, because the auction house rebuilds its tooltip several times a second. They now stay put.
- Negative stats on items (for example -3 Stamina on some cursed gear) were ignored, so those items scored too high. Checked against every changed and new WoW Forever item: no stat is missed now.

## 🚀 v3.3.1

### 🐛 Fixes
- WoW Forever: spell power shown as an Equip: line (for example on Heavy Woolen Gloves) could count as nothing when the item was read before that line loaded. Gear Judge now also checks the item's own stats, and keeps rereading an item you hover until its Equip: text has had time to load.

## 🚀 v3.3.0

### ✨ Quicker Page Access
- The window reopens on the page you used last, also after logging out.
- Right-click the minimap button for a list of every page (Roster, Talents and the rest) and jump straight to one.

### ⚖️ Retribution Paladin Weights (WoW Forever)
- Retribution leveling follows the new talent order (Champion of the Light and Unsealed Wrath earlier): Mp5 counts for up to 80% more at levels 40-45, Intellect for up to 30% more at 35-50, and Stamina and Spirit for about 20% more in the mid 40s.

### ⚖️ Protection Paladin Weights (WoW Forever)
- Protection solo leveling follows the new talent order: Stamina, Spirit and the avoidance stats count for more at levels 50-59, where they used to drop off sharply.

### ⚖️ Enhancement Shaman Weights (WoW Forever)
- Enhancement dungeon leveling follows the new talent order: Crit counts for up to 22% more at levels 45-50, and Spirit and Mp5 for up to 17% more at 40-45 but about 25% less at 59.

### ⚖️ Discipline Priest Weights (WoW Forever)
- Dungeon healing follows the new Discipline order (Holy Specialization at 31-34): spell crit counts for up to 60% more and Intellect for up to 35% more at levels 20-35.

### ⚖️ Druid Weights (WoW Forever)
- Restoration dungeon healing follows the new order: Spirit, Mp5 and Intellect count for up to about 55% less at levels 35-40 and up to twice as much at 50-55.
- Balance leveling: Spirit and Mp5 count for up to about a third more at 55-59.

## 🚀 v3.2.14

### 🐛 Fixes
- The mouse wheel over the character model in the Gear Judge window can no longer cause an error: it zooms by camera distance where the game has no portrait zoom.

### ⚖️ Hunter Weights (WoW Forever)
- Your Hit now also counts for your pet's attacks, as confirmed on the Forever bug tracker. Hit counts for about 30-50% more on ranged Hunters at most levels, and for more on melee Hunters from 40.
- Mana now varies from pull to pull in the Hunter models, as on Paladin, Druid, Mage and Priest. Spirit and Mp5 count for a little less at levels 10-15; on melee Hunters, Mp5 and Intellect count for more at 15-25.
- Bestial Discipline now adds less to Spirit, matching the model. Beast Mastery's Spirit was about 40% too high from level 45, and more before that.
- Your pet now uses Bite and Claw in the Hunter models, and Summon Hawk's hawks hit about 30% harder, as Warcraft Logs show.
- Ranged Hunters: Crit and Hit count for 10-20% more at levels 10-35, Spirit and Mp5 for 10-29% more at 10-25, Stamina for 12-29% less at 10-40 and Intellect for 18-25% less at 40-45. Melee Hunters: Intellect and Mp5 count for about 30% less at 40-45.
- Summon Hawk no longer lowers Crit and Hit for ranged Hunters: shooting Hunters do best keeping Arcane Shot on the cooldown it shares with Summon Hawk.

### ⚖️ Rogue Weights (WoW Forever)
- Deadly Poison now grows with your Attack Power on every tick, as Warcraft Logs show. Before, the models counted it once per application.
- Dagger leveling and dagger dungeon weights: Stamina counts for up to 40% more at levels 30-40, because the dagger builds now take Deflection and Endurance later. Crit, Hit, weapon damage, Spirit and health regeneration move by up to 10% at 35-59.
- Other Rogue weights move by less than 5%.

### ⚖️ Shaman Weights (WoW Forever)
- Mana now varies from pull to pull in the Shaman models, as on Paladin, Druid, Mage, Priest and Hunter. On Enhancement dungeon leveling, Spirit and Mp5 count for 30-66% less at levels 19-24 (Shamanistic Focus now comes at 20). Other Shaman mana weights move by up to 12%.
- Elemental dungeon leveling: spell Hit counts for up to twice as much at levels 25-35, because the new order takes Concussion and Trial by Fire earlier.

### ⚖️ Warlock Weights (WoW Forever)
- Mana now varies from pull to pull in the Warlock models, and the Voidwalker has 40 more base health, as in Blizzard's November 6 notes.
- Warlock weights move by 12% or less: Mp5 counts for a little less at levels 10-15, and spell Hit for a little less at 50-55.

## 🚀 v3.2.13

### ⚖️ Protection Paladin Weights (WoW Forever)
- Hammer of the Righteous is now in the Paladin models. It replaces Holy Strike from 40 when two or more mobs are on you.
- Solo leveling: Spell Power and Intellect count for less from level 35, Stamina for more.
- Dungeon tanking: Dodge, Parry, Block and Defense count for more from level 40, Intellect for less.

### ⚖️ Warrior Weights (WoW Forever)
- Unbridled Wrath now gives rage on Heroic Strike, on each Cleave target and on weapon specials such as Mortal Strike, Bloodthirst and Whirlwind, not only on white hits.
- Small changes from level 50: Spirit counts for a little less on Protection.

## 🚀 v3.2.12

### ⚖️ Druid Weights (WoW Forever)
- Feral's solo leveling weights rebuilt. Rip now counts only the ticks that land before the mob dies, and the model picks the best of 3 to 5 combo points with Rip or Ferocious Bite. Hit, Crit and Stamina count for more at levels 20-40.
- Mana now varies from pull to pull in the Druid solo models, as on Paladin. On Balance, Mp5 and Spirit count for less at 55-59.

### ⚖️ Mage Weights (WoW Forever)
- The Mage solo models now pick their optional spells by what kills fastest, and mana varies from pull to pull as on Paladin and Druid. Presence of Mind, dungeon Blast Wave and Mana Shield recasts now cost their global cooldown.
- Frost's solo weights rebuilt: Crit, Hit, Intellect and Spirit count for less at levels 45-50.

### ⚖️ Priest Weights (WoW Forever)
- Mana now varies from pull to pull in the Priest solo model, as on Paladin, Druid and Mage. Mp5 and Spirit count for a little less at levels 10-35.

### 🧪 Buffs (WoW Forever)
- Buff table rebuilt from the November 7 client (1.60.1.70862). The Hyjal flasks count as 30 Stamina (was 60), and Elixir of Wisdom as 3 Intellect (was 6).
- Rockscale Cod, Spinefin Halibut and the other fish that now give Fishing skill instead of Intellect are no longer taken off your Intellect.
- Added Elixir of Endless Intellect and Scroll of Endless Fortitude.

## 🚀 v3.2.11

### 🧭 Profession Arrows in DaylightUI (WoW Forever)
- Recipes that craft an upgrade for you now get the green arrow in **DaylightUI**'s profession window, as in the game's own.

### ⚖️ Enhancement Shaman Weights (WoW Forever)
- Enhancement's leveling weights rebuilt: Strength of Earth Totem is now only used when it saves time, and the opening Lightning Bolt counts on pulls of any size. At levels 15-24 Spirit counts for a bit less, Intellect and Stamina for more.
- Levels 1-9 now use the same mana and survival math as level 10 up, so Intellect, Spirit and Stamina no longer jump about 6x at level 10.

### ⚖️ Paladin Weights (WoW Forever)
- Paladin's solo leveling weights rebuilt with Hammer of Wrath in the rotation from level 44. On Retribution, Intellect counts for less in the 20s, Health per 5 for more, and Hit and Crit for a bit more from 50.
- Retribution levels 1-9 now use the same mana and survival math as level 10 up, so Stamina and Spirit no longer jump about 4x at level 10.
- Mana now varies from pull to pull in the solo model, as damage taken already did. Retribution's Mp5 no longer drops to 0 around level 44 (now about 2), and Spirit counts for about twice as much at levels 40-47.

### 🏷️ Shockadin (WoW Forever)
- The Paladin profile Holy: Solo Leveling is now named **Shockadin: Solo Leveling**. Its weights haven't changed.

### 🐛 Fixes
- The What's New window no longer opens by itself for a version with nothing written yet, and no longer says "nothing changed for your game version" on WoW Forever when its list is empty.

## 🚀 v3.2.10

### 🔔 Loot Upgrade Alerts
- An item you loot, get as a quest reward or receive otherwise that's an upgrade now pops up a small alert near the top of the screen, with the item and how much it adds. Click it to equip the item (out of combat), right-click to close it. Items you can't wear yet are skipped.
- On by default: **Show Loot Upgrade Alerts** in the options.

### 🎒 Bag Arrows
- Bag arrows are on by default, and turned on once for everyone who had them off. Untick **Show Bag Upgrade Arrows** to hide them again.

### 🧭 Quest Rewards in DaylightUI (WoW Forever)
- Quest rewards in **DaylightUI**'s NPC window now get the green and red upgrade arrows, as in the game's own quest window.

### 🐛 Fixes
- Bag arrows now show on small upgrades and downgrades too, the same items Gear Judge's tooltip calls an upgrade (the arrows needed a change of more than +0.1).

## 🚀 v3.2.9

### 🔧 November 4 Hotfix (WoW Forever)
- Elemental and Restoration Shaman leveling weights rebuilt for the 2-second Chain Lightning (small changes from level 25).

## 🚀 v3.2.8

### 🚀 Launch Notes (WoW Forever)
- Leveling weights for every class rebuilt on Blizzard's launch notes: the new Rogue talents, Shaman shocks and Lightning Bolt, Warrior Two-Handed Weapon Specialization and Flurry, Feral and Starfire, and the Warlock, Hunter, Mage and Retribution changes.
- Dungeon leveling weights follow the new models too, built on the re-searched dungeon builds (Rogue dagger dungeon weights included).
- Dungeon mana is paced like a real group now: a short drink after each pull, your mana carried from pull to pull, and a full drink only when you run dry. Casters and healers were given 15 seconds of drinking after every pull, so Spirit and Mp5 jumped between nothing and huge (Balance Druid most of all) and Intellect counted for almost nothing.

### ⚖️ Gear-Aware Raid Weights (WoW Forever)
- Weights already adjust to your level, talents and hit cap; at level 60 they now also account for your gear tier. From pre-raid best in slot toward Tier 1, each stat moves toward the value the simulator measured on Tier 1 gear. Mana stats for hybrids and Hunters fall as you gear up, and Warrior crit and hit rise.
- `/sgj gearpoint` shows where your gear sits between the two.

### ⚖️ Gear-Aware Raid Weights (Classic Era)
- Raid weights for most DPS specs now also account for your gear tier, measured through the raid tiers with the wowsims classic simulator. How many tiers depends on the spec: Fury Warrior and Feral Cat up to Naxxramas, Elemental, Enhancement and Balance up to AQ, Rogue, Hunter, Frost Mage and Warlock pre-raid and Tier 1. Not on Season of Discovery.
- `/sgj gearpoint` shows which two tiers your gear sits between, or that it's below the first or above the last (weights then hold at that tier).

### 📈 Gear-Aware Leveling Weights (WoW Forever)
- Leveling weights now also account for your gear: in quest rewards Stamina counts for more, and in the best gear for your level they stay as before. `/sgj gearpoint` shows where you are.
- Every leveling role now has both gear points: Warlock Demonology and Fire, Shaman tank and melee Hunter use the quest-gear shift of the closest measured role.
- Your armor and stats set where you sit between the two, not your weapon: one dungeon-blue weapon used to move every weight. Gear sets used for this never get worse from one level to the next.

### 📊 Leveling Weights Rebuilt (WoW Forever)
- Health regeneration (Hp5) now helps you survive a fight, not just eat less, so it's worth more for solo tanks and long fights.
- Shadow Priest Stamina is valued again: heals late in a pull no longer cancel out damage taken early.
- Frost AoE leveling counts its mana talents, so Intellect, Spirit and Stamina keep their value from level 40.
- Smoother weights for every class, with fewer sudden jumps between levels.

### 🎯 Hit Cap Everywhere
- Bag upgrade arrows now value hit the way the tooltip does (WoW Forever): hit past your cap counts for little and hit lost below it costs full value, so the arrow and the tooltip agree.
- Hit is measured from your real hit, enchants included, so a hit scope or helm enchant no longer makes a capped character look uncapped (WoW Forever).
- Bag arrows on tank gear that would drop your Defense below the target, on items that gain or break a set bonus, and on Era and TBC hit gear now agree with the tooltip too.
- The red cap warning also shows when a dual-wielder drops below the white-swing hit cap (WoW Forever).
- Gear for Raiding's tooltip and the README show the 17% spell hit cap the addon uses.

### 🎯 Profile Detection (WoW Forever)
- Your leveling and level-60 profile now come from the shipped build closest to your talents (no Talents plugin needed). Single talents no longer misread a build: Ret Paladins with Healing Light, Survival Hunters with Deflection, Cat Druids with Thick Hide, Shadow Priests, Arcane Mages and Destruction Warlocks at 60 all get their own weights. A build picked in the Talents plugin still decides.
- Talents are read by their spell, so talents renamed for launch (Elemental Precision is now Precision, Improved Fireball is now Accelerant) still count, on every client language.

### 🚀 Launch Changes (WoW Forever)
- Hunter: Aspect of the Hawk, Trueshot Aura and Hunter's Mark give their launch ranged attack power, in the leveling and level-60 weights and when your live buffs are taken out of your stats. Level 60 uses Aspect of the Hawk rank 6: rank 7 kept its old value and isn't trainable.
- Mage: weights follow the launch talents: Precision gives hit with all spells, Arcane Focus is gone, Critical Mass has 3 ranks, Incineration 5, and Ice Lance an 8 sec cooldown.
- Paladin: Vindication's cut to the attack power of the mob you're hitting counts at its real size in the Retribution leveling weights (it was a flat 3%), so Stamina is worth a little less.
- Warlock: Life Tap converts twice as much at launch. Level-60 weights value Spirit, Mp5 and Intellect less: fewer taps leave more time to cast.

### 🐛 Bug Fixes (All Versions)
- Healing, spell power and Mp5 on your gear are no longer missed after login. Items read before their Equip: text had loaded are read again a few seconds after login and when hovered; healers' worn gear had scored on its base stats only, mostly on Classic Era and TBC.
- Thorns gear ("When struck in combat...") now counts only for tanks and solo leveling, the ones who get hit: group DPS saw thorns trinkets as an Attack Power trinket (about 60 AP for Essence of the Pure Flame). The tooltip says how it was counted.
- Essence of the Pure Flame no longer counts as spell power or healing on Classic Era and TBC; it shows its note but isn't scored.
- More item effects are read: "Restores 10 health every 5 sec." (Lifestone), mana or health restored every few seconds over a duration (Second Wind, Mar'li's Eye), damage procs worded "Chance to strike your target..." (Heart of Wyrmthalak, Darkmoon Card: Maelstrom, ranged weapons), and on-use damage (Goblin Mortar), estimated as Attack Power like other damage procs.
- Warlock Suppression no longer counts toward the spell hit cap or the Stat Logic hit ring for the Shadow Bolt raid builds (DS/Ruin, SM/Ruin); it only helps Affliction spells (Classic Era and TBC).
- Tooltip gains and losses show hit, crit, dodge, parry and block as a percent on Classic Era (Intellect's crit showed as "(0.01%)").

### 🐛 Bug Fixes (WoW Forever)
- A saved old profile name (Default and the other retired ones) no longer adds leveling talent bonuses on top of its level-60 weights.
- Removed an old Spirit adjustment for Priest and Restoration Druid healers that never applied at level 60.
- Talent effects on hit (Shield Slam, Shadow Mastery, Soul Link, Demonic Knowledge, Shadow Weaving, Darkness) and on Defense (Deflection, Blood Craze) now fade from 50 to 59 like the others.
- Level-60 Rogues: Hack and Slash no longer adds dagger and fist crit (the raid profiles include it).
- AoE farming tanks no longer get the raid "below the defense cap" penalty; Shaman tanks now get it, and a Shaman farming tank without Spirit Weapons no longer values parry.
- Dungeon healers: Shamans no longer value spell hit, and Priests no longer count three talents twice. Druid Vengeance no longer raises healer crit.
- Mage hit cap: launch made Precision (was Elemental Precision) a hit bonus for all spells and removed Arcane Focus, so talent hit now counts only what the game's own spell hit doesn't already include. The Arcane raid build (a Fireball nuker) uses Precision.
- Shockadin Librams are valued as a healer's, and a Fury Warrior leveling with the dual-wield raid build gets the dual-wield weights.

### 🧬 Racials (WoW Forever)
- Stat Logic follows the launch racial changes: Human Ruthless is 1% crit, Dwarves get 1% hit from Artisan's Precision, and Orc Savage and the Tauren hit bonus are gone.

### 🔌 API for Other Addons
- The API files are renamed to SGJ_API.lua and SGJ_API_Info.md. The API itself is unchanged.

### 📁 File Layout
- Data tables (buffs, enchants, item sets, gems) moved into a Data folder and the tooltip parsers into a Parsers folder. Restart the game after updating; a /reload won't find the moved files.

## 🚀 v3.2.7

### 🎨 New Look (All Versions)
- A cleaner window in your class color: text tabs along the top, colored section titles, slimmer stat bars, and your profile and total score at the bottom.

### 🔀 Off-Specs (All Versions)
- **Off-Specs** (was Secondary Specs & Baselines): tick the profiles a character also plays and tooltips show an *(off-spec)* upgrade line for each, judged against the best gear you own for it (worn, bags and bank). Saved per character.
- Dual Specialization now works on Season of Discovery and TBC Anniversary too.

### 🔌 API for Other Addons
- Loot council and loot distribution addons can ask Gear Judge how much an item upgrades each player (see API.md). Turn it off with **Share Scores With Group Addons**.

### 📊 Leveling and Farming Weights Rebuilt (WoW Forever)
- Every class reviewed one by one: leveling weights rebuilt from our updated models and the new Talents builds, with many class fixes (talents counted twice, missing or renamed talents, leveling names matching the Talents builds).
- Mage solo weights assume single-target play; AoE leveling has its own, with Intellect and Stamina first.
- New leveling weights: Arcane solo, Elemental dungeon and Balance dungeon.
- Level-60 farming weights rebuilt, with new ones for Arms, Retribution, Elemental and Balance farming.
- From level 50 leveling weights blend smoothly into your level-60 profile.
- Spell hit caps are 1% higher (Forever seems to drop the 1% minimum miss).
- Ranged weapons no longer score like melee weapons for Warriors and Rogues at 60, and the stats panel shows the new Human and Orc racials.
- Rogue leveling weights value Agility fully again (it was missing the Attack Power it gives).

### ⚔️ Raid Weights Rebuilt (WoW Forever)
- Every level-60 raid profile rebuilt in the simulator on pre-raid best-in-slot gear with the new Talents raid builds: damage dealers, healers and tanks.
- Hit is worth its full value up to the cap and little past it.
- Hunter profiles follow a better ranged rotation, and Bear armor now counts at its real value.
- Old hand-made profiles retired (Default, the hybrids and placeholder profiles): a saved choice now uses the matching simulator profile, and they're gone from the profile lists.

### 🐛 Bug Fixes (all versions)
- Quest rewards no longer lose their Equip: stats when the quest window opens before the game has loaded that text.
- Upgrade arrows now show in the bank too: the default bank and ElvUI's bank.
- Stat Logic and tooltips name off-hand weapon DPS properly ("Off-Hand Weapon DPS" instead of "Msc weapon dps oh").

## 🚀 v3.2.6

### 🎒 Bag Arrows in DaylightUI (WoW Forever)
- The upgrade and downgrade arrows now show on items in **DaylightUI**'s bag and bank window (bottom-left corner, since DaylightUI uses the other three). They follow the **Show Bag Arrows** setting and update when you change gear, level up or change talents.

### 🥤 Dungeons, Raid Healers and Farming: Forever's Food and Drink (WoW Forever)
- Food and drink restore a fixed amount per second by level in Forever. The solo leveling weights already used that; now the **dungeon weights, the raid healer weights and the farming weights** do too (they still drank 3.75% of your mana a second, which is 30-45% too fast at levels 20-50).
- **Raid healers: Spirit counts much more** (Holy Paladin about 1.3, was 0.5; Restoration Shaman 2.1, was 0.84; Discipline Priest 3.0, was 1.5; Restoration Druid 3.2, was 1.9). Holy Priest mana per 5 seconds about 2.8 (was 4.9), Restoration Druid Intellect about 0.9 (was 1.3).
- **Dungeon healers** (all four): Spirit, Intellect and mana per 5 seconds re-balanced the same way; Discipline / Holy Priest Intellect counts more, Holy Paladin Intellect less.
- **Protection Paladin AoE farming:** survival stats count 15-20% less and damage stats 15-25% more against Spell Power.
- **Dungeon trash** has 3 times an ordinary mob's health (measured in Forever; was 2.5), so trash fights last about 34 seconds, as logged. Dungeon tank and healer weights move a little.
- **Protection Paladin dungeon tank:** Intellect counts more at 35-45 (up to about 2.4, was 0.6): Holy Shield from 40 costs mana every 10 seconds.

### 🗡️ Weapons and Trinkets Against One Creature Type (all versions)
- Bonuses like "+81 Attack Power when fighting Undead" or "+9 Attack Power Vs Humanoids" now count at the share of the mobs you actually fight while leveling, from the Classic world's hostile mobs weighted by spawns (was a rough guess of Humanoids 35%, Beasts 30%, Undead 15%). Below level 50, Beasts and Humanoids are about 45% and 42% and Undead only 3%; from 50 (Plaguelands, Burning Steppes, Felwood) Undead rise to 17% and Demons and Elementals to 6% each. Undead-slaying gear counts much less while leveling below 50.

### 🩹 Hotfixes of October 16-20 (WoW Forever)
- **Mage:** Elemental Precision now counts 2% spell hit a rank (3 ranks, was 1% x 5) toward your hit cap; Piercing Ice, removed from the game, no longer adds Frost damage in the leveling weights (Frost levels about 4% slower in our model).
- **Paladin:** Champion of the Light is back to 20/40/60% of Intellect as spell damage, so Intellect counts twice as much again for Retribution Paladins with it.
- **Priest:** Holy Fire rank 1 deals a little less damage (53-65); the effect on the weights is negligible.
- **Mage:** Ice Barrier absorbs 10% more (Frost Warding adds 10% a rank) and gives 3% Frost damage for a minute, 6% while the shield holds. Solo it about pays for its mana, so leveling barely moves; Stamina counts a little less for Frost from 40, since the barrier soaks more.
- **Warlock (PvP):** Amplify Curse makes your next Curse of Exhaustion 20% stronger (was 50%).

### 📚 Spell Values Checked Against the Game Files (WoW Forever)
- Every spell table in our leveling models was checked rank by rank against the current game files. What changed:
	- **Mage:** Frostbolt, Fireball, Ice Lance, Cone of Cold, Fire Blast, Arcane Explosion and Flamestrike ranks now grow for a few levels after you learn them, as in the game, and are no longer counted 10% above their real damage (a few ranks also had older values). Mages level about 5% slower than we had; Spirit and mana per 5 seconds count about 10-15% less, Fire's Stamina more from 45.
	- **Enhancement Shaman:** Lightning Bolt now has WoW Forever's values (well below Classic's from rank 4), and Windfury Weapon's attack power grows for the eight levels after each rank (about +46 at 30 to +104 at 38), as in the game. The Shaman tank's Earth Shock, Flame Shock, Lightning Shield and Magma Totem values were corrected too.
	- **Rogue:** Deadly Poison's ticks (6 / 9 / 14 / 18 / 23, were 9 / 12 / 16 / 20 / 23), two Instant Poison ranks and Backstab rank 7 corrected; small effect.
	- **Priest:** Lesser Heal, Heal and Penance ranks corrected, and two calculation faults fixed that made the Shadow and Discipline / Holy leveling weights jump around (Hit and Crit counted 0 at some levels and many times too much at others): damage over time now only counts the ticks that land before the mob dies.
	- **Druid:** the Bear's Lacerate now uses the Druid's own Lacerate (10 / 12 / 15 a tick per stack plus weapon damage; a different spell's values were in); Shred rank 1 corrected.
	- **Paladin:** Seal of Fury rank 3 is learned at 26, not 25.
	- **Hunter:** Hunter's Mark rank 4 counts +143 ranged attack power (ranks 1-3 are Classic's values x1.3 in WoW Forever; the game files list 71 for rank 4, less than rank 3, which looks like a data error). Affects levels 58-59 only.

### 🔥 Warlock: Shadow Bolt and Immolate As the Game Has Them (WoW Forever)
- Shadow Bolt and Immolate ranks now grow for a few levels after you learn them, as the game files have it, and Shadow Bolt is no longer counted 10% above its real damage (two ranks also had values from an older beta build). The Affliction solo leveling weights change little: from level 40, Hit counts 8-24% more and Crit rises steadily with level (about 16 at 40 to 30 at 59, against Spell Power 15) instead of peaking at 50-55.

### 🌟 Priest: No Starshards Unless You're a Night Elf (WoW Forever)
- Starshards is a Night Elf Priest spell in WoW Forever too (the game files lock it to Night Elves), but our leveling weights had given it to every Priest. Discipline and Holy got most of their solo damage from it, so **Arcane damage was weighted almost as high as Spell Power**. It now counts nothing, and **Shadow damage counts nearly as much as Spell Power** on every Priest leveling row: by the model, Discipline and Holy Priests level fastest with Shadow Word: Pain, Mind Blast and the wand, as Shadow Priests do (Holy damage starts to count only near 59, with Holy Fire).
- The **"Smite: Solo Leveling"** weights are renamed **"Discipline / Holy: Solo Leveling"**: Smite never comes out ahead of Shadow Word: Pain and Mind Blast for them.

### 🍞 Leveling: Resting, Spirit and Stamina Re-measured (WoW Forever: all classes)
- The leveling weights now use how resting actually works in Forever, measured in game:
	- **Food and drink restore a fixed amount per second by level**, not a share of your health or mana, so a bigger pool no longer eats or drinks faster.
	- **Mana regeneration is 0.25 mana a second per point of Spirit** when you're not casting, with no base amount; Intellect plays no part. That's two to three times what the old Classic formulas gave per point.
	- **Health regeneration out of combat is Spirit times a class ratio**, with no base amount (about 0.17 a second per Spirit for a Warrior, 0.13 for a Rogue).
- **Stamina now counts what extra health buys while leveling:** fewer stops to eat, and surviving fights that go wrong. About 2 pulls in 10 get an add (two adds about half as often as one), and that's where most leveling deaths come from, so Stamina matters most for classes that can't handle two mobs at once.
- **Warrior:** Spirit about 1.4-2.2 Attack Power per point (was 0.6-0.7), health per 5 seconds about 2.1-4.1 (was about 1.0), Stamina about 1.0-1.6 at 10-30 (was 0.4-0.65) and 0.5-0.8 at 40-59. Protection keeps its high Stamina.
- **Rogue:** Spirit about 0.9-1.8 (was 0.3-0.6), health per 5 seconds about 2-6 (was 0.4-0.8), Stamina about 0.2-0.55, about as before. Rogues dodge a lot (measured: about 6.5 Agility per 1% dodge at level 30, no base dodge) and kill quickly.
- **Hunter:** a shooting Hunter spends roughly 2-3 times the mana between kills that Spirit gives back and drinks the rest, so **Spirit rises to about 4-5 Ranged Attack Power per point** (was 0.3) and **mana per 5 seconds to about 5-6.5** (was 1.5-2.8), above Agility while leveling. Intellect about 1-1.8, Stamina about 0.4-0.55. The pet holds the mob (Growl's real threat was checked: a Hunter rarely pulls aggro before the kill); adds come straight at the Hunter. Survival (melee): Spirit about 3.5-4.2, health per 5 seconds about 2-5, Stamina about 0.5-0.8.
- **Mage (Frost and Fire):** Spirit about 2-3 times higher (Frost about 5-24 against a Spell Power weight of 15, rising with level), mana per 5 seconds a little higher, and **Intellect less than half of before** (it was inflated by the "bigger pool drinks faster" assumption). Stamina rises: Mages die most to adds, since two mobs can't be kited.
- **Warlock (Affliction):** Life Tap's health is now eaten back with flat food, at Forever's measured Spirit regeneration. **Stamina rises several times** (about 4.5-6.7 against a Spell Power weight of 15 from level 30, was about 1.1-1.5; higher at low levels): Warlocks pay their mana in health and are cloth, so adds hit them hard. Health per 5 seconds and mana per 5 seconds rise at low levels and come down from 40, where Siphon Life and Drain Life cover most of it; Spirit comes down from 40 (about 0.5-1, was 4-5).
- **Priest (Shadow, Discipline and Holy solo leveling):** Spirit, mana per 5 seconds, Intellect and Stamina now come from the model with the real resting rules. A Priest heals itself and drinks the mana back, so **Intellect rises several times** (about 3-13 against a Spell Power weight of 15, was 1-2: a bigger pool means fewer stops) and **Spirit about 1.5-2.5 times**. **Stamina rises** (Shadow about 6-8 to level 30 and 1-2 from 40, Smite about 3.5-8.5; was 1.3-1.8): Priests are cloth, the mob reaches them, and adds hit hard. Healing yourself takes the heal's cast time, and a Priest in trouble casts one emergency heal, which the death model allows for. Health per 5 seconds comes down to nothing (a Priest heals instead of eating).
- **Paladin:** Paladins dodge from 0.7% base plus Agility at the crit rate (was a flat 7%). Healing yourself with Holy Light takes its 2.5-second cast, and a Paladin in trouble casts one emergency Holy Light, which the death model allows for. Seal of Righteousness on a two-hander now hits as measured (1.2 times the listed amount, plus 12% of spell power; was 1 times and about 5%), and Sanctified Judgement refunds a share of the seal's full cost (Benediction makes it larger, not smaller). Against Attack Power 1:
	- **Protection solo leveling** (the fastest Paladin leveling build): **Stamina now follows the risk**: about 0.4-1.4 at 10-25 (one mob at a time, little danger) and 2.4-6 at 30-55 (two and three mob pulls), was 3 everywhere. Spirit about 1.5-2.6 (was 0.35-0.55), Intellect about 0.5-1.7 to 30 and 2.4-7.5 from 35 (was 0.1-1.8: a bigger pool means fewer stops to drink after big pulls), mana per 5 seconds about as before, health per 5 seconds about 0.5-2.5.
	- **Retribution solo leveling:** mana per 5 seconds about 4-7.8 (was 0.9-2.4; it hadn't been counted), Spirit about 1.7-3.7 (was 0.3-0.9), health per 5 seconds about 3-4 at 25-55 (was 1-1.7), Stamina about 0.55-0.9 at 10-30 (was 0.45) and less from 40, Intellect a little higher.
	- **Holy solo leveling:** Intellect about 0.25-0.5 (was 1.3-2.6, inflated by the "bigger pool drinks faster" assumption), mana per 5 seconds about 1-3.4 (was 3.5-6), Spirit about 1-2.9 (was 1-1.7), health per 5 seconds about 2-2.8, Stamina about 0.35-0.6 to 25 and little from 30 (Holy heals itself out of trouble).
	- **Protection dungeon tanking:** flat drinks refill a tank's mana quickly, so it mostly runs short on bosses: **Intellect about 0.3-2** (was 1.25-14.5), **mana per 5 seconds about 0.5-2.8** (was 3-13), Block chance much lower at 25-35 (its mana return mattered less), Spell Power 10-35% higher at 15-35.
	- **Retribution dungeon leveling:** Spell Power about 15-20% higher below 20 (Seal of Righteousness).
- **Druid:** Druids dodge from 0.9% base plus Agility at the crit rate (was a flat 5%), and their base Spirit follows the game's numbers. Food, drink and Healing Touch all mean leaving your form, so every stop also costs the shift back in (mana and a global cooldown). Healing yourself now takes the cast time too.
	- **Feral (Cat) solo leveling** (the fastest Druid leveling build): **Stamina about 1.2-1.5 Attack Power per point from 20** (was 0.45): Cats fight long fights in leather and adds hurt. Health per 5 seconds about 0.7-2.2, Spirit about 0.1-0.5 to 30 and 2.2-2.6 from 40, mana per 5 seconds and Intellect almost nothing below 30 (Spirit covers a Cat's mana there) and about 2.7-3.8 / 0.2-0.4 from 40.
	- **Balance solo leveling** (against Spell Power 15): **Intellect about 1-2 to 30 and 5-7.7 from 40** (was 11-18, inflated by the "bigger pool drinks faster" assumption), Spirit about 2.5-10.4 (was 1.2-3.4), Stamina about 4.2-4.9 to 30 and 1.2-2.3 from 40 (was 1.3-2.2). A Balance Druid in trouble casts Healing Touch, which the death model now allows for.
	- **Restoration solo leveling:** mana per 5 seconds about 8-15 (was 44-109) and Spirit about 5.6-18 (was 11-53), both on the row's own scale; Stamina about 2-3 times the old value and health per 5 seconds much higher.
	- **Restoration dungeon healing:** **Spirit about 2.3-2.5 times higher** (the measured regeneration); Intellect and mana per 5 seconds about as before.
- **Shaman:** Shamans dodge from 1.7% base plus Agility at the crit rate (was a flat 5%), the caster models use the game's base Spirit, and healing yourself with Healing Wave now takes its cast time. A Shaman in trouble casts Healing Wave, which the death model now allows for.
	- **Enhancement solo leveling** (the fastest Shaman leveling build, against Attack Power 1): **Spirit about 1.8-2.4** (was 0.45-0.65), **health per 5 seconds about 2-7 from 20** (was 0.3-0.5), mana per 5 seconds about 2-5, Intellect about 0.8-2.7, Stamina about 0.7-1.2 to 25 and 0.5-0.7 to 50 (was about 0.4).
	- **Elemental solo leveling** (against Spell Power 15): **Intellect about 3.3-6.4** (was 9.4-15.3, inflated by the "bigger pool drinks faster" assumption), **Spirit about 5.5-11** (was 1.7-2.4), mana per 5 seconds a little higher, Stamina about 2-2.5, about as before.
	- **Restoration solo leveling:** mana per 5 seconds about 1.7-2.4 (was 4.5-7.9) and Spirit about 1-1.6 (was 1.1-2.7) on the row's scale; Intellect a little higher.
	- **Restoration dungeon healing:** **Spirit about 2.4-2.6 times higher** (the measured regeneration); Intellect and mana per 5 seconds about as before.
- **Holy Priest and Holy Paladin dungeon healing:** Spirit about 1.9 times higher for Priests and 2.5 times for Paladins (the measured regeneration, as for Druid and Shaman healers); Intellect and mana per 5 seconds about as before.
- The leveling weights assume the gear real players were logged wearing at levels 20-30 (Forever Logs), not our earlier estimate, which had melee weapons well under it. This moves dual-wield Fury Crit and Agility up about 20% and shooting Hunter Crit and Hit up 10-30%.
- Monster health at levels 50-60 updated to the current client (up to 10% more at 59-60).

### 🪶 Lighter Upgrade and Downgrade Arrows
- The green upgrade and red downgrade arrow images are now 64x64 (they were 2048x2048, 2.7 MB and 1.9 MB, for icons drawn at about 24-40 pixels): they look the same and take far less memory.

## 🚀 v3.2.5

### 📏 Leveling Weights From the Game's Own Ability Data (WoW Forever)
- The leveling models behind the stat weights now take every ability's cooldown, duration, cast time and cost from the Forever client. Druid, Hunter, Mage and Shaman leveling weights are rebuilt where something didn't match:
	- **Mage**: a frozen Frostbolt was charged the mana of your main spell, so Fire and Arcane valued Intellect and mana regeneration up to about 20% too high; those come down.
	- **Druid**: Cat and Bear Form cost 55% of base mana (we had 30-35%); Feral Hit and Crit come down about 8%.
	- **Hunter** (Sniper Shot's 4-second cast, Aimed Shot's 2 seconds, no Aspect of the Cheetah before 20) and **Shaman** (Rage of the Farseer on a 3-minute cooldown) move by 1% or less.

## 🚀 v3.2.4

### 🐞 Fixed: Lua Error on Login (Secret Auras)
- Logging in could show "GetAuraDataByIndex(): Auras cannot be accessed when secret while tainted by 'SharpiesGearJudge'". While your buffs are still locked by the game, Gear Judge now skips them for that update instead of erroring, and the Totem of Wrath check uses the same safe read. Thanks to **dasper** for the fix (pull request #21).

### 🎯 More Item Effects Scored (all versions)
- **Damage procs now count.** "Chance on hit" effects that deal damage (a Shadow bolt, a Fire blast, a poison or bleed over time), damage dealt to attackers when you're struck, and extra damage on every melee swing were scored as 0 unless the item had a hand-made entry, which only 4 of about 160 such WoW Forever items had. They're now scored as an estimate: the average damage of one trigger, at 1 trigger a minute for "Chance on hit", one hit taken every 3 seconds for "When struck" and one swing every 2.5 seconds for "attacks deal", turned into Attack Power at 14 Attack Power per 1 damage per second (Ranged Attack Power on a ranged weapon). Damage that also hurts you ("to both you and your target") counts half. Casters, whose profiles give Attack Power no weight, still see melee procs as worthless. The tooltip says how much Attack Power the proc counted as. Items with a hand-made entry keep it.
	- For example, "Chance on hit: Sends a shadowy bolt at the enemy causing 105 to 175 Shadow damage" counts as about 33 Attack Power.
	- Heal, shield, mana, slow, stun and armor-reduction procs are still not scored, and the tooltip still says so.
- **Bonuses against one creature type count.** "+9 Attack Power Vs Humanoids", "+81 Attack Power when fighting Undead", "+3 Spell Damage Vs Undead" and "damage done to Undead by magical spells" scored 0. They now count at the share of leveling mobs of that type: Humanoids 35%, Beasts 30%, Undead 15%, Demons and Elementals 5%, Mechanical, Dragonkin and Giants 3%.
- **Fixed: set bonus lines read as the item's own procs.** "(4) Set: Chance on…" lines were read as a proc of the item, so every piece of a set with a proc bonus said "Proc not yet modeled" although the set bonus is scored from the set tables.
- **Fixed: "+3 Daggers Skill" (WoW Forever)** and the other weapon skill lines in that form weren't read at all. They now count, at 2.5 Weapon Skill Rating per skill point like Forever's other weapon skill bonuses.
- **New WoW Forever item sets get their bonuses (WoW Forever).** The set tables are regenerated from the current client (build 1.60.1.70425). Violet Sorcerer's Vestments, Krol'dok Battlegear and Defias Enforcer's Garb had no set bonuses scored; they now do. The client moved "+X Armor" set bonuses to a new effect type in this build, which the generator now reads, so armor bonuses keep counting.

### ⚔️ Weapon Racials Removed (WoW Forever)
- **The 2026-10-15 beta patch removed Forever's weapon racials**, so Gear Judge no longer scores them. Human Sword Specialization, Orc Axe Specialization and Dwarf Mace Specialization gave extra crit with that weapon type, which made swords, axes and maces score higher for those races. Their replacements don't depend on your weapon: Human Ruthless (+2% crit), Orc Savage (+1% crit) and Dwarf Earth Fury (+2% critical damage and healing). Weapons now score the same for every race, and weapon swaps no longer list a racial under Gains or Losses.

### 🌍 Fixed: Talent-Based Weights in Other Languages (WoW Forever and Classic Era)
- **Talent adjustments now work on non-English clients.** Gear Judge reads your talents to adjust the weights (for example Ice Shards raising Crit, Natural Instinct, Summon Hawk, Bloodthirst) and to pick your leveling profile. On Forever and Classic Era it compared the English talent names with the names your game reports, so in German, Spanish, French, Portuguese, Russian, Korean and Chinese none of those adjustments applied. Talent names now use the game's own name in every language (Burning Crusade already did).
- Natural Instinct and Shifting Power are still in English in every language of the current Forever client, so Gear Judge uses the English names for them too.

### 🐾 Feral Druids Value Weapon DPS (WoW Forever)
- **Weapon DPS now counts in Cat and Bear Form.** The Forever developers confirmed on the bug tracker that forms swing your equipped weapon's DPS at the form's speed (1.0 s Cat, 2.5 s Bear), and Claw, Shred, Maul and Primal Bite use that damage too. The addon still treated the weapon as a stat stick, so a 40 DPS staff and a 20 DPS staff scored the same.
	- **Leveling (Cat, from 20) and Cat: Dungeon Leveling**: each point of main-hand Weapon DPS is worth about 9 Attack Power from the mid-20s (12 at 20), since Rip, Ferocious Bite and Rake scale off Attack Power only.
	- **Bear (10-19 and Bear leveling)**: worth 14 Attack Power, since every Bear attack swings the weapon.
	- **Cat: Raid**: Weapon DPS 14.4 (about 9.6 Attack Power), re-simulated. **Bear: Raid**: 12.1 (14 Attack Power).
	- Weapon speed still doesn't matter: the form sets the swing speed. Feral damage talents (Savage Fury, Naturalist, the crit chance talents and so on) now scale Weapon DPS along with Attack Power.
- **Rake now gains from Attack Power** (5% on its hit and each tick, measured from beta combat logs), and the Cat rotation keeps it up. Cat: Raid deals about 7% more damage in the simulator; Crit counts 5% less and Hit 10% less against Attack Power, and Intellect and Mp5 drop to almost nothing. Cat: Dungeon Leveling's Crit and Hit count 4-6% more from the 30s (Rake matters more in group fights).

### 📈 Leveling Weights Checked Against the Current Models (WoW Forever)
- Every leveling curve built from the early study data was compared with the current models, as updated for the **2026-10-15 beta patch** and on the current Talents builds. Most hold up; these were rebuilt, each from a builder in Gear Judge's model tools so the next patch can redo it (compared with 3.2.3):
	- **Feral Cat leveling (from 25)**: with Rake now scaling with Attack Power, Crit and Hit count about 11% less at 25 and 25-30% less from 30, and Agility up to 12% less. Cat: Dungeon Leveling follows.
	- **Frost Mage leveling (from 15)**: Crit was undervalued at every level, and the curve is rebuilt on the 2026-10-15 patch Mage model (Ice Lance x3 on frozen targets, Winter's Chill powering Cone of Cold). Crit counts about 21% more at 15, 1.6 times as much at 20-30, 1.35-1.5 times at 33-35, 16% more at 40 and 1.55-1.95 times from 45. Nothing else changes. Frost: Dungeon Leveling is in Frost Mage Dungeon Weights Checked Against the Logs below.
	- **Dual-wield Warrior leveling**: main-hand Weapon DPS counts about 10% more at 20-39 (off-hand alike) and Crit 6-16% more. From 40 the rows assume Bloodthirst, which now deals 45% of Attack Power, so Weapon DPS counts about 20% less with it; without Bloodthirst, Weapon DPS keeps its pre-40 value instead of dropping.
	- **Enhancement Shaman leveling (from 10)**: Crit was undervalued, and Flurry's effect on it was understated. Crit now counts 7-13% more at 10-25 and about 20% more from 30. Agility follows the melee half of that (Agility gives no spell crit): 6-10% less before 25, 10-13% more from 30. Without Flurry the gain is the smaller 10-12%. Enhancement: Dungeon Leveling follows.
	- **Retribution Paladin leveling (11-19)**: Crit counts 10% more, the same correction levels 20-29 already had.
	- **Hunter leveling (from 10)**: rebuilt on the corrected Hunter model (see Hunter Shots Checked Against the Logs below). Compared with 3.2.3, Crit and Hit count about the same up to 20; from 25 Crit counts 11-17% less and Hit 5-10% less. With **Summon Hawk**, whose hawks hit for flat damage that ignores your crit and hit, Crit and Hit count about 18% less again from 30 and 23% less from 45 (not at 25, where Arcane Shot still beats the hawk). Beast Mastery: Dungeon Leveling follows.
	- **Fire Mage leveling (from 20)**: Crit counts about 24% less at 20, 12-15% less at 25-30 and 23-27% more from 40 (frozen Ice Lance crits); Intellect up to 17% less and Mp5 15-49% less (Pyroblast kills are short, so Mp5 has little time to tick). The Mage model's kill time and Fire Blast count no longer jump around.
	- **Protection Paladin solo leveling**: Spell Power and Holy damage count 2-3 times as much at 15-45 (3.2 at 15, 3.9-4.6 at 20-35, 5.6-6.2 at 40-45, against Attack Power 1) and 9-80% more at 50-59, where the old weights already rose toward the level-60 simulation. Stamina and the survival stats are unchanged.
	- **Shadow Priest leveling**: the beta combat logs show that **damage over time crits in Forever** (Shadow Word: Pain ticks 5.6%, Mind Flay 6.4%, Starshards 7.2%; Devouring Plague about 2%), and the Priest model now crits them. Solo, Shadow Word: Pain, Starshards and Mind Blast finish most mobs, so the **wand counts far less** (9-15 at 15-25, about 0 from 30, was 51-58). Crit counts 6-33% more (13% less at 20), Hit 14-26% less up to 25 and 10-13% less from 50, **Intellect 75-83% less** (drinks restore a flat amount, so Intellect only adds crit), Shadow damage about 30% more from 40, and Arcane (Starshards) 26-46% more up to 30 and nothing from 40 (Shadowform drops Starshards). Shadow: Dungeon Leveling follows. The Shadow Focus hit adjustment is retuned to match.
	- **Discipline and Holy Priest solo leveling (Smite weights)**: a Talents plugin build that picks these weights now gets them (Gear Judge used the Shadow weights instead). In the model these builds kill with Shadow Word: Pain, Devouring Plague, Mind Blast, Starshards and the wand, not Smite, so Holy damage now counts 0, Shadow and Arcane damage 2-3.5 times as much, Crit 33-116% more, Hit 14-55% more, Spirit 1.8-3.7 times as much and Mp5 26-84% more, the wand up to 31% less and Intellect 75-87% less.
	- **Priest healer leveling** (Holy and Discipline raid and PvP builds): Intellect counts 66-92% less (flat drinks), the wand and Hit count less, Crit up to 39% more at 15-40 and 15% less at 59.
	- **Elemental Shaman leveling**: Intellect counts 19-39% less at 15-30 (unchanged within about 5% from 40), and Fire damage 22-49% more at 20-30 (Nature damage 5-9% less).
	- **Restoration Shaman healer leveling**: Intellect counts 75-94% less (flat drinks), Crit 17% more at 30 and 45-51% more from 40.
	- **Balance Druid leveling**: Crit counts 13-17% less at every level (22% at 20).
	- **Restoration Druid leveling**: Intellect counts about 90% less (flat drinks, as on the Druid dungeon healer weights) and Crit 24-36% less.
	- **Survival Hunter**: a new **Survival: Melee Dungeon Leveling** profile for Survival: Dungeon Leveling: Crit counts up to 26% and Hit up to 37% more than solo at 15-45 (less from 50), Agility 3-12% less, and Dodge, Stamina and Armor 60% less (the tank takes the hits). Solo melee Crit and Hit count 9-17% less from 40.
	- **Affliction Warlock leveling**: Shadow Mastery is now 2% a rank (the patch doubled it). Crit counts 5-30% less from 35 (about 9% more at 50) and Hit 4-19% less from 40 (5% more at 35). Affliction: Dungeon Leveling moves by under 1%.
- Talent adjustments brought up to date with the patch:
	- **Champion of the Light** adds 10% of Intellect a rank to spell damage (was counted at 20%), so Intellect counts less for Retribution Paladins with it.
	- **Mental Strength** (Priest) adds 2% Intellect a rank (was counted at 3%). **Shadow Mastery** (Warlock) is 2% a rank (was 1%). **Fire Power** (Mage) is 3 ranks.
	- **Mutilate**: off-hand Weapon DPS counts 1.2x and main-hand 0.85x of the dagger leveling weights (was 1.5x and 1.05x).
	- **Mana Tide Totem** ranks 2 and 3 arrive at 38 and 48: Restoration Shaman dungeon healer weights move by under 1%.
- Fixed: **Shaman tanks at 10-24** had their weights adjusted for a missing Stormstrike that the 10-24 weights never include, which cut Intellect to under half and Spirit by 30%. Below 25 that no longer happens.
- Not rebuilt, for want of a good enough model: Frost AoE Mage, Shaman tank and Demonology and Destruction Warlock leveling.

### ❄️ Mage and Shaman Raid Profiles Refreshed (WoW Forever)
- **Frost: Raid**: Fingers of Frost now procs when Frostbolt finishes casting rather than when it lands, worth about 1% more damage; Hit counts 2% more.
- **Elemental: Raid**: re-run on the updated simulator; Mp5 counts 4% more.

### 🌑 Shadow Priest: Raid Re-Simulated (WoW Forever)
- **Twin Disciplines now boosts Mind Flay and Shadow Word: Death**, and Shadow Word: Death crits for the Shadowform bonus. The developers fixed both on the bug tracker; the simulator had followed the old spell lists. Shadow deals about 3% more damage in the simulator.
	- **Crit** is worth about 7% more (20.7 per 1%), **Hit** about 4% more (17.2) and **Intellect** a little more; Mp5 gets a small weight (0.06). Part of the Hit and Intellect change is the simulator's earlier updates, which this re-run picks up.
	- The talent builds don't change: Shadowform needs all 30 points in Shadow first, so Twin Disciplines still comes right after it at 41.

### 🌊 Restoration Shaman: Healing Stream Totem (WoW Forever)
- **Restoration: Dungeon Leveling** now counts Healing Stream Totem on the tank from 20 to 25, before Mana Spring Totem is learned (Restorative Totems now boosts its bonus healing too, per the bug tracker). From 26 Mana Spring Totem stays the water totem, which the model rates a little higher. The weight changes are in the Shaman totals under Dungeon Healer Weights Rebuilt.
- **Restoration: Raid** is unchanged: Mana Spring Totem also restores your party's mana, and using Healing Stream instead would move the weights by less than 4%.

### 😡 Warrior Unbridled Wrath (WoW Forever)
- **Unbridled Wrath** now gives 1 rage on a landed white hit with any weapon, and never from Heroic Strike, Cleave or other abilities, matching the game. The leveling model had it on every ability hit and at 2 rage with a two-hander, so it was worth more than twice its real value.
	- **Arms: Dungeon Leveling**: Crit and Hit count 1-3% more from 50 (rage is a little tighter, so each landed hit matters more). Protection: Dungeon Leveling moves by less than 1%.
	- **Two-handed leveling with Mortal Strike**: weapon speed gets half the boost from Unbridled Wrath it did.
	- The level-60 profiles already used the correct rule and don't change.

### 🧪 Rogue Poisons Scale With Attack Power (WoW Forever)
- **Poisons now gain from Attack Power** in the Rogue models: 0.5% of your Attack Power on each Instant Poison hit and 0.45% on each Deadly Poison tick, the ratios the developers gave on the bug tracker. The simulator had them as flat damage.
	- **Combat: Raid, Combat: Raid (Daggers) and Assassination: Raid** were re-simulated. Attack Power is now worth a little more next to everything else, so Crit, Hit, Agility and weapon DPS sit 2-5% lower against it. Rogue damage is 1-2% higher overall.
	- Leveling barely changes (under 0.5%): at leveling Attack Power the poisons' scaling part is small.

### 🏰 Dungeon Tanks: Avoidance Counts Far Less (WoW Forever)
- The dungeon tank weights valued Dodge, Parry, Block, Defense and Armor by the drinking time they save the healer. Combat logs from 63 public beta dungeon runs (Forever Logs, Ragefire Chasm to Scarlet Monastery) show that time is small: healers drink while the group loots and moves on, and each 1,000 healing a pull takes adds only about half a second before the next pull. Trash also hits the tank less than the models had (healers heal about two-thirds as much per second on trash as on bosses). The tank models now use both.
	- **Protection Warrior: Dungeon Leveling** also gets the logs' ability use and a bug fix. The model counted your white damage and threat 2.5 times over, and spent its rage on Sunder Armor and a Thunder Clap every 6 seconds; logged tanks Thunder Clap about every 13 seconds and put the rest into Cleave on packs and Heroic Strike on bosses. Logged shield tanks also deal about three times the model's ability damage per swing (bigger pulls, party Thorns and Retribution Aura), so that is matched too. Compared with 3.2.3: **Hit counts 2.2-2.4 times as much** up to 30 (3.4-4 times from 40, where the logs can't check it yet), Crit 25-40% more up to 35 and 2.2-3 times as much from 40, Dodge, Parry and Defense 60-85% less up to 35, Block 50-70% less up to 35, and Block Value and Armor almost nothing up to 35. Agility counts 30-40% less up to 35. Stamina is unchanged, so for leveling speed a tank's Hit, Stamina and threat come first.
	- **Protection Paladin: Dungeon Leveling** also gets four corrections from the logs and the Redoubt tooltip: **Redoubt** is a 10% chance per hit for +20% block that ends after 10 seconds or 5 blocks (the model had it up almost all the time); a shield blocks about **15 damage at 20-26 and 22 at 30** (the model had 22-36); **Retribution Aura** deals about a tenth of a Paladin tank's damage and threat (it wasn't modelled); and tanks use **Consecration on bosses** too. Since the **2026-10-15 beta patch**, Shield Specialization gives 6% of your maximum mana back on blocks, and the model tank sits right at the edge of running out of mana through its 30s and 40s, so whatever adds mana or blocks saves a rest between pulls. Compared with 3.2.3: **Intellect counts 4-15 times as much and Mp5 6-19 times as much** from 15, **Block Rating** almost nothing up to 20, then 3-4 times as much at 25-30, 1.2-2 times at 35-45 and about 20% less from 50, and **Hit** 1.3-2.1 times as much up to 45 (23% less from 50). Spell Power and Holy damage count 21-45% less (the patch cut Consecration's spell power share), Strength up to 30% less from 45, Agility 57-95% less up to 35 and nothing from 40, and Dodge, Parry, Defense, Armor and Block Value almost nothing (each hit you dodge or parry is one block less). The beta logs don't show post-patch Paladin tank mana yet, so this part is the model's view.
	- These are leveling-speed weights for average groups. When survival matters more than speed (a weak healer, heavy pulls), wear your avoidance gear anyway.

### 🛡️ Dungeon Curves Rebuilt on the Current Warrior Tree (WoW Forever)
- The models behind the dungeon curves still used Warrior talents the October patch removed (Toughness, Boundless Rage). They now use the Talents plugin's current builds, and off-hand hit comes from Furious Precision instead of Dual Wield Specialization.
	- **Protection: Dungeon Leveling** is rebuilt on these talents together with the avoidance change above. The healer dungeon curves heal this tank too; see the next section.
	- **Arms: Dungeon Leveling**: in a group the rest of the party kills most mobs through their last 20%, so you land far fewer Executes than when soloing (the beta logs show about one per 22 swings; the model gave you one per mob, 17% of your damage). The rage goes into Cleave instead, as in the logs. Together with the dungeon gear below, Hit, Crit and Agility count 9-35% more than in 3.2.3.

### 💧 Dungeon Healer Weights Rebuilt (WoW Forever)
- **Druid, Priest, Shaman and Paladin: Dungeon Leveling** rest on a rebuilt healing model, checked against 63 public beta dungeon runs on Forever Logs (Ragefire Chasm to Scarlet Monastery, about 3,800 pulls).
	- **Downranking costs bonus healing.** Forever cuts the +Healing bonus on low spell ranks, by 5% for each level you are more than 17 levels above the level the rank is learned at (the rate players measured). The developers' October 1 notes say the same cut applies to damage and procs. The models gave every rank the full bonus, so they downranked for free.
	- **Drinks restore a flat amount**, so a bigger mana pool doesn't drink back faster. And healers drink while the group loots and moves on: in the logs the time between pulls (12 seconds typically) barely depends on how much healing the last pull took. The models made the group wait for every drink.
	- **Trash hits the tank less than the models had.** In the logs, healers heal about two-thirds as much per second on trash as on bosses; the models had every mob in a pack on the tank for the whole fight, twice the boss rate. Boss damage already matched the logs to within about 10%.
	- **Heal-over-time spells don't stack.** One Rejuvenation, one Regrowth and one Renew can be on the tank at a time. The Druid model let them be cast back to back as if each added more healing.
	- **Druid healers checked spell by spell.** Logged Druids overheal little with Healing Touch (3%, the model had 25%), carry more +Healing than the model's leveling gear (about +30 at 20 and +140 at 29), and use the most mana-efficient rank of Rejuvenation and Regrowth. They keep one Rejuvenation on the tank the whole pull, recasting it as it falls off (16-20 ticks a minute, the most one can tick), while Regrowth is up about 40% of the time. The model now does all of this: Rejuvenation is kept up first, and the rest of your casts and mana go to Regrowth and Healing Touch.
	- **Priest healers checked spell by spell.** Logged Priests overheal little (Heal 2-6%, Flash Heal under 3%, Renew 5-12%; the model had 25%, 10% and 15%) and carry about a third more +Healing than the model's leveling gear. They also keep one Renew on the tank the whole pull at a high rank, recasting it as it falls off (16-20 ticks a minute), for about a third of their healing. The model only cast Renew when it beat Forever's stronger Lesser Heal on healing per mana, which it never did. Now Renew stays up and the rest of your casts and mana go to the other heals. Renew takes the full +Healing bonus on every tick, so +Healing counts for more next to Crit, Spirit and Mp5.
	- **Shaman healers** overheal little too: Healing Wave 8% and Lesser Healing Wave 3-7% in the logs (the model had 25% and 10%). Healing Stream Totem already matched (half or more of its ticks land on players at full health).
	- Since waiting on the healer is rare, the weights now measure **how much healing you can put out per pull** with the mana you have for it: your regeneration and drinking between trash pulls, and your full pool for bosses (groups top up before a boss). Mana and throughput stats are priced on one scale, so whichever limits you counts.
- Bosses are also shorter and rarer than the models had (see the next section), which lowers Intellect further: your full mana pool only counts on bosses.
- What that does to the weights (compared with 3.2.3). In short, **Crit counts more** (2-3 times as much from the mid-40s) and **Intellect much less**: with flat drinks and shorter, mostly trash pulls, a big mana pool rarely runs dry. Spirit and Mp5 count less early and more from about 40.
	- **Priest**: Crit counts about the same up to 20, 20% more at 25 and 1.4-2.3 times as much from 30. Mp5 counts 1.3-1.5 times as much up to 20, 11-31% more at 25-40 and 1.5-1.6 times as much from 45; Spirit within about 15% up to 40 and 12-20% more from 45. Intellect counts 70-91% less, and the damage stats (wand, Shadow damage, Spell Power for damage) count less.
	- **Shaman**: Crit counts within about 11% up to 20, 19-57% more at 25-35 and 1.8-2.8 times as much from 40. Mp5 counts 1.3-1.5 times as much up to 25, about 1.6 times at 30-40 and 2-2.45 times from 45; Spirit within about 11% up to 25, about 1.25 times as much at 30-40 and 1.5-1.9 times from 45. Intellect counts 80-86% less up to 30, 37-67% less at 35-40 and about the same from 45.
	- **Paladin**: Crit counts 2.2-3.5 times as much at 10-15, 9-25% more at 20-30 and 1.6-2.4 times as much from 35. Intellect counts almost nothing (under 0.3 per 2 Healing); Spirit 19-62% less (about the same at 30-35). Mp5 counts 30-52% less at 15-25, 12-27% more at 30-40 and 14-35% less from 50.
	- **Druid**: the biggest change. Crit counts 22-92% more up to 30, about 3 times as much at 35 and many times as much from 40. Intellect counts far less up to 35 and 40-80% less from 40. Spirit counts 52-58% less up to 30 and 1.4-2.3 times as much from 40; Mp5 40-44% less up to 30, about the same at 35 and 1.8-3 times as much from 40.

### ⏱️ Dungeon Bosses: Shorter and Rarer (WoW Forever)
- The same beta logs time every pull. Trash matches the models (3 enemies at the median, about half a minute), but bosses take 15% of pulls and of fight time, not the 30% the dungeon weights assumed, and they last about 30-35 seconds, not 60.
	- **Retribution: Dungeon Leveling** changes too; see the next section.
	- The dungeon damage curves (Cat, Beast Mastery, Daggers, Enhancement, Affliction, Arms, Frost) move by 6% or less from this; their sections give the totals.
	- The healer and tank dungeon curves above include this.

### ⚔️ Retribution Dungeon Weights Checked Against the Logs (WoW Forever)
- The beta logs break each Paladin's damage down by ability (25 Retribution Paladins on bosses, 23 on trash). The model behind **Retribution: Dungeon Leveling** got three things wrong:
	- **Consecration ran nonstop.** The model let you spend your whole mana pool on every pull, so Consecration was a third of your damage on trash. In the logs it's 10%: about one cast per 22 seconds of melee on trash and one per 15 on bosses.
	- **Seal of Command procs less often**: on about a quarter of your landed swings, about 4.7 times a minute with a two-hander, not the 7 assumed.
	- **Judgement of the Crusader** was assumed on every target. Now it's used where it pays: on bosses it's worth about a fifth more damage, so the weights assume you keep it up there (the logged players mostly don't, and leave that damage behind). On trash each mob dies in about 10 seconds, and re-applying it to every mob (Seal of the Crusader, judge, back to Seal of Command) roughly cancels out its bonus, so it's left off.
	- The **2026-10-15 beta patch** also more than halved Consecration's spell power share and made Champion of the Light 10% a rank (see the talent adjustments above).
	- Compared with 3.2.3 (including the dungeon gear below): **Spell Power** counts 18% less at 19, 40-48% less at 20-45 and 30-39% less from 50; **Hit**, **Crit** and **Agility** 6-16% more below 20 and 8-17% less from 30; **Intellect** up to 62% less and **Mp5** about 42% less at 20-25. White swings carry about half your damage, as in the logs, so Attack Power and weapon damage count for more next to the rest.

### 🎒 Dungeon Gear From the Logs (WoW Forever)
- Forever Logs also records every player's gear. Across 526 characters in the beta dungeon runs, damage dealers carry better weapons and more Attack Power than the weights assumed for leveling gear: two-handers about 30% more DPS at 20-30, Warriors and Hunters about 30% more Attack Power, Rogues about 25%. Shamans and Paladins are close to the old assumption, and casters' wands, Spell Power and Healing already matched.
	- Gear is measured at 20, 25 and 30. Around 25 it is no better than at 20 for any class (past the Wailing Caverns and Deadmines blues, before Scarlet Monastery), so the weights don't assume a steady climb from 20 to 30.
	- The **dungeon** damage weights now use that gear (solo leveling keeps questing gear). Better weapons make each crit and hit worth more next to Attack Power. Compared with 3.2.3: **Daggers** Hit and Crit count 12-22% more and Agility 5-9% more. Arms', Retribution's, Beast Mastery's and Enhancement's figures are in their own sections.
	- With that gear the model's group kills mobs as fast as the logged groups (about 35 seconds a pull) without any other adjustment, which backs the numbers up. The tank weights barely move.
	- The logs stop at level 30, so past 30 the level-30 gear gap is carried forward until there are launch logs to check it.

### 🏹 Hunter Shots Checked Against the Logs (WoW Forever)
- The beta logs break down each Hunter's damage on bosses: Auto Shot about 36-40%, the pet 20-30%, Arcane Shot 10-12%, Aimed Shot and Multi-Shot 6-9% each, Serpent Sting 6-8%. The leveling model behind the Hunter weights had four things wrong:
	- **Arcane Shot and Serpent Sting scale with ranged Attack Power** (about 11% of it per Arcane Shot and 3.5% per Serpent Sting tick, measured in the logs; the game files list no scaling). The model used their flat damage, so its Arcane Shot hit for half of what players' do.
	- **Aimed Shot and Multi-Shot share one 6-second cooldown.** The model gave them separate ones.
	- **The hawks from Summon Hawk** hit for about a third of the dive bomb every 2.5 seconds and almost never crit (logged). The model had them hitting for the full dive bomb.
	- **Mana in dungeons**: drinks restore a flat amount between pulls, as in the healer models, so a bigger mana pool only pays on bosses. The model refilled 60% of your pool every pull.
	- **Multi-Shot on trash hits about 1.2 mobs, not 3.** It can chain to 3 targets, but across 2,070 logged casts on dungeon trash it hit 1.19 mobs on average, the same as on bosses: pack mobs rarely stand close enough to your target, and it isn't worth risking a nearby pack. The model fired it at every pack as if it always hit three.
- With these, the shot mix matches the logs on trash and on bosses. Since Arcane Shot and Serpent Sting now grow with Attack Power, Crit and Hit count less next to it. **Beast Mastery: Dungeon Leveling** compared with 3.2.3 (including the dungeon gear above): Crit 9-17% and Hit 14-19% more up to 25, Crit 17-24% and Hit 27-35% more from 30. Solo leveling is in Leveling Weights Checked Against the Current Models above.
- Summon Hawk still pays from 30 (about 1.6% faster leveling in the model), so the Talents builds are unchanged.

### ⚡ Enhancement Shaman Dungeon Weights Checked Against the Logs (WoW Forever)
- In the beta logs Enhancement Shamans' dungeon damage is about 45% white swings, then Stormstrike, Windfury Weapon and Fire Nova (8-14% each), shocks, Flametongue and Searing Totem. The model behind **Enhancement: Dungeon Leveling** got these wrong:
	- **Windfury Weapon from 30.** The model kept Rockbiter at every level. Windfury (2 extra swings on 20% of hits, plus 13% a rank from Elemental Weapons) does more from 30, and logged level-30 Shamans use it.
	- **Fire Nova**: Forever's Fire Nova goes off around you and hits the whole pack (3.1 mobs per cast in the logs). Players cast it about once every 40 seconds, holding it rather than pulling loose mobs, so the model does the same.
	- **Searing Totem** and a **mana budget** were missing: spells cost nothing in the old dungeon model. Mana now comes from flat drinks between pulls and a full bar on bosses, spent on the spells with the most damage per mana.
	- **Stormstrike costs a flat 125 mana on an 8-second cooldown** in Forever. The model had 6% of base mana every 10 seconds. This also moves the solo curve a little (Crit and Agility 1-3% less from 25).
- Spells now take a real share of the damage and use the same hit chance as your swings, so **Hit** counts more. The 2026-10-15 patch's cheaper Stormstrike and weaker Fire Nova are in too. Compared with 3.2.3 (including the dungeon gear above): Hit counts 1.2-1.4 times as much, Crit 7-38% more (the most at 10-25), Agility 6-10% less below 25 and 10-13% more from 30.

### 💀 Affliction Warlock Dungeon Weights Checked Against the Logs (WoW Forever)
- In the beta logs dungeon Warlocks do most of their damage with Corruption and Curse of Agony on every mob. Between DoTs they mostly use the wand: on trash about 90% of that time, on bosses about half (the rest Shadow Bolt). The model behind **Affliction: Dungeon Leveling** filled every gap with Shadow Bolt.
	- With the logged mix, Shadow Bolt's Spell Power counts for less next to your DoTs' crits. Compared with 3.2.3: **Crit** counts 5-14% more from 25; the rest is unchanged.
	- Many logged Warlocks also channel Hellfire on packs, mostly Destruction "Hellfire" builds (Hellfire 80-90% of their damage at over 50% crit). That build isn't modelled yet.

### ❄️ Frost Mage Dungeon Weights Checked Against the Logs (WoW Forever)
- In the beta logs Mages do 40-55% of their dungeon damage with area spells: Arcane Explosion, Flamestrike, Blizzard and Cone of Cold. The model behind **Frost: Dungeon Leveling** had three things wrong:
	- **Mana**: it gave you half your mana bar every pull, so bigger pools meant more spells everywhere, and you ran short on bosses. Drinks restore a flat amount between pulls (as in the healer and Hunter models), and you start a boss with a full bar.
	- **Arcane Explosion reaches the whole pack**: 3.2 hits per cast on logged dungeon trash, not the 70% of the pack the model assumed.
	- **Flamestrike** was missing. It's now an option on packs (every 8 seconds with Arcane Explosion in between), though with the mana you have between pulls Blizzard still does the most damage.
- Blizzard's ticks gain little from Spell Power, so on packs Crit counts for much more next to it. Compared with 3.2.3 (including the solo Frost rebuild above): **Crit** counts about 1.3 times as much at 15, 1.8-2.3 times at 20-35, 1.4 times at 40 and 1.6-2.4 times from 45. Intellect, Spirit and Mp5 are unchanged (they follow the solo curve).

## 🚀 v3.2.3

### ⚖️ Leftover Profiles Fixed (WoW Forever)
- **Druid Healers**: The old Healer: Moonglow and Healer: Regrowth (Crit) profiles now use the Restoration: Raid healing model. They were never modelled and counted Spell Power twice (an item's Spell Power already heals at the Healing weight).
- **Hybrid: Heart of the Wild and Priest Default**: Spell Power no longer counts twice; it now scores at the Healing weight like on the other healer profiles.
- **Mage and Warlock Default**: The fallback profile now uses the Frost: Raid (Mage) and Affliction: Raid (Warlock) weights. The old table valued Hit and Crit at about a tenth of what the simulator gives.
- **Paladin Protection: Raid**: Re-simulated with Reckoning working as beta testers found it: each proc is an instant free swing that leaves your swing timer alone (the simulator used to pull your next swing forward instead). Block chance is worth about a fifth more and Hit about an eighth more; the rest barely moves.
- **Shaman Enhancement: Raid**: Re-simulated for the new Enhancement 33 / Restoration 16 / Elemental 2 build (Talents plugin). Mana Tide Totem and Mindfulness ease the mana shortage, so Mp5 is worth less than half what it was and spell hit and crit count for less; melee Crit counts a little more. Tidal Focus already gives 5% hit, so Hit is valued as it is below the raid cap and the hit cap logic takes it down once you reach it.
- **Druid Bear: Raid**: Re-simulated for the new Bear: Raid talents (Talents plugin), with Heart of the Wild's extra Stamina now counted in the health part of the tank score. Defense and Dodge count a little more; the rest moves by 2% or less.

### 🩸 Warlock Leveling With Drain Life (WoW Forever)
- **Affliction: Solo Leveling** now assumes Drain Life fills each fight once you have Fel Concentration (level 20 in the Talents plugin's build), instead of the wand. Forever's Drain Life deals its damage and heals you for the same amount, so it is both a damage spell and most of your healing. The old weights treated it as a heal only.
	- **Wand DPS** counts for a quarter of what it did from level 20 (about 10-14 instead of 38-56). Below 20 nothing changes.
	- **Crit** counts 10-27% more (Drain Life can crit, the wand couldn't) and **Hit** 25-45% less next to Spell Power, since Drain Life grows with Spell Power. The hit cap logic still applies.
	- **Stamina, Health and Hp5** count half as much: the drain heals back most of what Life Tap and stray hits cost, so you rarely stop to eat.
	- Affliction: Dungeon Leveling is unchanged (Shadow Bolt fills there).

## 🚀 v3.2.2

### 📊 Level-60 Profiles Re-Simulated (WoW Forever)
- **Refreshed Raid Profiles**: The level-60 profiles were re-run on the current wowsims Forever simulator (the 2026-10-08 build, after a week of upstream class fixes). Warrior, Warlock, Priest and Paladin came out the same; these moved:
	- **Rogue**: Hit counts a little more for Combat (swords and daggers); Mutilate's Hit and Crit a little less.
	- **Hunter**: Summon Hawk and the Marksmanship rotation were reworked upstream. Beast Mastery wants more Hit and less Crit, Intellect and Mp5 than before; Marksmanship and Survival want more Hit and Crit.
	- **Mage**: Arcane now edges Frost in the simulator (it was 6% behind). Arcane is mana-bound with Arcane Blast stacking, so its Hit, Intellect, Spirit and Mp5 rise a lot; Fire's mana stats and Hit rise a little.
	- **Shaman**: Enhancement's rotation now casts Fire Nova, which makes it mana-bound: Mp5 is worth about seven times what it was and Intellect more, Crit a little less. Elemental is re-run too, with Hit a touch higher.
	- **Druid**: Forever's Furor refunds no extra energy, so the Cat no longer powershifts: Intellect, Spirit and Mp5 drop to almost nothing for Cat: Raid and Hit counts more. Balance's mana stats rise; Bear's avoidance, Defense and armor count a little less and Hit more.
- **Paladin Dungeon Curves**: The Protection: Dungeon Leveling and Holy: Dungeon Leveling rows were rebuilt from the leveling models after their client 70291 update (Retribution Aura cut, Reckoning lockout). Block, Intellect and Mp5 come down for the tank in the 30s and 40s; the healer's Intellect goes up a little from 40.
- The models and the simulator driver now live in the SharpiesGearJudge-SimStudio repository; the curve files say so in their header.

### ⚔️ PvP Weights (WoW Forever)
- **New: Gear for PvP**: A new option scores gear for fighting other players, at every level from 1 to 60, for open-world PvP while leveling as well as battlegrounds at 60. It's off by default. Turn it on with the checkbox at the top of the /sgj window, in Options next to Gear for Raiding, or with /sgj pvp.
	- Each profile keeps its damage stats; Stamina is priced against them (in a fight between players, 1% more health is worth about as much as 1% more damage). Stamina ends up worth about 2 Attack Power for melee, about 1.25 Spell Power for casters and about 3 healing for healers, and more at low levels, where each point is a bigger share of your health.
	- Armor, Defense and Dodge are valued by how much damage they stop, Crit counts a little more (burst decides fights), and Spirit and Mp5 a little less for damage dealers (fights are short).
	- Hit stops at the player-vs-player caps (5% melee, 3% spell) instead of sliding to the raid caps from level 50, since other players are your level.
	- Forever has no Resilience, so Stamina and armor carry the defensive side.
	- Gear for Raiding is greyed out while Gear for PvP is on (it has no effect then); your choice comes back when you turn PvP off.
- **New: PvP Realm Prompt**: The first time a realm looks like a PvP realm (you're flagged automatically in contested and enemy zones), Gear Judge offers to turn Gear for PvP on, once per realm. /sgj realm shows what it checks.
- **Rebuilt: Level-60 PvP Profiles**: The old PvP profiles were placeholder numbers on an old scale. Each one is now a copy of the PvE profile its build plays like, with the PvP model on top, and PvP profiles always use the PvP model, with or without the option:
	- Rogue: Hemo Control and Mace Specialization (from Combat: Raid), Cold Blood Burst (from Combat: Raid (Daggers)).
	- Mage: Deep Frost and Elemental (Shatter) from Frost: Raid, PoM Pyro from Fire: Raid.
	- Warlock: Nightfall / Conflagrate (from Affliction, more Fire), Destruction (Conflag) (from Destruction, mostly Fire), Soul Link (from Demonology, with a Stamina floor).
	- Paladin: Reck-Bomb (from Ret: Raid; Forever's Reckoning stores up to 4 extra attacks and releases them all on your next hit), Shockadin (from Holy: Raid, with Holy Shock's damage counted).
	- Priest: Shadow (Blackout) from Shadow: Raid; Shaman: Elemental (Burst) from Elemental: Raid; Hunter: Marksmanship Utility from Marksmanship: Raid.
- **New PvP Profiles**: Retribution for Paladins; Arms (Mortal Strike) for Warriors; Feral (Cat), Balance and Restoration for Druids; Discipline Healer for Priests; Restoration Healer for Shamans.
- **Talents Plugin Link**: A PvP build picked in the Talents plugin turns on PvP weights for that character at every level, even with the option off.
- **Auto-Detect With Gear for PvP**: With the option on, auto-detect shows the PvP profile for raid specs that have one (Retribution, Arms, Marksmanship, Frost, Shadow, Discipline, Elemental, Restoration Shaman, Feral, Balance and Restoration Druid). A Paladin with Holy Shock is read as a Shockadin even with Divine Favor or Light's Vigil taken.

### 🔀 Dual Specialization (WoW Forever)
- **Ready for Dual Specialization**: WoW Forever unlocks a second spec at level 40. Gear Judge now keeps these per spec, for each character:
	- **Gear for PvP**: a PvE main spec and a PvP second spec each score gear their own way, and switching spec switches the weights.
	- **Scoring profile**: the Active Scoring Profile choice. It used to be shared by every character on the account; now each character (and each spec) has its own, starting from the old choice if it fits the class.
	- **Gear**: the gear you last wore in each spec is remembered.
- **New: Other Spec on Tooltips**: once you have two specs, item tooltips also show if an item is an upgrade for the spec you're not in ("Secondary (Protection: Raid): +12"), scored with that spec's own talents, profile and Gear for PvP setting against the gear you last wore in it. Turn it off in Options (Show Other Spec on Tooltips). Tracked Specs work as before.
- **Which spec**: the Stat Logic page shows Primary or Secondary next to the profile name, and /sgj dualspec lists what Gear Judge reads for each spec.
- Nothing changes for characters with one spec. Dual Specialization can't be reached in the beta yet (level cap 30), so this has only been tested with simulated specs.

### 🧪 Buffs (All Versions)
- **Gear Is Judged Without Buffs**: Hit caps, tank caps and some profiles' stat thresholds read your live stats, which include food, elixirs, flasks and party buffs. A score could change when a buff landed or wore off, and stay that way until the weights were next rebuilt. They now use your gear (with its enchants, gems and set bonuses) and talents only:
	- Hit: Hit Rating comes from your gear, so hit food and other buffs no longer push you over a cap. Hit % from buffs is left out too.
	- Uncrushable: the check adds Shield Block (Warriors) or Holy Shield (Paladins) on top of your block chance, so pressing it before a scan counted it twice. An active Shield Block or Holy Shield is now taken out of your block chance first. The Crush Cap ring on the Stat Logic page is fixed the same way.
	- Relics (WoW Forever), Weaponmaster (Forever Warriors) and the attack power, spell power, healing, Intellect and mana thresholds in Era, TBC and Forever profiles leave out what buffs add.
	- Each game version has its own buff list, built from its client (Buffs_Era.lua, Buffs_TBC.lua, Buffs_Forever.lua): class buffs at every rank, totems, auras, world buffs, elixirs, flasks, scrolls and food, so the addon knows what each buff adds. Forever's changed buffs (Battle Shout, Blessing of Might, Mark of the Wild, Fortitude, its own world buffs and food) use Forever's numbers.
- **Buff Assumptions on Every Version**: the Assume Raid Buffed and Assume World Buffed options only did something on TBC. They now work on Classic Era and WoW Forever too:
	- Era and Forever presets: Full Raid (Mark of the Wild, Fortitude, Divine Spirit, Arcane Intellect, Blessings of Kings and Might, Battle Shout, Trueshot Aura, Blood Pact, Strength of Earth and Grace of Air) and 5-Player Group (Mark of the Wild, Fortitude, Arcane Intellect, Kings, Strength of Earth). Paladin blessings are assumed for the Alliance and Shaman totems for the Horde. World buffs: Rallying Cry, Spirit of Zandalar, Songflower, Warchief's Blessing (and Forever's Might of Stormwind) and the Dire Maul Tribute buffs.
	- Each buff is assumed at the rank you'd get at your level.
	- Flat buffs (Stamina, attack power, spell power and so on) are added to the stats the caps and thresholds read, and hit buffs count toward the hit caps.
	- TBC's presets also assume Fortitude, Arcane Intellect, Divine Spirit, Might, Battle Shout, Wrath of Air and Unleashed Rage in the 25-man preset, and Mark of the Wild, Fortitude and Arcane Intellect in the 10-man one. Your saved choices carry over.
- **Fixed: Percent Buffs Lowered Stat Weights (TBC)**: With raid or world buffs assumed, Blessing of Kings, Spirit of Zandalar and the like made Strength, Agility, Stamina, Intellect and Spirit on gear worth less, when each point is actually worth more with them (Kings turns 10 Strength into 11). They now raise those weights by the buff's percent, and a percent attack power buff (Unleashed Rage) raises the attack power weight. Flat attack power world buffs no longer lower the attack power weight.
- **Fixed: Wrong Spell School Read**: Some caster profiles scale spell crit or haste with your spell power, but read the wrong school: Mage profiles read Holy or Fire spell power (labelled Frost), and TBC Shadow Priest and Warlock profiles read Fire as Shadow (and Destruction Warlocks read Holy). Mages now use their highest school, Shadow profiles read Shadow and Destruction reads Fire.
- **Fixed: Classic Era Hit Talents Counted Twice**: On Era the game's hit % already includes hit talents, but Rogue (Precision), Hunter (Surefooted) and Shaman (Nature's Guidance) profiles added them again, so hit looked capped early. The warning when an item would drop a Warrior, Rogue or Hunter below the hit cap had the same problem.

### 🛠️ Beta Patch 1.60.1.70291 (WoW Forever)
- **Warriors**: The patch removed Toughness, Precision, Improved Cleave and Boundless Rage, and Dual Wield Specialization no longer gives hit (Furious Precision now raises off-hand hit only).
	- Toughness no longer raises the armor weight, and the dungeon tank leveling weights, which were modelled with 5/5 Toughness, value armor 10% less.
	- Hit is read from the game, so hit caps already work without Precision; Warriors now need all their hit from gear.
	- **Level-60 profiles re-simulated** with the current Forever simulator and the 70291 talents. The old Fury profiles assumed Precision's 3% hit, so Fury (Dual Wield) now values Hit much higher (30 to 44) and Crit and Agility a little higher; Fury (Two-Hander) gets its own Hit value (47) instead of copying Arms. Arms and the Protection profiles change only slightly (Protection: Block rating is worth less, 12.5 to 9.7).
- **Discipline Priests**: Penance heals and hits for less (its spell power share went from 28.5% to 19% per pulse) and costs more mana. Re-run through the healing model: Discipline: Raid values Intellect, Spirit and Mp5 about 8% higher and Crit a little lower, and the dungeon healer leveling weights value Intellect more from 30 (Spirit and Mp5 no longer drop out at 40-41, where the old cheap Penance made mana not matter).
- **Restoration Shamans**: Water Shield lost its 15-second cooldown, so its globes (2% mana on a heal crit) can come every 3.5 seconds, with a recast every 3 globes. Restoration: Raid values Crit about 15% lower (each extra globe now also costs recast time) and the mana stats slightly higher; the dungeon healer leveling weights change most around 35-45.
- **Protection Paladins**: Retribution Aura does a third less damage per hit (20 at the top rank, was 30) and Reckoning can give an extra attack at most once every 1.5 seconds. Re-run through the farming, dungeon tank and raid tank models:
	- Protection: AoE Farming: getting hit pays less, so the stats that let you pull bigger packs count for less against Spell Power (Stamina 1.65 to 0.95, Block 58 to 31, Dodge and Parry 29.5 to 21.4, Defense 7.4 to 5). It's still the fastest farming build, about 12% slower than before.
	- Dungeon tank leveling: Block rating is worth 15% less from 31 (it feeds Reckoning); the rest is unchanged.
	- Protection: Raid is unchanged: against one boss Reckoning rarely procs faster than the new limit (threat and Block within 3% in the simulator).
- **Caster Leveling (early spell ranks)**: The patch rescaled the early ranks of the main nukes and heals (less damage growth per level, some bigger bases): rank 2 of Frostbolt, Fireball, Shadow Bolt, Wrath, Smite and Lightning Bolt lost 8-17% at levels 6-13, while Frostbolt, Fireball and Lightning Bolt ranks around levels 20-35 gained 8-17%. Checked against each class's leveling model, where it matters Spell Power changes against the other stats:
	- Mage leveling: Spell Power and spell damage are worth 10% more around level 10.
	- Balance Druid leveling: 7% more around level 10.
	- Elemental Shaman leveling: 5% less from level 20 to 30, where Lightning Bolt hits harder.
	- Priest leveling: Smite's change doesn't move kill speed (the early levels run on the wand and Shadow Word: Pain), but the stronger Lesser Heal makes healing yourself cheaper, so Intellect, Spirit and Mp5 count up to 25% less from level 10 to 20 for Shadow and solo healer leveling. The dungeon healer leveling weights also take the new Lesser Heal and Heal: Intellect a little lower up to 25, Spirit, Mp5 and Crit a little higher.
	- Warlocks (who level on damage over time) and Enhancement Shamans change by less than 5%, so their weights stay.
- **Druids**: Predatory Instincts is now Natural Instinct. Its crit damage bonus still raises Cat and Bear crit weights, and its new healing part (spell healing +12.5% of Intellect per rank) makes Intellect worth more for any profile that values healing.

### 🐛 Bug Fixes
- **Fixed: Classic Era Weapon Damage Didn't Count**: Era profiles value a weapon's damage per second, but the addon read it from the tooltip under a different name, so on Era a weapon's DPS was worth nothing: weapons were compared on their stats and racial bonuses only, and a much stronger white weapon could show as a downgrade. Weapon and wand DPS now count on Era (WoW Forever and TBC were not affected). Alt upgrades in the Roster plugin use the same fix.
- **Fixed: Dual Wield Weapons Compared With the Wrong Hand**: For a character holding a one-hander in each hand, a new one-hander was always compared with whichever equipped weapon scored lower, usually the off hand, even when it would be far better in the main hand (where weapon damage counts most). It's now judged in the hand where it gains the most, and the tooltip adds a line for the other hand ("In the off hand: +6.5").
- **New: Item Score on Tooltips**: Judge's Score is your whole character's score with the item on, so it reads the same on every item you wear and barely moves between two items. A new Item Score line under it shows the item's own score in its slot (its stats, projected enchant and gems, and weapon bonuses), and when comparing, the score of the item you wear there ("Item Score: 58.2 (worn: 25.8)").
- **Projected Enchant on Worn Items**: With Enchant Mode on Project Best, the item you're wearing is scored with the best enchant for its slot too, but only the item you were comparing showed which enchant that was. The worn item's tooltip now shows it as well, marked "(already on it)" when the item has it, so you can see which enchant to get.
- **Fixed: Classic Era Racial Weapon Skill**: The +5 weapon skill racials (Human swords and maces, Orc axes, Dwarf guns, Troll bows) added a fixed 20 to 60 points to every matching weapon at every level, more than a level-14 weapon's whole damage. They're now worth 5 points of the profile's own Weapon Skill value (or a tenth of its Hit value per point for profiles without one, about what +5 skill does against mobs of your level).
- **Fixed: Healers Counted Spell Power Twice**: On WoW Forever an item's Spell Power heals as well as damages, so its healing is scored at the Healing weight and the Spell Power weight only counts the damage. The raid healer profiles (Holy and Discipline Priest, Holy Paladin, Restoration Shaman and Druid) and the dungeon healer leveling weights set Spell Power as high as Healing, so a point of Spell Power counted twice and damage-only Spell Damage counted as healing. Spell Power now scores the same as Healing for healers, and Spell Damage counts only as much as the damage healers actually deal. Most visible on enchants: a Restoration Druid was offered Zandalar Signet of Mojo instead of a healing shoulder enchant.
- **Fixed: Classic Era and TBC Healers Counted Spell Power Twice**: The same problem on Classic Era and TBC. "Damage and healing" gear heals one-for-one, and its healing already counts at the Healing weight, but these healer profiles gave it a Spell Power weight on top, so it scored up to twice as much as +Healing gear: Era Holy Paladin (Raid) and the Priest's Pre-BiS Healer leveling profile; TBC Holy Paladin (Illumination), Priest Circle of Healing and Discipline (Pain Suppression), and the Priest's starting profile (which keeps a small damage value until your spec is known). Spiritual Guidance now values its Spirit bonus at both damage and healing, so Holy Priests' Spirit doesn't lose that value.
- **Fixed: Classic Era Weapons Judged by Their Stats Only**: 24 Era profiles had no weapon damage weight, so weapons were compared on their stats alone (a green sword with Agility could beat a much stronger raid sword): every Rogue raid and PvP profile and most Rogue leveling brackets, Warrior Fury (Dual Wield), Fury/Prot, the Warrior leveling brackets from 21 to 51, Paladin Retribution, Shaman Stormstrike and the Enhancement/Restoration hybrid, plus the Paladin, Rogue and Warrior starting profiles. They now value weapon damage like the rest of Era's profiles.
- **Fixed: Other Era and TBC Weights**: an audit of every Era and TBC profile and leveling bracket found and fixed:
	- Rogue Strength missing from 10 Era profiles and TBC's Subtlety PvP profile (it gives Rogues attack power).
	- Single-school damage worth more than Spell Power, which covers every school: Era Fire Mage and Fire Warlock leveling; TBC Retribution and Protection AoE leveling (Holy), Shadow (Raid) and Elemental (Raid).
	- TBC Priest healer leveling (52-70) counted "damage and healing" gear twice, like the raid healers.
	- Staves and other melee weapons were scored at a caster's wand weight in Era caster leveling and in TBC Mage and Priest profiles.
	- TBC Bear leveling valued Strength below its attack power (2 attack power in Bear Form).
	- Era and TBC Warrior tank profiles and Era Paladin tank profiles didn't value armor.
- **Fixed: Fallback Profiles (WoW Forever)**: The profiles used before a spec is detected had a few wrong weights: Paladins and Shamans valued weapons by their stats only (no weapon damage), Shaman and Druid Strength counted half (it gives them 2 attack power), and Paladin and Shaman Agility counted as if it gave them attack power (it doesn't).
- **Fixed: Weapon Damage Enchants for Casters**: With Enchant Mode on Project Best, casters were offered weapon damage enchants such as Lesser Striking, because the enchant was valued at their wand's weight. Weapon enchants now score like the weapon slot they go on, so casters get stat or spell power enchants instead.

---

## 🚀 v3.2.1

### 🧩 Item Sets & Procs (WoW Forever)
- **Forever Set Data Rebuilt**: Forever was still using a copy of the Classic set list. It now uses all 532 item sets from the Forever client itself, built straight from the game's data so it can be regenerated after each patch.
	- 55 Forever-only sets are now recognized, including Rotmender's Raiment, Stormcloth Regalia, Blessed Plate, Manaflare Regalia, The Spiritcaller, the Grovekeeper sets and the new spec PvP sets.
	- 60 sets whose bonuses changed in Forever (Defias Leather, all nine Dungeon Set 1 sets, the PvP sets and more) now score their Forever bonuses instead of the Classic ones.
	- Bonuses that are plain stats (Stamina, Attack Power, spell power, hit, crit, mana per 5 and so on) score exactly. Procs and class bonuses get an estimate based on the set's item level, counted as Spell Power for casters and healers or Attack Power for melee. Resistance, run speed, threat and spell penetration bonuses aren't scored.
	- Violet Sorcerer's Vestments, Krol'dok Battlegear and Defias Enforcer's Garb are recognized, but the client doesn't hold their bonuses yet, so they have no bonus score.
- **Fixed: Set Bonus Hit and Crit Overvalued**: Set bonus stats skipped the rating conversion that item stats get, so on Forever a hit or crit bonus counted 10–14 times over (Devilsaur Armor's 2-piece alone was worth more than most items). Set bonus stats are now scored exactly like item stats in every game version, which also gives healers credit for spell power bonuses.
- **Fixed: Items in Two Sets**: A few items are listed in two sets (an old and a remade copy). Which set they counted for depended on load order; they now count for the set the item itself names.
- **Procs Checked Against Forever**: The proc and use-effect list was checked against Forever's reworked items.
	- Neltharion's Tear, Drake Fang Talisman, Thunderfury and Flurry Axe had a fixed score that replaced their whole score. They now score from their own stats; Thunderfury adds its lightning proc as weapon damage.
	- Use-effect trinkets with stats (Slayer's Crest, Restrained Essence of Sapphiron, Eye of the Dead) and use-only trinkets (Talisman of Ephemeral Power, Earthstrike, Jom Gabbar, Zandalarian Hero Charm, Diamond Flask) now add their average effect on top of their stats instead of a fixed score.
	- Zandalarian Hero Charm pointed at the wrong item (Royal Seal of Eldre'Thalas). Diamond Flask uses its Forever effect (+20 Strength after a heal).
	- Kiss of the Spider scores from its stats; its haste isn't weighted on Forever.
	- The TBC sets and procs, which never ran on Forever, are gone from the Forever file.

### 🧩 Item Sets & Procs (Classic Era & TBC)
- **Set Data Rebuilt for Era and TBC**: Era and TBC shared one hand-made set list, and much of it was wrong. Each game now has its own file built from its own client (Data_Sets_Era.lua with 476 sets, Data_Sets_TBC.lua with 307 sets), replacing Data_Sets.lua.
	- In the old list, 86 of the 163 TBC sets had wrong items, many of them made-up item numbers: every Tier 6 set, nearly every arena set from Season 1 to 4, all the level-70 honor sets, and the Khorium Ward, Faith in Felsteel, Burning Rage and Doomplate sets. Their bonuses never counted.
	- 11 Classic sets had wrong items: the Rank 12–14 Pursuit, Vestments and Sanctuary sets were mixed up, the four Rank 7–10 Champion's and Legionnaire's sets were random items, and "High Warlord (Plate)" used TBC items.
	- Every set now scores its real bonuses for that game: Era bonuses in Era's units (Devilsaur Armor is 2% hit, it was counted as 32), TBC bonuses as ratings (Devilsaur Armor is 20 hit rating). Procs and class bonuses get the same item-level estimate as Forever.
- **Procs Checked Against the Era and TBC Clients**: The same fixed-score problem existed here. Neltharion's Tear, Drake Fang Talisman, Thunderfury and Flurry Axe now score from their own stats.
	- Use-effect trinkets now add their average effect on top of their stats, with values from each client: Diamond Flask is +75 Strength, and on TBC Kiss of the Spider (200 haste rating), Mind Quickening Gem (331 spell haste rating) and Badge of the Swarmguard (up to 1200 armor ignored) use their TBC effects.
	- Zandalarian Hero Charm pointed at the wrong item.
	- TBC: Darkmoon Card: Madness, Skyguard Silver Cross and Airman's Ribbon of Gallantry now score from their stats instead of a fixed score that ignored them, and Bangle of Endless Blessings adds its mana proc to its stats.

### ✨ Enchants (All Versions)
- **Enchant Lists Rebuilt**: The enchants the addon suggests (and subtracts from an item's stats) came from one hand-made list shared by every game version, and much of it was wrong. Each game now has its own list built from its client (Enchants_Era.lua with 101 enchants, Enchants_TBC.lua with 182, Enchants_Forever.lua with 136), replacing the enchant sections of Database.lua and Database_Forever.lua.
	- Era and Forever were offered TBC enchants that don't exist there (Mongoose, the Glyphs, the Aldor and Scryer shoulder inscriptions, TBC bracer and boot enchants), which inflated projected scores at level 60.
	- Many entries had the wrong stats for their ID (one ID was listed twice with different stats, so the second silently replaced the first), so the current enchant was often subtracted wrongly when comparing items.
	- Each list holds only enchants the game can really apply: Enchanting recipes plus enchant items such as armor kits, arcanums, scopes, shoulder inscriptions and spellthreads, each on the slots the game allows. Forever's own enchants are included, among them the new armor kits, necklace enchants and Mighty Spell Power.
	- Stats match each enchant's tooltip. Chance-on-hit enchants (Crusader, Mongoose, Executioner, Fiery Weapon and the like) count an estimated average instead of their full proc.
	- Suggestions skip enchants above your level (recipes become suggestions about 10 levels before their natural level, since enchants have no level requirement) and class-only enchants for other classes, such as the Zul'Gurub idols. Ring enchants are left out because only Enchanters can use them.
	- Enchant stats are now scored like item stats, so Forever ratings convert properly and healers get credit for spell power enchants.
- **Fixed: Two TBC Item Bonuses on the Wrong Items**: Gorehowl was credited with Don Santos' Famous Hunting Rifle's attack power proc, and Spiteblade with a proc it doesn't have.

### 🧹 Dataminer Removed (WoW Forever)
- **Dataminer Removed**: The beta dataminer is gone: the `/sgjminer` command, the loot and quest-reward recording, its export window and the item history log. The Roadmap now gets Forever quest rewards from foreverchanges.pro instead (Roadmap 3.1.0), so nothing needs recording in game any more.
	- Anything it recorded is cleared from your saved data the next time you log in, and the SGJ_History saved variable is no longer kept.
	- `/sgjsave` stays; its prompt now says "Save addon data to disk?".

### 🗡️ Weapon Racials in Tooltips (WoW Forever)
- **Racial Shown in Gains and Losses**: When a weapon swap gains or loses a weapon racial, the tooltip now lists it under Gains or Losses, for example "Sword Specialization (Crit) -2%" when a Human swaps a sword for a mace. The score already counted it; now you can see why a weapon with better stats is only a small upgrade, or none. Covers Human Sword Specialization (2%), Dwarf Mace Specialization (1%) and Orc Axe Specialization (1%), including a two-hander clearing your off hand.

### ⚙️ Options (All Versions)
- **New Option: Shield Tanks: No Two-Handers**: On by default, under Comparison Logic. With a Protection Warrior or Paladin profile, or a Shaman tank profile, two-handers are never shown as upgrades, even while you're holding one. Before, a shield tank already wielding a two-hander still saw other two-handers as upgrades. Turn it off to compare two-handers normally when you aren't using a shield. The Roadmap follows the same option.

### 🔌 For Plugins (All Versions)
- **Weapon Bonuses for Your Other Characters**: Class and racial weapon bonuses (racials, Weaponmaster, Hack and Slash, the TBC weapon specializations) can now be worked out for a character other than the one you're logged in on. The new Roster plugin uses this to score weapons for your alts. Your own scores don't change.
- **Relic Bonuses for Your Other Characters**: Librams, idols and totems can now be valued for a class other than the one you're logged in on. The Roster plugin uses this to score relics for your alts. Your own scores don't change.

### ⚖️ Stat Weights (Classic Era & TBC)
- **Fixed: Survival Hunter Leveling Weights (TBC)**: Survival Hunters from 41 to 59 got no stat weights at all, so every item scored 0. They now use the Survival leveling weights for 41-51 and 52-59.
- **Fixed: Paladin and Warrior Weights at Levels 1-20 (TBC)**: Paladins and Warriors at 1-20 got no stat weights, so nothing was ever shown as an upgrade. They now use the level 1-20 leveling weights.
- **Fixed: Elemental and Restoration Shaman at 41-51 (TBC)**: Elemental and Restoration Shamans at 41-51 were judged with the Enhancement weights. They now use their own Elemental and Restoration weights for that range.
- **Fixed: Druid Leveling Weights (Classic Era)**: Balance Druids below 41, Restoration Druids below 52 and Bear Druids at 1-20 got no stat weights. They now use the Feral leveling weights for those levels until their own spec's weights start.
- **Fixed: Retribution Paladins with Blessing of Kings (Classic Era)**: Retribution Paladins who took Blessing of Kings at 60 got no stat weights. They now use the Retribution weights.
- **Fixed: Spell Critical Strike Worth Nothing (Classic Era)**: Spell Critical Strike was worth 0 for Balance Druids and Elemental Shamans at 52-59. It now counts.
- **Fixed: Spell Haste Worth Nothing (TBC)**: Spell Haste Rating was worth 0 in the leveling weights for Druids, Paladins, Priests, Shamans and Warlocks. It now counts.
- **Fixed: Block Rating Worth Nothing for Tank Shamans (TBC)**: Block Rating was worth 0 in the tank Shaman leveling weights. It now counts.
- **Fixed: Fel Domination Not Detected (TBC)**: The Soul Link leveling check couldn't see Fel Domination. Warlocks who take Fel Domination now get the Soul Link leveling weights.
- **Fixed: Error for Regrowth Druids (Classic Era)**: Restoration Druids on the Regrowth profile could get a Lua error once their bonus healing went over 500. That no longer happens.
- **Fixed: Armor Ignored While Leveling (TBC)**: Every class's leveling weights had an armor value that the level-by-level blend dropped, so armor counted for nothing from level 21 on. It now counts in every leveling bracket.
- **Fast Weapons Preferred Again (TBC)**: Rogues (off hand, for poisons), Fury and dual-wield Warriors (off hand) and Enhancement Shamans while leveling are meant to favour faster weapons, but the scorer could only reward slow ones, so that preference never applied. A faster weapon now scores higher by the profile's amount per second of speed (a 1.4 dagger over a 2.6 sword in a Rogue's off hand is worth up to about 5 points), and the main-hand preference for slow weapons is unchanged.
- **Fixed: Armor in Feral Leveling 52-59 (Classic Era)**: The Druid leveling weights for 52-59 had no armor value at all (it was stored under a stat name no item has). Armor now counts there like in the brackets before it. Bear weights already counted armor and are unchanged.

### ⚖️ Stat Weights (WoW Forever)
- **Fixed: Paladin Starting Profile**: Before the addon knew your spec, Paladins got Stamina weighted far above everything else and Hit and Crit almost ignored. That profile now matches the other classes (Stamina 0.5, Hit 20, Crit 12, Weapon Skill 13).
- **Fixed: Heart of the Wild Druid Profile**: Strength, Stamina, Armor and Weapon Skill were worth almost nothing next to the healing stats in the "Hybrid: Heart of the Wild" profile. They are now scaled the same way as the healing stats, so the old feral/healing balance is back.

### 🔎 Tooltip Reading (Classic Era & TBC)
- **Fixed: Mana and Health Per 5 on Gear Scored Nothing**: "Equip: Restores 5 mana per 5 sec." (and health) showed "Proc not yet modeled" and added 0 to the score. It now counts as Mp5 / Hp5 in every language.
- **Fixed: Enchant Check Removed Random-suffix Stats**: An unenchanted "of Strength"/"of the Bear" item could have its suffix stats mistaken for an enchant and removed (Bracers of Strength lost their +5 Strength). The enchant check now only looks at the item's real enchant.
- **Fixed: Dodge, Parry, Block and Holy Damage Lines Scored Nothing**: "Increases your chance to dodge an attack by 1%", "...parry an attack...", "...block attacks with a shield by 2%", "Increases the block value of your shield by 20" and "Increases damage done by Holy spells and effects by up to 10" are now read.

### 🔎 Tooltip Reading (TBC)
- **Fixed: Feral Attack Power Counted as Normal Attack Power**: "Increases attack power by 140 in Cat, Bear, Dire Bear, and Moonkin forms only" was read as +140 Attack Power, so feral staves looked great to Warriors and Hunters. It is now Feral Attack Power.
- **Fixed: "The Casual" Gem Mode Dropped Your Gems**: With gem mode 2, the gems already in an item were taken out of its score instead of kept. They are kept now and only empty sockets get suggested gems.
- **Fixed: Wrong Hit Caps with Raid Buffs Assumed**: The spell hit cap was worked out as 252 rating instead of 202 and the ranged hit cap as 199 instead of 142. Both are right now, and low levels no longer treat hit as capped.
- **Fixed: Error after /sgjwipe with Buffs Assumed**: Turning on Assume Raid/World Buffed after a wipe raised an error on every score. Fixed.

### 🌍 Translations (All Languages WoW Forever Ships In)
- **Every Language Complete**: Gear Judge is now fully translated into every language WoW Forever launches with: German, Spanish (Spain and Latin America), French, Brazilian Portuguese, Russian, Korean and Traditional Chinese. **New:** Korean, Traditional Chinese and Latin American Spanish (before, Latin American Spanish clients got English). The existing languages were missing about 150 strings each (the newer options, the What's New lines and more), now filled.
- **Official Game Names**: Talent, spell, dungeon and zone names come from the game client's own translations, so they match what you see in game. Enchant names in tooltips now come from the game in your language too (the enchant's recipe or item name).
- **Fixed: Tooltip Reading in Other Languages**: The tooltip lines Gear Judge reads (weapon damage per second, armor, block, damage range, cooldowns, "Use:", "Equip:", "Chance on hit:", set and socket bonuses) are now built from each client's own wording. Before, many didn't match in the translated clients (for example French writes "Armure : 120"), and some used capital letters, which never match because tooltip lines are compared in lower case.
- **Fixed: Talent Detection in Other Languages**: The talent names Gear Judge looks for (for talent-based weight changes) are now the game's own names in every language, so talents are detected on non-English clients.
- **Fixed: Decimal Commas**: Tooltip numbers written with a decimal comma ("1,5") are now read correctly.
- **Fixed: Word Order**: Gear Judge now works out which part of a tooltip line is the number and which is the stat name, so languages that put them in a different order than English (Korean, Chinese, Portuguese, Spanish) are read correctly.
- **Fixed: Temporary Effects in German and Russian**: The words that mark an "Equip:" effect as temporary ("for 10 sec") were damaged for German and Russian, so temporary effects could be scored as permanent stats. Rebuilt for every language.
- **Fixed: A Few English Words in Other Languages**: The "Defense", "Hit", "Uncrushable" and "Stat" labels, the hit cap modifier names (Heroic Presence, Improved Faerie Fire, Draenei in Raid) and the "Successfully imported" message are now translatable.
- **More Text Translated**: The "Forever Edition" login line, the "(Saved)" tag on tracked-spec tooltip lines, and the /sgj hitcheck and /sgj talents output can now be translated.
- **Fixed: Korean Protection Names**: Korean names the Warrior Protection tree 방어 and the Paladin one 보호, but Gear Judge used one word for both classes' Protection profiles, so one class always saw the other's name. Each class now sees its own.

### 🖼️ Window
- **Open Tab in the Title**: The header next to the version always read "Laboratory", whichever tab was open. It now shows the open tab's name (Weapon Thunderdome, Receipt, Stat Logic, Roadmap, Roster and so on).

### ⚡ Performance
- **Fixed: Update Throttles**: Two throttles that should hold back repeated updates never worked, so a burst of events (opening bags, a vendor or a profession window, or the server sending item data) ran a full update for every single event. Each burst now runs one update.
- **Less Work When Items Load**: When the server sends item data, Gear Judge no longer throws away every item's stats and rescores everything. Items whose data hasn't arrived yet are no longer stored half-read, so only those get read again. The open quest, vendor and profession windows and the bag overlays refresh once per burst, and only if they're visible.
- **Bag Changes**: Moving or looting items no longer clears every saved tooltip score, only the weapon scores (they depend on which weapons are in your bags).
- **Gear Swaps**: Swapping a whole gear set no longer saves your baseline once per slot. It saves once, half a second after the swap, and waits until combat ends if you're fighting. The automatic save no longer clears item stats or prints the "Locked in" line (the Save button still does).
- **Faster Tooltips**: Item tooltips redraw five times a second while you hover. The stat-name shortening and colouring now remembers lines it has already done instead of searching every stat name again. Set bonus checks look only at the sets you wear instead of all 500+.
- **Fewer Needless Recalculations**: Gear Judge no longer clears its weights on bag, ammo or durability changes and on party members' gear. It only clears tooltip scores on a form change when your form actually changed, and only when weights are rebuilt if your profile really changed.
- **ElvUI and Baganator Bags**: ElvUI bag overlays no longer update while the bags are closed. Baganator refreshes once per burst of gear, level and talent changes.

### 🐞 Bug Fixes
- **Fixed: Receipt List Not Updating**: The Receipt list didn't refresh when your bags changed.
- **Fixed: Wrong Scores for Copies of an Item**: Saved tooltip scores were stored by item number, so two copies with different random suffixes, enchants or gems could show each other's score.
- **Fixed: Wearable Armor After Level 40**: Whether you can wear mail or plate is now checked again when you level up.
- **Fixed: Unwearable Items Counted as Wearable**: An item checked before the game had loaded its data was remembered as wearable for the rest of the session. The check now waits until the item has loaded.
- **Fixed: Wrong Item Matched After Loading**: An item that finished loading could refresh the tooltip of a different item whose number starts the same way (item 123 matched item 1234).
- **Fixed: Socket Bonus Colour Check**: Only the red part of a socket bonus line's colour was read.
- **Fixed: Blank Tooltip With Careful Aim**: A Hunter's Careful Aim could throw an error and leave the tooltip blank when no ranged attack power was listed yet.
- **Fixed: Doubled Stat Names in Tooltips**: With Simplify Stats on, a stat name could be shortened twice when one name holds another: a weapon's "(8.3 damage per second)" line read "(8.3 Weapon Weapon DPS)". The shortening now finds every stat name in the original line first, longest first, so each word is replaced once ("Ranged Attack Power" no longer has its "Attack Power" part shortened on its own either).
- **Fixed: Old Scores After a Level-Up**: After a level-up, bag arrows and tooltips kept comparing against the scores your gear had at the old level. Levelling up now refreshes every saved score, so weights, rating values and enchant/gem suggestions for the new level apply right away.
- **Fixed: Some Items with a "Use:" Effect Scored Nothing for It**: Items whose Use effect has a hand-made estimate (such as the Manual Crowd Pummeler's haste burst or the Emerald Owl's mana) never had that value added to their score. It now counts, once.
- **Fixed: Relic Stats Counted Twice**: Some librams, idols and totems added their stats twice. They now count once.
- **Fixed: Party-Aura Items Read the Wrong Number**: "...of all party members within 30 yards by up to 62" (Atiesh) was read as 30. The "by up to" amount is used now.
- **Fixed: "Unique-Equipped" Showed as an Unmodeled Effect**: The line was treated as an Equip effect and flagged "Proc not yet modeled". It is now ignored.
- **Fixed: Pawn and Sixty Upgrades Imports Lost Some Stats**: Pawn's SpellDamage, school spell damage (Fire, Frost, Shadow, Arcane, Nature, Holy), SpellHit, SpellCrit, SpellHaste and Hp5 weights were dropped, and on Forever an imported weapon DPS weight scored nothing. They are all read now, including profiles you imported before.
- **Fixed: Weapon Speed Read Wrong in Some Languages**: German, French, Spanish, Portuguese and Russian tooltips write "2,60", which was read as 2. The decimal is read now.
- **Fixed: Item Data Could Get Stuck Incomplete**: A tooltip that hadn't loaded (or had protected text) was saved as an item with no stats until reload. Such scans are no longer saved and are read again next time.
- **Fixed: Wrong Spirit/Intellect/Agility in Some Estimates**: Relic values and the Spirit regen estimate used your naked stats instead of your stats with gear. They use your full stats now.
- **Fixed: Worn Rings, Trinkets and Off-Hand Weapons Compared with Themselves**: Hovering a ring, trinket or dual-wield weapon you were wearing showed "vs." your other ring (or weapon) and an Upgrade or Downgrade, scored as if you wore two copies of it. It now shows "* EQUIPPED *" like every other worn item. A second copy in your bags is still compared against your other slot.
- **Fixed: Relic Tooltips Shortened**: Compact Equip was meant to leave librams, idols and totems alone, but it never recognized them, so their Equip lines could be shortened or rewritten. Relic text now stays as the game writes it.
- **Fixed: Weapon Pairing Lists Missing in Other Languages**: When a one-hander is scored together with a weapon from your bags ("w/ ..."), the tooltip shows separate Item and Combined gains and losses. That only worked in English; it now works in every language.
- **Fixed: Crit from Agility and Intellect in Forever Tooltips**: On Forever, the crit you gain from Agility and Intellect was added to the Gains/Losses list as a percent next to Crit Rating, so it barely showed (20 Agility added "1" instead of about 14 rating). It is now converted to Crit Rating using your class's real Agility and Intellect per 1% crit at your level. Display only; scores didn't change.
- **Fixed: Use Effects Counted Twice in the Item Lists**: An equipped item's Use effect (for example a mana-per-5 trinket) was added twice to the "Item Losses" list when you compared a replacement. Display only; scores didn't change.
- **Fixed: /sgj jc Needed a Reload**: Toggling the Jewelcrafter setting with /sgj jc kept showing gem projections from before the change until something else cleared the scores. Scores now refresh right away.
- **Fixed: RestedXP Check Error**: The startup check for RestedXP's own gear tips could error when RestedXP's settings had no profiles yet.
- **Fixed: Characters With the Same First Name (Forever)**: WoW Forever names have two parts ("Super Sharpie"), but Gear Judge told characters apart by first name only, so characters sharing one (Sharpie Hustlegear, Sharpie Windfield…) shared their saved spec gear and talents in Secondary Specs & Baselines. Each character now uses its full name. Saved data carries over the first time you log in.
- **Fixed: Bag Arrows after Changing Scoring Options**: Changing the scoring profile, Enchant Mode, Gemming Logic, Gem Quality, Shield Tanks: No Two-Handers, any buff assumption or Gear for Raiding left the bag arrows (and Baganator's arrows and `upgrade` search) showing the old verdicts until something else refreshed them. They now update right away.
- **Fixed: Errors after /sgjwipe**: After `/sgjwipe`, turning on Assume Raid Buffed or Assume World Buffed caused an error on every score until a reload. The wipe now puts every default back straight away, and its message is translated.
- **Fixed: Raid and World Buff Presets Out of Sync**: Picking a buff preset didn't tick or untick its Assume ... Buffed box, and ticking the box didn't change the preset shown. Each box and its preset now always match.
- **Fixed: Delete Custom Profile Message**: Deleting an imported profile showed a popup saying "Profile imported successfully!" and the profile list still showed the deleted name. The popup now says the profile was deleted, and the list shows Auto-Detect.
- **Fixed: Weapon Thunderdome Shift-Click Added Items Twice**: Shift-clicking an item into the Weapon Thunderdome filled two slots with it. It now goes in once.
- **Fixed: Score Breakdown Window Jumped Back to the Center**: After dragging the score breakdown window, opening another breakdown snapped it back to the middle of the screen. It now stays where you put it.
- **Fixed: ElvUI Bag Arrows Ignored the Show Bag Upgrade Arrows Option**: With ElvUI bags, turning Show Bag Upgrade Arrows off left the arrows on screen, and option changes didn't redraw them. Turning it off now clears them, and they refresh with the other bag addons.
- **Fixed: Secondary Specs Rows Overflowing**: In languages with longer words (French, German, ...), the Save Profile button text and the saved score spilled out of the Secondary Specs & Baselines card. The buttons now size to their text and the status moves under the buttons when it won't fit beside them.
- **Fixed: Show Only via Shift Key Looked Usable While Tooltips Were Hidden**: The option was only greyed out after clicking Hide Tooltip Verdict, not when the settings opened with tooltips already hidden. It is now greyed out whenever Hide Tooltip Verdict is on.
- **Fixed: Untranslated Text in Stat Logic and /sgjsave**: The Stat Logic ring tooltips' modifier names (talents and racials) and the Druid "Cap reduced by" line, plus the `/sgjsave` popup and its combat warning, were always in English. They now use the translations.

## 🚀 v3.2.0

### 🖼️ Window Redesign
- **Bigger Window**: The main window is now 900×700 (was 650×650), so its tabs have more room. It still opens at its normal size and scale every session.
- **Receipt Redesigned**: The Receipt tab is laid out in three columns.
	- **Left**: your profile, your total score, and your alerts as a list ("2 missing enchants", "1 better item in your bags"). Click an alert to make the slots it refers to flash.
	- **Middle**: your character, with your gear slots down both sides and the weapons underneath, like the character pane. Each slot shows its score beside it (no box when there is no score), and empty slots show the usual slot art. Clicking a slot still opens its score breakdown.
	- **Right**: your weighted stat totals in a single list wide enough for long stat names, up to 24 stats (was 14). Before, long names overlapped their values.
- **Protocol Redesigned**: The settings tab has a list of its sections on the left; click one to jump to it, and the list follows as you scroll. Import Pawn String and Export Data sit at the bottom of that list.
	- The options are in boxed sections in two columns (Interface Options and Tooltip Visuals on the left; Comparison Logic, Buff Assumptions and Character Profile on the right), so most of them fit without scrolling.
	- Secondary Specs & Baselines runs across the full width underneath, so long profile names no longer run under the Save Profile button.
	- The Delete button for imported profiles now sits under the profile dropdown as "Delete Custom Profile", with a tooltip saying it only removes profiles you imported.
- **Stat Logic Redesigned**: Your scoring profile and the cap rings (hit, defense and the like) now sit in a column on the left, two rings to a row. A note under the profile says when the auto-detected profile is uncertain. If the profile has no caps to track, the column says so.
	- The stat weight bars run the full width of the rest of the window, so each bar's one-line explanation no longer runs into the weight number. Hover a bar for the full explanation and the math.
- **Fixed: Stat Logic Refresh Errors**: The profile line and the weight bars shared one pool of reused widgets, so a refresh could hand the profile text to a bar, which raised an error. The profile line now has its own text.
- **Fixed: Missing Stat Explanations**: After a refresh, a weight bar could lose its explanation line if the bar had last been used for a stat without one.
- **Weapon Thunderdome Redesigned**: The six weapon setups sit in the middle, Set 1 on the left and Set 2 on the right.
	- Each setup shows its name on its own line and its score beside the weapon slots, so long names no longer run into the score. Empty slots show weapon or off-hand slot art to match the setup.
	- The left column shows which profile is scoring the weapons and how to use the tab, with a Clear All button (was a small X in the corner).
	- The right column shows the winner and a ranking of every setup that has weapons in it, with the winner in green.
- **Fixed: Duplicate Settings**: Opening the window right after logging in could build a second copy of the settings on top of the first. The settings are now rebuilt in place.
- The new text is translated for German, Spanish, French, Brazilian Portuguese and Russian.

### 📊 Stat Logic Rings (All Classes)
- **Rings Follow the Profile's Role**: The cap rings are picked from the profile itself (its name says tank, healer, caster or melee) instead of guessed from its weights. The guess went wrong for many profiles, checked across all 600 profiles in Era, TBC and Forever:
	- Retribution and Protection Paladins on Forever got caster rings (Spell Hit, Spell Power), because they weight Spell Power above Attack Power.
	- Holy Paladins and Priest healers got caster rings with Spell Hit, and Restoration Shamans and Druids got melee rings (Hit, Expertise).
	- Tanks without a big Defense weight got melee rings: Protection: Solo Leveling Warriors on Forever, Era Leveling: Tank and Fury-Prot Warriors, Era and TBC Shaman tank leveling, and Era Bear leveling.
- **Healer Rings (new)**: Spell Crit, Healing and, on TBC, Spell Haste.
- **Forever Tanks**: Defense, Crush Cap, then Dodge, Parry and Block (Bears: Defense, Dodge, Hit), then Hit. Up to six rings, two to a row. Below level 50 the Defense ring shows your defense with no target, since tanks aim for 440 only from 50.
- **No Haste or Expertise on Era and Forever**: those ratings don't exist there, so their rings are gone.
- **Forever Hit and Defense Targets**: The rings use the same targets as the gear scores: hit 5% (spell 3%) while leveling, sliding to 9% (spell 16%) from 50 with Gear for Raiding on, and defense sliding to 440. Your current hit comes from the same place the scores read it, plus Arcane Focus, Elemental Precision, Shadow Focus or Holy Precision where the profile uses them. Before, the rings used TBC's targets and conversions.
- **Era Hit and Defense**: Era gear gives a flat "+1% hit" and "+Defense" instead of ratings, so the rings now read your hit and defense from the game. Before, they only counted talents.
- Shield Block counts toward the Crush Cap from level 16, when Warriors learn it (was 10).

---

## 🚀 v3.1.2

### ✨ All Classes (Forever)
- **Level-60 Weights Rebuilt**: Every class's level-60 weights were worked out with its builds' own talents. DPS and tank profiles come from the wowsims Forever simulator (tanks from its tank mode: threat, damage taken and effective health); healer profiles from our healing model, since the simulator can't heal, in which healers downrank as they do in game; farming profiles from rough models. Talents the simulator or model already ran no longer adjust these profiles a second time; they still adjust the leveling weights. PvP and hybrid profiles are unchanged unless noted below.
- **Profiles Named After the Talent Builds**: Every class's profiles now carry the Talents plugin's build names (for example "Arms: Raid", "Holy: Dungeon Leveling"), so the profile list and the plugin agree. The names are translated for German, Spanish, French, Brazilian Portuguese and Russian. If you had picked an old profile by hand, it still works under its new name with "(old profile)" added.
- **Dungeon Leveling Profiles**: Most classes get Dungeon Leveling profiles beside their Solo ones. For damage dealers the tank takes the hits, so Stamina, armor and the other survival stats count for less than half their solo value. For healers, your rest between pulls is what slows the group, so healing and the mana stats lead and damage stats count for little. Each is used when you pick it (for example through a Talents plugin Dungeon Leveling build); otherwise you keep your solo profile.
- **Leveling Weights Follow More Talents**: Each class's leveling weights were checked level by level against the fastest solo leveling build for that class, and the talents those builds take that the weights ignored, or assumed too early, now adjust them (listed under each class).

### ⚔️ Warrior (Forever)
- **Level-60 Weights**:
	- **Arms: Raid** (was "PvP: Arms"): Hit is worth more than Crit until you reach the hit cap, since a miss also costs rage and Overpower procs need hits. Weapon DPS counts for more than before, because Mortal Strike and Overpower add weapon damage on top of your swing.
	- **Fury: Raid (Dual Wield)** and **Fury: Raid (Two-Hander)**: Crit now counts more than Hit, and an off-hand weapon's DPS is worth a third of the main hand's (was half).
	- **Protection: Raid** (was "Tank: Deep Protection"): dodge, parry and block were missing before and now lead with Defense and armor; Hit and Crit carry the threat. Against Stamina, armor is worth about 1.7 times its old value against boss hits.
	- **Protection: AoE Farming** (new): a Protection Warrior farms packs of level-60 mobs faster than Arms or Fury, because it takes a third of the damage and hardly needs to eat. Avoidance and block come first, then Crit and Strength. The raid Defense and crushing-blow targets don't apply to this profile.
	- Talents already in these profiles: Impale, Two-Handed Weapon Specialization, Bastion.
- **Profiles**: Arms: Raid, Protection: Raid and Protection: AoE Farming at 60; Arms and Protection Solo Leveling and Dungeon Leveling while leveling (dual wield keeps its own Fury: Dual Wield Leveling profile).
- **New Dungeon Leveling Profiles**:
	- **Arms: Dungeon Leveling**: Enrage and the damage-taken talents don't change your weights.
	- **Protection: Dungeon Leveling**: the healer's rest between pulls is what slows a group, so dodge, parry, Defense and armor are worth about twice their solo value. Your threat on the kill target holds once Defensive Stance is up.
- **Leveling**:
	- Deflection and Blood Craze (you take less damage, so Armor, Dodge, Parry, Spirit and Hp5 are worth a little less), Enrage, and Anger Management and Unbridled Wrath (more rage, so Arms values weapon speed more from 40) now adjust your weights.
	- From level 40, Crit is worth about 18% less and Agility about 15% less on the Arms leveling weights, after checking them against a model of Arms leveling that matches the simulator at 60.
	- Fixed: Arms leveling counted Unbridled Wrath as a 100% chance at 5/5 for its extra rage. It's 12% per rank (60% at 5/5), so its boost to weapon speed from 40 is about a third smaller.
- **Fixed: Spec at Level 60**: A level-60 Warrior is now scored by Shield Slam or the tree with the most points, then Mortal Strike or Bloodthirst. Before, any Warrior with Defiance and Bloodthirst, or Defiance and Improved Tactical Mastery, was scored as a tank, even a Fury or Arms DPS who had dipped into Protection; and a two-hander Fury Warrior without Improved Slam got the dual-wield weights. Fury now picks dual wield or two-hander from the weapon in your off-hand.

### 🛡️ Paladin (Forever)
- **Level-60 Weights**:
	- **Retribution: Raid**, from the simulator, run with the Retribution: Raid build and its seal-twisting rotation (Twist of Light: Seal of Righteousness before each swing, then Seal of Command, so every swing carries both seals). White hits count double that way, so Crit is worth more than three times its old value and Hit leads every stat; Spell Power and Intellect are worth about twice as much, Agility counts more, and Spell Hit is scored (with its own cap). Holy damage is scored for the first time; Weapon DPS keeps its value. Talents already in it: Divine Strength, Divine Intellect, Champion of the Light.
	- **Holy: Raid**, from the healing model: a Paladin healer is short of mana, so Intellect and Mp5 now count for more than +healing per point, and Spirit counts too. Crit was overrated, and Stamina (worth five times +healing before) no longer lets tank plate outrank healing gear.
	- **Protection: Raid**, from the simulator's tank mode, run with the Vanguard build. Dodge and parry (missing before) lead, with Defense and armor; block counts for less, since it only takes your Block Value off each big boss hit. Threat is about half Holy and half melee, so Spell Power, Hit and Crit count, and Attack Power, Strength and weapon damage little. A boss fight doesn't run a tank out of mana, so Intellect and Mp5 count for little.
	- **Protection: AoE Farming** (was "Farming: Protection AoE"), from a model of AoE farming at 60 (15-20 normal mobs with Consecration, Holy Shield and Retribution Aura, which now adds 10% of your spell power per hit). Spell Power is now the top stat, followed by block, dodge, parry, Defense and Stamina. Block Value, Intellect and Mp5 count for little when farming normal mobs, and the raid Defense and crushing-blow targets no longer apply to this profile.
- **Profiles**: Retribution: Raid, Holy: Raid, Protection: Raid and Protection: AoE Farming at 60; Retribution, Holy and Protection Solo Leveling and Dungeon Leveling while leveling.
- **New Dungeon Leveling Profiles**:
	- **Holy: Dungeon Leveling**: Intellect, Mp5 and Spirit lead; crit and damage stats count for little. The existing Holy leveling weights become Holy: Solo Leveling.
	- **Protection: Dungeon Leveling**: until about 40 your threat holds the group back, and a Paladin's threat is mostly Holy, so Spell Power is worth several times Attack Power; from 50 the healer's rest is the limit, so dodge, parry, block and Defense lead. Stamina stays where it was.
	- **Retribution: Dungeon Leveling**: Consecration on packs and Judgement of the Crusader on bosses; Crit and Agility count a little more than solo.
- **Leveling** (each leveling build was also run in the simulator at 60 in leveling-style fights, and the weights now meet those results at 59, fading in from 45; the simulator only runs at 60, so lower levels keep the earlier model):
	- **Retribution**: Crit is worth about 15% more and Hit about 8% more from level 20 (Judgement of the Crusader and Retribution Aura findings). From 45, Hit, Crit and Agility rise further (Judgement of Command rolls on the melee table, so melee hit and crit carry over to it) and Spell Hit is scored. Solo Spell Power counts about a quarter more by 59; dungeon Spell Power had been rated almost twice too high and now counts about 40% less.
	- **Protection**: Improved Seal of Fury (its mana return makes Intellect and Mp5 worth much less, about half from 25 to 35), Benediction and Holy Conduit, Reckoning (extra attacks on block), and Improved Righteous Fury and Iron Creed (less damage taken) now adjust your weights. From 45, Solo Leveling's Spell Power counts much more (about 2.7 times by 59: your Holy damage kills packs), block about half as much and Crit a third more; Dungeon Leveling's dodge, parry, block and Defense already matched the simulator, and its Spell Power counts about 40% less and Crit about twice as much.
	- **Holy**: crit is scaled down from level 30 so it meets the level-60 value.
- **Fixed: Spec at Level 60**: A level-60 Paladin's weights now follow the tree with the most points. Before, a Retribution Paladin without Repentance was scored with the Holy healer weights; a Retribution Paladin who took Holy Shock (a common Retribution 30 / Holy 21 build) was scored as the PvP Shockadin; and a Holy healer without Sacred Duty was also scored as the PvP Shockadin. The Shockadin weights now apply only to a Holy Paladin with Holy Shock and no healing talents.
- **Fixed: Retribution Switching to Healer Weights While Leveling**: Retribution builds take Divine Intellect and Reverence for mana from about 45, which switched them to the Holy healer leveling weights. The healer weights now start from talents only a healer takes: Healing Light, Spiritual Focus, Illumination, Divine Favor, Infusion of Light or Light's Vigil.

### 🗡️ Rogue (Forever)
- **Level-60 Weights**:
	- **Combat: Raid** (swords, was "Raid: Combat Swords"): Crit is worth about three times its old value and now sits level with Hit, and Agility counts a little more. An off-hand weapon's DPS is worth a quarter of the main hand's (was half).
	- **Combat: Raid (Daggers)** (was "Raid: Combat Daggers") and **Assassination: Raid (Mutilate)** (was "Raid: Seal Fate"): the same changes; Mutilate hits with both weapons, so its off-hand weapon counts for more.
	- Talents already in these profiles: Lethality.
- **Profiles**: Combat: Raid at 60; Combat: Solo Leveling and Combat: Dungeon Leveling while leveling (daggers and Subtlety keep their own Combat Daggers: Solo Leveling and Subtlety: Solo Leveling profiles).
- **New Dungeon Leveling Profile**: **Combat: Dungeon Leveling**, for daggers in a group, where you stand behind the mob and can Backstab.
- **Leveling**: Malice, Ruthlessness, Relentless Strikes and Murder now count as damage talents, and Combat Rogues without Improved Eviscerate no longer get credit for it.
- **Fixed: Spec at Level 60**: A level-60 Rogue is now scored by the tree with the most points and the weapon in your main hand. Before, any Rogue with Seal Fate got the Seal Fate weights, even a Combat Rogue who had taken it, and a Combat Rogue with daggers got the sword weights unless they had Puncturing Wounds. Combat now picks the dagger weights from a dagger in your main hand.

### 🏹 Hunter (Forever)
- **Level-60 Weights**:
	- **Beast Mastery: Raid** (new): the strongest Hunter spec in Forever, about 19% ahead of Marksmanship, mostly thanks to Summon Hawk. It runs short of mana, and Careful Aim turns your Intellect into Attack Power, so Intellect and Mp5 now rank above Agility.
	- **Marksmanship: Raid** (was "Raid: Marksmanship (Standard)" and "Raid: MM (Surefooted)") and **Survival: Raid** (was "Raid: Deep Survival"): Crit is worth about three times its old value and sits level with Hit; Intellect is worth several times more (mana and Careful Aim). Survival is now scored as the shooting build the simulator runs, with Agility first.
	- The PvP, Nightfall and Dire Maul profiles are unchanged.
- **Profiles**: Beast Mastery: Raid at 60; Beast Mastery: Solo Leveling and Beast Mastery: Dungeon Leveling while leveling (melee Hunters keep Survival: Melee Leveling).
- **New Dungeon Leveling Profile**: **Beast Mastery: Dungeon Leveling**.
- **Leveling**: Unleashed Fury, Ferocity and Frenzy make your pet a bigger share of your damage, so your own Agility, Attack Power, Crit and Hit are worth a little less (about 4% at 39, 9% at 59).
- **Fixed: Spec at Level 60**: A level-60 Hunter is now scored by the tree with the most points. Before, almost every Hunter got the Marksmanship weights, including Beast Mastery Hunters.

### 🔮 Mage (Forever)
- **Level-60 Weights**:
	- **Frost: Raid** (was "Raid: Frost (Winter's Chill)" and "Raid: Frost (Arcane Power)"): the strongest Mage spec in Forever. Crit is worth about four times its old value; in a three-minute raid fight a Frost Mage doesn't run out of mana, so Intellect counts for less (mostly its crit).
	- **Fire: Raid** (was "Raid: Deep Fire") and **Arcane: Raid** (new): Fireball's mana cost makes Intellect, Spirit and Mp5 count for Fire; Arcane spell damage is scored for Arcane.
	- **Frost: AoE Farming** (was "Farming: Frost AoE"), from a rough model of Blizzard pack farming at 60: Blizzard gets little from Spell Power next to its base damage, and drinking is a big part of each pull, so Crit, Intellect and Mp5 now count for a lot more against Spell Power.
	- Talents already in the raid profiles: Ice Shards, Piercing Ice, Fire Power, Arcane Mind.
- **Profiles**: Frost: Raid, Fire: Raid, Arcane: Raid and Frost: AoE Farming at 60; Frost: Solo Leveling, Frost: AoE Leveling, Frost: Dungeon Leveling and Fire: Solo Leveling while leveling.
- **New Dungeon Leveling Profile**: **Frost: Dungeon Leveling**: Blizzard and Cone of Cold on packs make Crit worth about a third to half more than solo.
- **Leveling**: Frost Channeling now lowers mana costs for single-target Frost Mages too, not only AoE Mages, so Intellect, Mana, Spirit and Mp5 are worth about 15% more at 3/3.
- **Fixed: Spec at Level 60**: A level-60 Mage is now scored by the tree with the most points (AoE farming builds and the PvP builds are still recognised by their talents). Before, a Fire Mage without Combustion and every Arcane Mage got the Frost raid weights, and a Frost Mage with Ice Barrier but no Winter's Chill got the PvP weights.

### ✝️ Priest (Forever)
- **Level-60 Weights**:
	- **Shadow: Raid** (was "DPS: Shadow (PvE)"), from the simulator, where Shadow does about 35-60% more damage than Smite. Hit is worth about a third less than before, Spirit and Mp5 no longer count (a raid fight never runs a Shadow Priest dry) and Intellect counts for less.
	- **Holy: Raid** (was "Healer: Deep Holy") and **Discipline: Raid** (was "Healer: Disc (Power Infusion)"), from the healing model; the two used to share one set of weights. Mp5 is now worth about four times its old value and Intellect over twice; Discipline values Crit far more (about four times), because its crits shield through Divine Aegis.
	- **Shadow: Multi-DoT Farming** (new), for Shadow Word: Pain and Devouring Plague on packs of 4-5 mobs. The pack hits you the whole time, so Stamina leads with the mana stats. From a rough model.
	- Talents already in these profiles: Shadowform, Darkness, Spiritual Guidance, Spiritual Healing, Mental Strength. The PvP and Power Weaving profiles are unchanged.
- **Profiles**: Shadow: Raid, Holy: Raid, Discipline: Raid and Shadow: Multi-DoT Farming at 60; Shadow: Solo Leveling, Shadow: Dungeon Leveling, Healer: Leveling, Healer: Dungeon Leveling and Smite: Solo Leveling while leveling.
- **New Dungeon Leveling Profiles**: **Shadow: Dungeon Leveling** and **Healer: Dungeon Leveling** (from the healing model, healing a tank through dungeon pulls).
- **Leveling**:
	- Shadow: Hit was rated nearly worthless from level 19 because Shadow Focus was counted against all spells; only Shadow spells are capped now, so Hit keeps value for the wand and Starshards. Also fixed: wand and Spirit values doubled at 36-39 for Shadow Priests without Shadowform, Wand Specialization ignored at 49+, and Spirit Tap and Meditation not adding together. Shadow Weaving, Improved Mind Blast and Improved Shadow Word: Pain now count.
	- Healers are found sooner: Divine Aegis and Prayer of Mending now also switch a leveling Priest to the healer weights, so a Discipline healer is recognised from Divine Aegis instead of keeping the Shadow weights until the 50s.
- **Fixed: Spec at Level 60**: A level-60 Priest is now scored by Shadowform, then Prayer of Mending (Holy) or Penance / Power Infusion (Discipline), then the tree with the most points. Before, a Shadow Priest with Shadowform but neither Shadow Weaving nor Blackout got the healer weights.

### 💀 Warlock (Forever)
- **Level-60 Weights**:
	- **Demonology: Raid** (was "Raid: Master Demonologist"): the Demonic Pact build, the strongest Warlock spec in Forever (about 19% ahead of Affliction).
	- **Affliction: Raid** (was "Raid: Affliction (SM/Ruin)") and **Destruction: Raid** (was "Raid: Destruction (DS/Ruin)").
	- For all three, Crit is worth about four times its old value and Hit about half (it was rated far above Crit); Shadow damage is scored separately from Fire, and Intellect and Stamina count for less (a three-minute raid fight never runs a Warlock dry). Talents already in them: Ruin, Pandemic, Shadow Mastery, Malediction, Agonizing Flames, Demonic Embrace. The PvP profiles are unchanged.
	- **Demonology: AoE Farming** (new), for Rain of Fire / Hellfire pack farming with Soul Link. Hellfire burns you for as much as each enemy and Life Tap pays for mana in health, so Stamina leads, then Fire damage and mana stats. From a rough model.
- **Profiles**: Demonology: Raid, Affliction: Raid, Destruction: Raid and Demonology: AoE Farming at 60; Affliction: Solo Leveling, Affliction: Dungeon Leveling, Demonology: Solo Leveling and Destruction: Solo Leveling while leveling.
- **New Dungeon Leveling Profile**: **Affliction: Dungeon Leveling**.
- **Leveling**: Improved Life Tap (Stamina worth more, Intellect less). Demonology leveling now counts Soul Link's real damage sharing (Armor and Stamina worth less) and its 3% damage, and only credits Demonic Knowledge for the ranks you have.
- **Fixed: Spec at Level 60**: A level-60 Warlock is now scored by Demonic Pact or the tree with the most points. Before, every raid profile required Ruin, so a deep Affliction or Demonology Warlock without Ruin fell back to the generic default weights, and any Soul Link Warlock without Demonic Pact got the PvP tank weights.

### ⚡ Shaman (Forever)
- **Level-60 Weights**:
	- **Enhancement: Raid** (was "DPS: Enhancement"), from the simulator: the two-hander build, the strongest Shaman spec in Forever. Hit is worth about twice its old value and Crit nearly four times, Intellect now counts (Mental Dexterity turns it into Attack Power, and the shocks need the mana), and so does Spell Power (Flame Shock, Earth Shock and Lightning Shield).
	- **Elemental: Raid** (was "DPS: Elemental (PvE)"), from the simulator. Elemental runs out of mana in Forever, so Hit is now worth about half its old value, and Intellect (about four times), Spirit and Mp5 count for more. Nature and Fire damage are scored separately.
	- **Restoration: Raid** (was "Healer: Deep Restoration"), from the healing model. Water Shield gives mana back on heal crits, so Crit is worth about half again its old value; Intellect and Mp5 about twice.
	- **Tank: AoE Farming** (new), for pack farming with a one-hander and shield: Rockbiter with Spirit Weapons, Fire Nova, Magma Totem and Lightning Shield on about 4 mobs. Stamina, avoidance and the mana stats lead. From a rough model. A level-60 Shaman tank (Anticipation with Spirit Weapons) now uses it.
	- Talents already in these profiles: Ancestral Knowledge, Toughness, Mental Dexterity, Mental Quickness, Elemental Fury, Concussion, Purification, Healing Way. The PvP, totem-support and hybrid profiles are unchanged.
- **Profiles**: Enhancement: Raid, Elemental: Raid, Restoration: Raid and Tank: AoE Farming at 60; Enhancement: Solo Leveling, Enhancement: Dungeon Leveling, Elemental: Leveling, Restoration: Leveling, Restoration: Dungeon Leveling and Tank: Dungeon Leveling while leveling.
- **New Dungeon Leveling Profiles**: **Enhancement: Dungeon Leveling** and **Restoration: Dungeon Leveling** (from the healing model, healing a tank through dungeon pulls).
- **Leveling**: Improved Stormstrike's mana regen while casting now raises Spirit for Enhancement, not only for Shaman tanks.
- **Fixed: Spec at Level 60**: Any Elemental Shaman with a point in Eye of the Storm was scored with the PvP weights; the best raid build takes two points of it to reach Elemental Fury. The PvP weights now need all three points. A Shaman without Lava Burst, Riptide, Rage of the Farseer or Stormstrike now gets the weights of the tree with the most points instead of the healer weights.
- **Fixed: Enhancement Switching to Elemental Weights While Leveling**: An Enhancement Shaman who took the Elemental shock talents (Convection, Call of Flame, Reverberation) was moved to the Elemental leveling weights. Stormstrike now keeps them on the Enhancement weights.

### 🐾 Druid (Forever)
- **Level-60 Weights**:
	- **Cat: Raid** (was "DPS: Feral Cat"), from the simulator. Agility now edges Strength (it was rated well below), Crit is worth more than twice its old value, and Intellect and Mp5 count (Shifting Power turns mana into Energy).
	- **Balance: Raid** (was "DPS: Balance (Boomkin)"), from the simulator. Starfire does most of the damage, so Arcane damage counts for most of Spell Power's value. Hit is worth about half its old value and Crit about half again more.
	- **Restoration: Raid** (was "Healer: Deep Restoration"), from the healing model. Most Druid healing comes from heal-over-time spells, which can't crit, so Crit is worth about half its old value; Spirit (it barely counted before) and Mp5 now lead.
	- **Bear: Raid** (was "Tank: Feral Bear"), from the simulator's tank mode. Agility, Strength and Crit now count (they were missing); Dodge, Hit and Defense count for less and Armor about a third more. Dire Bear Form multiplies your armor so much that the simulator stops counting more past about 5,000.
	- Talents already in these profiles: Heart of the Wild, Living Spirit, Vengeance, Moonfury, Genesis, Gift of Nature, Naturalist, Predatory Instincts, Savage Fury. The older healer and hybrid profiles are unchanged.
- **Profiles**: Cat: Raid, Balance: Raid, Restoration: Raid and Bear: Raid at 60; Feral Cat: Solo Leveling, Cat: Dungeon Leveling, Bear: Dungeon Leveling, Balance: Leveling, Restoration: Leveling and Restoration: Dungeon Leveling while leveling.
- **New Dungeon Leveling Profiles**: **Cat: Dungeon Leveling** and **Restoration: Dungeon Leveling** (from the healing model, healing a tank through dungeon pulls).
- **Leveling**: Sharpened Claws, Leader of the Pack and Nature's Majesty (more crit makes Attack Power, Strength and Hit worth more), and Shredding Attacks and Rend and Tear (more damage) now adjust the Cat weights.
- **Fixed: Feral Switching to Balance or Healer Weights While Leveling**: A Cat Druid with Nature's Reach (hit for every form) was moved to the Balance leveling weights, and one who filled a tier with Nature's Focus to the healer weights. Nature's Reach no longer marks Balance, and Shifting Power keeps a Druid on the Cat weights.

### 🐛 Bug Fixes
- **Lua Error on Druid Idols (Forever)**: Looking at a Forever idol whose value depends on your spec, such as Windcharged Leaf, caused a Lua error (Helpers.lua:816, "bad argument to 'pairs'"). Fixed. Librams, idols and totems on Forever (and TBC) were also being counted twice when scored; they now count once, for your spec. Thanks to dasper for the report.
- **What's New Window on Era and TBC**: When an update only changes WoW Forever, the window now says so instead of opening with an empty list.

### 🛠️ For Testers
- **Leveling Weights Split Into One File per Class (Forever)**: The Forever leveling weights used to live in one file, `Classes/Forever/LevelingCurves.lua`. They're now split into one file per class in `Classes/Forever/Curves/` (`Warrior_Curves.lua` to `Druid_Curves.lua`), plus `Curves_Attach.lua`, which loads them. A change to one class's weights can no longer touch another class. The weights themselves are unchanged. If you copy files by hand instead of replacing the whole folder, delete the old `LevelingCurves.lua` and make sure the new `Curves` folder is there, or the leveling weights won't load.

---

## 🚀 v3.1.1

### ✨ Improvements
- **Support for the new Talents Plugin (Forever, still in development)**: Gear Judge can now take its leveling role and level-60 profile from a build chosen in the new Sharpie's Gear Judge [Talents] plugin. For example, picking a Protection tank build gives you the tank weights from your first talent point, before the build's marker talents would otherwise switch you over. Automatic detection is unchanged when no build is chosen, and a manually chosen profile still wins.
- **Forever Beta Patch (2 October) Talent Changes**:
	- Warrior: Crits from basic attacks now give 75% more rage, so every Warrior leveling profile values Crit about 15-16% higher and Agility about 7-13% higher (tanks least, since most of their Agility value is dodge and armor).
	- Warlock: Soul Harvesting was renamed Soul Harvest. Gear Judge now finds it again, so its mana regen bonus and the Affliction leveling profile see it.
	- Paladin: Holy Shield's +30% block chance (was 20%) now counts toward being uncrushable, and the Protection leveling weights from 40 rate Block Value about 27% higher and Intellect about 13% higher, since you block (and so get Shield Specialization mana) more often. Redoubt's smaller block bonus (4% per rank, was 6%) lowers the Block Value it adds. Champion of the Light now converts 20/40/60% of Intellect to spell damage (was counted at 11% per rank), so Retribution Intellect is worth more with it.
	- Druid: Tiger's Fury was removed, so the Howling Idol (Tiger's Fury cooldown) no longer scores. Bear Form crits now give 75% more rage, so Bear leveling weights value Crit about 17% higher and Agility about 7% higher (more rage means more Mauls). Cats who take the new Shifting Power talent (mana into Energy) now value Intellect and Mp5: Intellect goes from about 0.3 to 1.0 at level 30 and from 0.17 to about 0.55 at 59, and more with Natural Shapeshifter.

### 🐛 Bug Fixes
- **Forever Leveling Weights Now Load**: The Forever client loads the plain `SharpiesGearJudge.toc`, not the `_Forever` one, and that file didn't list the per-spec leveling curves from v3.1.0. Forever characters were still scored with the older level-band weights. The curves now load, along with every weight update since.

---

## 🚀 v3.1.0

### ✨ Improvements
- **Rebuilt Forever Leveling Weights for All 28 Specs**: Every Forever leveling spec now has its own weight curve, with keyframes every 5 levels from 10 to 59 (and at level 1 for each class's default spec). Weights blend level by level between keyframes, and keyframes also sit on the levels where something changes, such as Cat Form at 20 or a key talent tier. Each spec was worked out from what it can actually use at each level:
	- the talents it can reach by then, from Forever's current talent trees;
	- the spells and ranks it has learned;
	- the stats that actually drop on Forever gear at that level;
	- the Forever client's own per-level tables for crit per Agility, crit per Intellect, and mob health, damage and armor.

	Each curve was checked for math and game timing, then against every other class for consistency, and the review's findings were applied (one survival unit for tanks, one regen rule for melee, one Hp5 rule for tanks, one Agility model for casters, Flurry and healer regen talents handled the same way everywhere). Stats now rise, fall or drop off as they gain or lose value: a ranged Hunter's Crit is worth 2.4 at level 10 and 16.8 at 59, and a stat that stops mattering fades to zero instead of holding its early value. Profile names and the profile list are unchanged; each profile now shows the weights for your exact level.
- **Forever Leveling Weights Follow Your Talents (about 80 talent hooks)**: The curves are built for a typical build at each level; your actual talents now adjust them. Around 45 new talent hooks were added and 35 existing ones corrected, across all nine classes. A few examples:
	- Warrior: Deep Wounds, Dual Wield Specialization, Raging Blows, Shield Slam, Weaponmaster's mace and sword branches, and the Mortal Strike gate with the Spearing Strike, Bloodthrill and Improved Slam speed hooks for Arms builds that skip it.
	- Paladin: Vengeance, Two-Handed and One-Handed Weapon Specialization, Illumination, Reverence, Holy Shield, Redoubt, Shield Specialization's Block Value and mana side, and a Seal of Command hook for builds still on Seal of Righteousness at 20+.
	- Hunter: Efficiency, Resourcefulness, Bestial Discipline, Rapid Recuperation, Lone Wolf (petless builds value Stamina and melee more), Barrage, Deadly Aspects and Improved Tracking.
	- Rogue: Dual Wield Specialization, Mutilate, and Hack and Slash's sword and mace branches.
	- Priest: Meditation, Spirit Tap, Wand Specialization, Mind Flay, Divine Aegis, Penance and Prayer of Mending, and a restore for Priests who reach 40 without Shadowform.
	- Mage: Improved Frostbolt, Wand Specialization, Arcane Meditation and Frost Channeling.
	- Warlock: Soul Harvesting and Fel Vitality.
	- Shaman: Mindfulness, Improved Stormstrike, Spirit Weapons (no Parry value without it), and hooks that undo the baked Stormstrike, Shamanistic Focus and Flurry for builds that don't have them. Lava Burst's school split is reversed if you skipped it.
	- Druid: Natural Shapeshifter, Predatory Strikes (Cat and Bear), Savage Fury and Predatory Instincts now apply to Bears too, and Reflection follows your actual rank.

	Every crit talent now also moves the primary stat that carries crit (Agility for melee, Intellect for spells), using the client's crit-per-point tables for your class and level. Where a profile assumes a talent nearly everyone takes (Flurry for Enhancement and dual-wield Fury, Reflection, Reverence, Mindfulness, Shadowform), a hook now removes that assumption for players without it.
- **Forever Hit and Tank Caps Follow Your Level (Gear for Raiding)**: Hit caps now match what you're fighting. While leveling that's 5% melee/ranged and 3% spell hit against same-level mobs. From level 50 the targets slide toward the raid caps (9% hit, 16% spell hit), reaching them at 60, so you can gear toward raiding in your 50s. Tanks get the same slide toward 440 Defense, and shield tanks (Warriors, Paladins and Shamans) are checked for being uncrushable from 50 (102.4% avoidance and block, counting Shield Block or Holy Shield). A new **Gear for Raiding** option in Protocol (on by default) turns the slide off if you won't raid. `/sgj hitcheck` shows your hit, where it comes from, and your current targets.
- **Forever Relics Are Rated**: All 25 of Forever's new librams, idols and totems now score for the specs that use them. So do the 19 Classic relics Forever kept unchanged, such as Idol of Ferocity, Libram of Light, Totem of Life and Libram of Truth. For those, a bonus to one spell counts at that spell's share of the spec's healing or damage, so +83 to Flash of Light isn't treated as +83 to all healing. Their effects (percentages, mana savings, cooldowns) are converted into equivalent stats for your spec:
	- Mystic Mushroom counts as 5% of your Spirit.
	- Mark of Urs'endris counts as 4% of your item armor.
	- Polished Driftwood Icon counts as the Mp5 from letting 8% of your regen continue while casting.
	- Steadfast Libram counts as 30% of your shield's block value while Holy Shield is up.

	Effects a spec doesn't use count for nothing, such as Swiftmend idols for a Cat Druid. Small cooldown and duration effects use estimated values.
- **Gear Judge in the Game's AddOns Options**: Sharpie's Gear Judge now has a page under Game Menu > Options > AddOns. It lets you open the Gear Judge window or its settings, see What's New, and turn the minimap button back on, and it lists the chat commands. This helps anyone who has hidden the minimap button or doesn't know `/sgj`.
- **What's New Window After Updates**: The first time you log in after installing a new version, a small window shows a quick rundown of what changed and the Discord invite. The Discord is where to request features, report bugs and flag weights that feel off. The link sits in a box so you can copy it with Ctrl+C. The window appears once per version, a few seconds after login (never during combat). Reopen it any time with `/sgj whatsnew`.
- **Upgrade Arrows in Profession Windows**: Recipes that craft an upgrade for you get a green arrow on the recipe list and on the selected recipe's icon. On Forever this never worked: Forever uses the newer professions window (the same one for every profession, Enchanting included), which Gear Judge didn't know about. It is now supported. On Classic Era and TBC the existing arrows in the profession window now also appear in the separate Enchanting window, so enchanter-made wands and rods get one. Enchants themselves aren't items and get no arrow.
- **GudaBags Support**: Bag upgrade arrows now show in GudaBags (bags, bank and mail), in the top-left corner where GudaBags puts its own upgrade arrow. They follow **Show Bag Upgrade Arrows**, update when your gear, level or talents change, and are not drawn on other characters' cached bags.

### 🐛 Bug Fixes
- **Forever Hit Caps Didn't Work**: The old caps read a hit value without gear Hit Rating, added general hit talents (Precision, Surefooted, Suppression, Tidal Focus, Nature's Reach) on top of a number that already included them, compared raw rating against percent caps for Rogues, Warriors and Shamans, and gave an item full value for hit past the cap. Hit is now read correctly and valued on its real curve against your total after the swap: hit past the cap is discounted, and a swap that drops you below the cap is charged for what you lose. School-only talents are still added (Shadow Focus, Elemental Precision, Arcane Focus, and Holy Precision for Smite at 6% per rank, so 3/3 covers the leveling cap by itself). Forever Shamans use the single-weapon cap, since they can't dual-wield, and leveling Priests (Shadow and Smite) now have a hit cap too. With working caps, the temporary halving of caster Hit weights from level 30 is gone, so Hit gets its full value below the cap and no longer dips at 30.
- **Weapon Speed Weights Did Nothing on Forever**: A stat rename meant a weapon's speed never matched its weight. Speed now counts where a spec values it (slow two-handers for Arms Warriors and Retribution Paladins, Stormstrike Enhancement Shamans, and slower daggers for Dagger and Hemo Rogues). It only applies to the main hand; the off-hand and ranged slot use their own values, so a slow bow no longer inherits a melee preference.
- **Talent Hooks Were Wrong in the Same Few Ways**: Fixing the existing hooks turned up four patterns:
	- *Flat damage talents only boosted one stat.* Two-Handed Weapon Specialization, Bastion, Piercing Ice, Fire Power, Darkness, Moonfury, Genesis, Naturalist, Gift of Nature, Malediction, Shadow Mastery, Agonizing Flames, Savage Fury, Focused Fire and Ranged Weapon Specialization scaled Spell Power or Attack Power alone, so with the talent every other damage stat lost 5-20% of its value. They now raise the whole damage family together.
	- *Crit-bonus talents were worth 3-5x too much.* Lethality, Impale, Mortal Shots and Predator's Edge multiplied Crit as if every hit gained the bonus; they only affect yellow attacks or one ability family, so their multipliers are now 1.05-1.25x at max rank instead of 1.4-1.6x. Pandemic no longer boosts Shadow Bolt crits, Ruin no longer boosts DoT crits, and the two no longer multiply each other. Ice Shards no longer applies to Fire Mages and counts at Frost's 65% share for AoE Mages. Shadowform's x2 crit now applies only to the endgame Shadow profiles, since the leveling curve already includes it.
	- *Forever talent text is the rank-1 value.* Mental Dexterity (33% per rank, was read as 11%), Mental Quickness (15%, was 7.5%) and Spiritual Guidance (5%, was 1%) were under-counted 2-5x. Lightning Reflexes still used Classic's 3% per rank; Forever's is 2%.
	- *Healer multipliers tilted Healing against mana.* Healing Light, Spiritual Healing, Healing Way and Purification scaled only the Healing weight, over-valuing it against Intellect, Spirit, Mp5 and crit by up to 15%. They now keep the row's balance (Healing Way at Healing Wave's real share of your healing by level).
- **Profile Detection Fixes**: Several builds landed on the wrong leveling or endgame profile:
	- Forever's talent window is now the trait-based one, and Gear Judge was reading talents the old way, so a talent point could go unnoticed (one point in Redoubt left a Paladin on the Retribution profile). Talents are now read from the trait tree, which also feeds every talent-based weight adjustment. `/sgj talents` lists what Gear Judge reads, the points in each tree and the profile it picks.
	- A single filler point in Anticipation (or Spirit Weapons on the way to Rage of the Farseer) switched an Enhancement Shaman to the tank profile; tank now needs Anticipation plus a second point, Toughness 3+, Spirit Weapons, or level 24 or lower.
	- Careful Aim marked Hunters as ranged, though melee Hunters take it too.
	- One point in Meditation, Improved Power Word: Shield, Martyrdom or Silent Resolve made a Priest a healer (no wand or hit value); only Improved Renew and Inspiration mark a healer now.
	- Opportunity and Improved Ambush counted toward the Dagger profile, so a pure Subtlety Rogue fell back to Combat (slow swords); Ghostly Strike or mostly-Subtlety talents now pick Hemo, and Mutilate picks Daggers.
	- Improved Blizzard needed 2 points to mark an AoE Mage, but a level-20 Mage can only have 1; one point now counts up to level 21.
	- Talent roles now apply from level 10, when the first talent point arrives, for every class (only Paladins did before). A level-10 character with a Protection, Restoration, Fire, Subtlety or other role point now gets that role's 11-20 weights instead of the default 1-10 row.
	- The default Druid profile follows your level for form bonuses: Bear Form from 10 to 19 and Cat Form from 20 (level 20 used to keep the Bear Stamina bonus).
	- At 60, any Warlock with Demonic Pact was scored with the PvP Soul Link profile. Pact is a damage build, so it now gets the Master Demonologist raid profile with that talent and the Demonic Sacrifice raid profile otherwise; Soul Link without Pact still gets the PvP profile.
- **Weapon Scoring Fixes**:
	- *Dagger Rogues were shown swords as upgrades.* Backstab and Ambush need a main-hand dagger, and Ghostly Strike and Hemorrhage hit much harder with one, but nothing in the weights told a dagger from a sword. Dagger and Hemo Rogues now get a main-hand dagger bonus (about 20 AP-worth at 20, rising to 45-48 at 59), and Hack and Slash's dagger/fist crit counts at each hand's real share (75% main hand, 20% off hand) instead of fully on both.
	- *Weapon racials counted twice when dual wielding.* A Human with two swords, a Dwarf with two maces or an Orc with two axes had the racial valued on both weapons; it now counts once, on whichever hand provides it.
	- *Shield tanks were shown weapons that replace the shield.* Off-hand weapon DPS now counts for nothing on Protection Warrior profiles, and a two-hander is never shown as an upgrade for Protection Warriors, Protection Paladins or Shaman tanks (all versions), since it would take away the shield that Shield Block, Shield Slam, Holy Shield and block stats need. The tooltip says "(Tank: needs a shield)". If you're already using a two-hander, two-handers still compare normally.
	- *Melee Hunters.* Dual-wielding Hunters (from 20) now use the dual-wield hit curve when a weapon is in the off-hand, and Predator's Edge's off-hand damage raises the value of off-hand weapons.
	- *Staves and daggers scored as wands.* From level 10, Forever Priest, Mage and Warlock leveling profiles give melee-slot weapon DPS no value, so a high-DPS staff with no caster stats no longer looks like an upgrade.
	- *Hunters scored thrown weapons like bows.* Hunters can't Auto Shot with a thrown weapon, so it is now rated on its stats only.
	- *Weapon lists.* Shamans no longer rate polearms (a "shields" entry actually meant polearms, on every version; two-handed axes and maces are still rated). Forever Rogues can now rate one-handed axes, and Druids can rate polearms on Forever and TBC.
- **Curve Corrections From the Review**:
	- *Paladin tank Block follows Shield Specialization.* On Forever only rank 3 makes every block restore 6% of max mana (the "33%" is a third per rank). With 3/3, Block Rating keeps the mana part in full; without it, blocks only stop damage and Block is valued like other tanks' (about 0.6x Dodge).
	- *Bear Druids over-valued Hp5* at about three times the other tanks; a Bear-talented Druid is a tank, so it now uses the same rule (Hp5 = 0.25 x Stamina).
	- *Level 10-19 Druids under-valued Armor.* Every Druid fights in Bear Form from 10 until Cat Form at 20, and Bear Form multiplies item armor, so Armor is now 0.04-0.047 over those levels (was 0.035).
- **Healer Spell Power Under-Scored in Tooltips**: Spell Power's healing half only counted in the full-character score, so tooltips and upgrade arrows under-valued Spell Power items for healer profiles. It now counts everywhere (all game versions).
- **Relics Never Counted, and Were Offered to the Wrong Classes**: A relic's bonus was only shown as a tooltip note and never added to its score, so every libram, idol and totem scored close to nothing in every version; relic bonuses now count, so TBC's existing relic values apply too. Many relics have no "Classes:" line, so a Warrior could be told a Libram was usable; librams are now only for Paladins, idols for Druids and totems for Shamans.
- **`/sgj options` Did Nothing**: It called a settings window that no longer exists. It now opens the Gear Judge window on its Protocol (settings) page.
- **Overlapping Text in the Protocol Settings**: The "Assume Consumables" checkbox sat on top of the "Character Profile" heading. The heading now starts below the checkbox.

---

## 🚀 v3.0.18

### ✨ Improvements
- **Forever Spec Profiles Start at Level 11**: Most classes had only one leveling profile until 21, and the split profiles relied on deep talents a level 11-20 character can't reach. Every Forever class now splits by spec from level 11, reading the tier 1-3 talents you've picked (from Forever's current talent trees). New 11-20 profiles:
	- **Hunter**: Melee/Survival. Hunters with more melee picks (Deflection, Savage Strikes, Improved Wing Clip) than ranged Marksmanship picks now get the melee profile. The melee profiles were never chosen automatically at any level before; this fixes 21-59 too.
	- **Mage**: Fire and AoE Grinding. Fire is chosen when you have more Fire points than Frost points. Improved Blizzard still picks AoE.
	- **Warlock**: Destruction and Demonology, chosen by whichever tree has the most tier 1-3 points.
	- **Rogue**: Daggers (Puncturing Wounds, Opportunity, Improved Ambush) and Hemo (Subtlety picks).
	- **Warrior**: Dual Wield, chosen when a weapon is in your off-hand, since no early Fury talent tells dual wield from two-handed.
	- **Priest**: Smite/Holy (Divine Fury).

	Rogue Daggers/Hemo and Warrior Dual Wield use the same stat weights as their default profiles for now, so only the profile name changes.
- **Forever Leveling Weights Change Smoothly With Level**: Like TBC, Forever's leveling weights now slide level by level instead of jumping at 21, 41 and 52. Each band's weights are where you start that band, and they blend toward the next band's as you level (e.g. a Warrior's Spirit eases from 2.0 at 11 to 1.0 at 21). The 52-59 profiles hold steady. Weights update when you level up.
	Some 21-40 profiles had simply left out a stat that 11-20 uses, which would have dropped it early: Wand DPS for Priest, Mage and Warlock, and Health Regen for Arms/Fury Warriors. Those now start 21-40 at their 11-20 value and fade out by 41, so level-20 characters keep valuing wands and Health Regen.

### 🐛 Bug Fixes
- **Forever Hunters Undervalued Agility**: Hunters get 2 Ranged Attack Power per point of Agility on Forever (as in original Classic), but the ranged Hunter profiles counted 1. Agility is now worth 1 point more in every ranged Forever Hunter profile (3.0, or 3.5 for the Marksmanship raid profiles), so a melee weapon with Attack Power and Stamina no longer beats one with the same amount of Agility. Melee profiles (Survival, Nightfall and the melee leveling profiles) are unchanged, since melee attack power still gets 1 per Agility.
- **Strength No Longer Counts for Ranged Forever Hunters**: Strength only adds melee attack power, so it's no longer weighted in the ranged Hunter profiles (Default, PvP Marksmanship, Farming and the ranged leveling profiles). The melee profiles still value it.
- **Hunter Ranged AP Row**: The tooltip's Ranged AP change counted Strength and only 1 per Agility. It now shows 2 per Agility on Era/Forever (1 in TBC) and ignores Strength.

---

## 🚀 v3.0.17

### 🐛 Bug Fixes
- **Forever Talent Error (`Dynamic_Engine.lua:134: attempt to call a nil value`)**: Forever's client removed the Classic talent APIs (`GetNumTalents` and the tab/index forms of `GetTalentInfo`/`GetTalentTabInfo`), so spec detection threw an error on every tooltip. Talent reads now use `C_SpecializationInfo` when the old APIs are missing (talent cache, hit/crit talent bonuses, Hunter tree-point check). 
	The talent-tree point fallback used by Warrior, Paladin, Shaman and Druid spec detection also called a function that doesn't exist (`GetNumTalentPoints`) and now reads tree points correctly on every client.
- **Hardened Against Further Blizzard API Removals**: Forever keeps moving old global functions into newer namespaces, so the remaining unguarded uses were fixed before they could break. `GetItemStats` (gem/socket math) and `EquipItemByName` now fall back to their `C_Item` versions. Reading the addon version no longer calls `GetAddOnMetadata` without checking that it exists. 
	The Lab's link hooks (`HandleModifiedItemClick`, `ChatEdit_InsertLink`, `DressUpItemLink`) and the trade-skill overlay hooks are only attached when the Blizzard function exists. If one of the Lab link hooks had gone missing, the rest of the interface file would have failed to load.

---

## 🚀 v3.0.16

### ✨ Improvements
- **Minimap Button Works With Minimap Managers**: The minimap button is now a standard LibDBIcon button (LibStub, CallbackHandler, LibDataBroker and LibDBIcon are now embedded), so **Leatrix Plus** *Combine addon buttons* and other minimap-button collectors pick it up. It also follows square minimap shapes. Your saved button position carries over, and **Hide Minimap Button** still works.

### 🐛 Bug Fixes
- **Hunter Melee Weapons Are Stat Sticks**: Weapon DPS was weighted the same in the melee slot as on the bow/gun, so a ranged Hunter was told a higher-DPS 2H beat one with more Agility/Stamina. Ranged Hunter profiles (Era, TBC, Forever) now value melee-slot weapon DPS at 15% of the ranged value; the weapon's stats still count in full. Melee profiles (Melee/Nightfall, and Forever's melee Survival profiles) are unchanged.

---

## 🚀 v3.0.15

### 🐛 Bug Fixes
- **Baganator Upgrade Arrows**: SGJ hooked `Baganator.ItemButtonUtil.UpdateItemButton`, which doesn't exist, so Baganator bags never showed an arrow. SGJ now uses Baganator's public API instead. A **Sharpie's Gear Judge** icon widget (Baganator *Icons* tab, placed top-right by default) draws SGJ's green/red arrow. **Sharpie's Gear Judge** is also listed under Baganator's *Upgrade detection* option, which drives the `upgrade` search keyword and categories. 
Both work whether or not **Show Bag Upgrade Arrows** is on, since Baganator's own settings are the opt-in. Results are cached per item and refreshed on level-up, talent/spec changes, equipment changes, and when **Fast Bag Arrows** is toggled.

---

## 🚀 v3.0.14

### 🐛 Bug Fixes
- **Bag Upgrade Arrows Blizzard Bags and Bagnon** Tooltips showed the right verdict, but no arrow was drawn.
	Each bag frame's `OnShow`/`UpdateItems` is now hooked. Buttons are read through `EnumerateValidItems()`/`GetBagID()`, and the combined backpack uses the same path instead of its own scanner.
	Bagnon: Bagnon 10+ (the BagBrother core) removed `Bagnon.ItemSlot`, so SGJ's hook never attached. It now hooks `Item`/`ContainerItem:Update`, reads the link from `button.info.hyperlink`, evaluates on the next frame, and rescans the live inventory grid when the bag opens. Items from other characters (cached view) aren't judged.
	Every bag integration (Blizzard, Bagnon, ElvUI) now shares one scoring function and one arrow renderer. The arrow sits on a raised child frame so the button's own layers can't cover it. Toggling **Show Bag Upgrade Arrows** or **Fast Bag Arrows** now updates open bags right away.

---

## 🚀 v3.0.13

### 🐛 Bug Fixes
- **Talent Names Matched Loosely**: Talent lookups needed the name to match exactly, so one spelling difference silently turned a talent off. The September 24 beta notes spell it "Rage of the Far Seer" while the addon (and wowforevertools) used "Rage of the Farseer". If the client uses the spaced version, Enhancement Shamans at 60 would never be detected. Lookups now ignore case and spaces.

### ⚔️ WoW: Forever Beta Build (September 24)
- **Shaman**: Elemental Fury and Elemental Alacrity swapped tiers (Fury is now tier 6, Alacrity tier 3). Fury's crit-damage scaling is unchanged. Alacrity now also counts as a leveling Elemental marker, since Fury isn't available until the mid-30s anymore.

---

## 🚀 v3.0.12

### 🐛 Bug Fixes
- **Error When Hovering Units/Objects in the World**: The tooltip hook fires for every tooltip type, and the line-beautifier ran before the item check, so it read world-cursor tooltips too. That text is a protected "secret" value on this client, and comparing it threw "attempt to compare local 'text' (a secret string value...)". 
	The beautifier now skips any tooltip that isn't for an item, and `ClassifyLine` ignores secret strings. Follow-up: the same error still fired from stance-bar tooltips, because `issecretvalue` isn't available on this client (so the secret check never tripped) and spell/stance tooltips carry a hyperlink the item check accepted. 
	Secret detection now falls back to `canaccessvalue` or a protected compare, and the tooltip item lookup only accepts actual item links.
- **False "Proc Not Yet Modeled" on Bind-on-Equip Items**: "Binds when equipped" contains the word "equip", so the item scanner read it as an Equip effect it couldn't score and flagged every BoE item with the "Proc not yet modeled" note. Binding lines are now skipped.

---

## 🚀 v3.0.11

### ⚔️ WoW: Forever Class Talent Audit (All 9 Classes)
- **Full Talent-vs-Mechanic Cross-Reference**: Went through every Forever class's `Talents`/`GetSpec`/`ApplyScalers` against the confirmed datamined talent changes at wowforevertools.com/changes/`<class>`, scoped specifically to talents that affect how gear and talents interact (stat scaling, damage-bonus multipliers, weapon-type bonuses) rather than pure rotation/proc talents.
	Learned partway through that the site's default view only shows New/Changed talents and hides "Same as Classic" ones — had to explicitly toggle that filter on before concluding a talent was actually removed, after initially misjudging Warrior's Toughness and Impale as gone when only Vitality actually was.
- **Warrior**: Removed dead `VITALITY` (confirmed removed). Restored `IMPALE`/`TOUGHNESS` (confirmed still real). Added `PRECISION`, `BASTION`, `WEAPONMASTER`, `TWOH_SPEC` and wired their scaling (Toughness->Armor, Bastion->Strength for Prot and leveling tank profiles, Two-Handed Weapon Spec->Attack Power outside DW/Prot/tank profiles, Impale->Crit damage bonus, Precision into the hit-cap calc). Added a `GetWeaponmasterCritBonus` helper (Axe/Polearm) mirroring the existing racial weapon-crit-bonus pattern.
- **Paladin**: Added `PRECISION`, `HEALING_LIGHT`, `CRUSADE` and wired their scaling (Healing Light covers the Holy raid profiles and the leveling healer brackets). Removed dead `IMP_MIGHT` ("Improved Blessing of Might" doesn't exist) and its orphaned `HOLY_DEEP`/`RET_UTILITY` spec branches (folded into `RET_STANDARD`).
- **Hunter**: Removed `AIMED_SHOT`/`WYVERN_STING` (confirmed base abilities, not talents). Added `PREDATORS_EDGE`, `FOCUSED_FIRE`, `RANGED_WPN_SPEC`. Fixed Lightning Reflexes' coefficient (0.02 -> 0.03). Wired Mortal Shots/Predator's Edge crit-damage-bonus scaling, gated by melee vs. ranged spec detection (case-insensitive, so the `Leveling_Melee_*` profiles get Predator's Edge rather than Mortal Shots).
- **Rogue**: Wired Lethality's crit scaling (was defined but never applied). Added a `GetHackAndSlashCritBonus` helper (Dagger/Fist) mirroring the racial weapon-crit-bonus pattern.
- **Priest**: Added `SPIRITUAL_HEALING`, `DARKNESS` (Darkness also covers the Shadow leveling brackets). Fixed Spiritual Guidance's scaling coefficients (were 5x too strong). Wired Shadowform's crit-doubling, which had never been implemented despite existing as a talent entry.
- **Shaman**: Added `CONCUSSION`, `PURIFICATION`, `HEALING_WAY`. Wired Elemental Fury's damage-bonus scaling, gated to Elemental specs (including the leveling Elemental brackets); Purification and Healing Way likewise reach the leveling healer brackets.
- **Mage**: Fixed a pre-existing dead-code reference (`ARCANE_RESILIENCE` talent key was checked but never defined). Restored Arcane Mind's Intellect scaling alongside its crit-bonus scaling after catching that an earlier pass this session had dropped it. Wired Ice Shards, Fire Power, and Piercing Ice, rank-gated only (not spec-name-gated, since a text match on "FROST"/"FIRE" would incorrectly exclude real hybrid specs like Elemental or Pyroblast-Molten).
- **Warlock**: Wired Ruin's damage-bonus scaling — this was completely unwired despite being the talent whose rank-detection all three raid specs depend on. Wired Shadow Mastery. Added `MALEDICTION`, `PANDEMIC`, `AGONIZING_FLAMES` and their scaling.
- **Druid**: Wired Vengeance's damage-bonus scaling — the original gap that kicked off this whole audit. Added `MOONFURY`, `GENESIS`, `GIFT_OF_NATURE`, `PREDATORY_INSTINCTS`, `SAVAGE_FURY`, `NATURALIST` and their scaling (Predatory Instincts/Savage Fury gated to Cat weights — `FERAL_CAT_DPS` and the 21+ leveling brackets — since Bear tank doesn't weight Attack Power in this addon's model). Heart of the Wild's Stamina bonus now reaches the leveling Bear profiles and its Strength bonus the leveling Cat profiles.
- **Crit-Damage-Bonus Talent Math, Standardized**: Cross-validated across 7 independently-worded talents (Arcane Mind, Ice Shards, Ruin, Elemental Fury, Vengeance, Pandemic, Impale, Mortal Shots/Predator's Edge) that "increases the critical strike damage bonus of X by Y%" means a *relative* multiplier on the base 50% crit bonus (`1 + rank*Y`), not a flat percentage-point addition — confirmed because every one of these independently converges to a sane value at its own max rank under this reading (several land exactly on 2.0x).

### 🛡️ New: Tank & Healer Leveling Profiles
- **Role Profiles for Every Leveling Band**: Healers had no leveling profile between 20 and 52 in any class, Paladin tanks had none below 52, and no class had a tank profile below 21 — all of them were scored with DPS weights. Added 11-20 tank profiles (Warrior, Paladin, Shaman, Druid Bear), 11-20 healer profiles (Paladin, Priest, Shaman, Druid), and filled the 21-51 gaps: Paladin Tank/Healer, Druid/Shaman/Priest Healer, plus Balance and Elemental caster brackets that previously fell back to melee weights (Balance was only detected through Moonkin Form at 40).
- **Talent-Marker Role Detection (Levels 11-59)**: Counting points per tree misfires, because common DPS leveling picks sit inside the tank/healer trees (Paladin Divine Strength in Holy, Druid Furor in Restoration, Priest Wand Specialization in Discipline). Each class now lists "marker" talents only that role takes — e.g. Anticipation, Redoubt, Healing Light, Improved Renew, Improved Wrath, Convection — checked against Forever's own talent data (wowforevertools.com). The role holding the most marker points wins; ties fall back to DPS. Levels 1-10 are unchanged.
	Shamans have only one unambiguous tank talent in reach (Anticipation, tier 3), so a tank Shaman is auto-detected from level 19 — pick the profile manually before that.
- **Low-Level Bear Druids Got No Verdicts**: 3+ ranks of Thick Hide routed to a `Leveling_Bear_11_20` profile that didn't exist, leaving empty weights and silencing every tooltip. `Druid:GetSpec` now falls back to the DPS bracket like the other classes do.

### ⚖️ Leveling Weight Ladder (All 9 Classes)
- **Band Ladder Instead of Copy-Paste**: Most classes used one identical table from level 1 (or 21) through 59 — all 11 Rogue profiles were the same. Confirmed via real datamined item data (foreverchanges.pro) that Forever's itemization differs from Era's: Spell Power appears from level 1, Defense Rating in every band, and Hit/Crit gear only starts dropping at 41. Leveling weights now step down at those thresholds; the rules are documented in `Warrior.lua`'s `LevelingWeights`:
	- **Armor was ~10x overweighted**: the parser counts an item's full base armor, so tank profiles at 0.5-1.5 let a level-15 shield (~530 armor) score like ~130 Stamina. By the armor formula one armor point is only ~2-4% of a Stamina point for a tank. Tanks now use 0.045-0.075 (bears 0.08-0.19 for Bear Form's armor bonus); non-tanks use 0.025 x their Stamina weight — which also fixes Shaman leveling, where a mail chest could win on armor alone.
	- **Defense**: 0.25 / 0.5 / 1.0 / 1.6 against Stamina 2.0 for 11-20 / 21-40 / 41-51 / 52-59. A Defense point is worth about the same at every level while Stamina's value shrinks as health pools grow, so Defense climbs to just under Stamina by 52-59.
	- **Spirit** is full value through 40, halved at 41-51, and about a quarter at 52-59. Priests and Mages taper slower; healers keep theirs, since every Forever healer has a spirit-while-casting talent (Reverence, Meditation, Mindfulness, Reflection).
	- **Mp5** is weighted for every mana user, worth the Spirit it replaces.
	- **School Spell Damage** ("+X Frost Spell Damage" and the like) was worth 0 to every leveling caster. It's now valued at Spell Power x the share of the spec's damage from that school.
	- **Tank Weapon DPS** tapers as talents take over threat; Paladin keeps more, because Forever's Holy Strike does 40% weapon damage. Block Value arrives with Shield Slam (40+).
	- **Caster Spell Hit/Crit** rise at 41+ (Hit 40 / Crit 25, then 45 / 30 at Spell Power 15). At 20 / 12, 1% Hit was worth 1.3 Spell Power and 1% Crit 0.8, so hit/crit gear always lost to Spell Power gear.
	- **Healer Spell Crit** at 41+ values 1% crit at ~2.4 Healing (a crit heal adds 50%) — it was ~0.5.
- **Class-Specific**: Priest 1-20 gained Stamina (on ~40-60% of low-level items, previously ignored). Druid 11-20 uses Bear Form weights (Forever teaches Bear Form at 10 but Cat Form not until 20). Retribution gains Spell Power (Exorcism, Seal of Command, Consecration) and converges on `RET_STANDARD`'s Hit/Crit by 52-59. Hunters weight Ranged Attack Power; Enhancement weights Spell Power for shocks and Lightning Bolt.
- **Note**: The Forever beta is capped at level 20, so bands above 20 haven't been tested in game yet.

### 🧮 Primary Stat Conversion Math Audit (All 9 Classes)
- **Strength : Attack Power, Weapon DPS : Attack Power, and Agility, Verified Against Real Conversion Formulas**: Rather than inherited or eyeballed numbers, checked the actual mathematical ratio between each primary stat and its derived combat stat:
	- **Strength : Attack Power at 2:1** for plate melee classes (Warrior, Paladin) and Druids (in every form) — several profiles had this as skewed as 15:1, which let a couple points of flat Strength outscore a chunk of direct Attack Power that granted far more actual damage.
	- **Weapon DPS : Attack Power at 14:1** (derived from the classic bonus-damage formula, `AP/14 x weapon speed`, where weapon speed cancels out once expressed as DPS) — applied to melee and ranged weapon-damage stats alike. Several raid Fury/Arms/Marksmanship/Combat/Enhancement profiles had *zero* Weapon DPS weight at all, despite it being one of the two primary damage stats any weapon carries. Druid Cat and Bear forms are the exception: form attacks use the form's own damage, not the weapon's, so those profiles weight Feral Attack Power instead.
	- **Agility, subordinated per-class** to its real mechanical contribution instead of matching Strength's old inflated scale: 0 Attack Power for Warrior/Paladin (Crit/Dodge/Armor only), 1:1 melee Attack Power for Rogue/Hunter/Enhancement Shaman. Druids get Agility Attack Power only in Cat Form (Forever's "+12 plus Agility", 1 AP per Agility — not the "double-rate" conversion previously assumed), so Cat is Strength 2.0 / Agility 1.4 and caster-form levels 1-10 are Strength 2.0 / Agility 1.0.
	- Priest/Mage/Warlock needed no changes here — they never weighted Strength/Agility in the first place.
	- Caught and re-fixed 3 Shaman profiles (`ELE_PVE`, `ENH_STORMSTRIKE`, `RESTO_DEEP`) still carrying an old hedge-era Crit value that an earlier pass believed it had already corrected but hadn't actually landed in the file.

### 🏰 Endgame Profile Corrections
- **Crit "Uncertainty Hedge" Removed**: Found a systematic pattern where most classes' raid profiles had Crit weighted far below their own file's established baseline (e.g. `1.2` instead of `12.0`) — a leftover hedge from before anyone knew how Forever's crit math would actually work. Melee profiles are restored to their file's `12.0` convention. Caster and healer crit are now scaled to each profile's own anchor stat, since raid profiles don't all share one scale (some anchor Spell Power at 2, others at 15):
	- **Casters**: 1% crit = 2 Spell Power before talents like Ruin or Ice Shards — 4.0 on the Spell Power 2 raid profiles (`FIRE_RAID`, `FROST_AP`, `FROST_WC`, `RAID_DS_RUIN`, `RAID_SM_RUIN` still carried the old 1.5), 30 on the Spell Power 15 raid profiles (`PVE_MD_RUIN`, `ELE_PVE`, `BALANCE_BOOMKIN`).
	- **Healers**: 1% crit = ~2.4 Healing (a crit heal adds 50%) — 4.8 at Healing 2 (Priest `HOLY_DEEP`/`DISC_PI_SUPPORT`), 48 at Healing 20 (every Healing-20 healer profile). Paladin Holy (Illumination) and Shaman `RESTO_DEEP` already valued crit higher and keep their values.
- **Raid Caster Hit**: The Spell Power 15 raid profiles (`PVE_MD_RUIN`, `ELE_PVE`, `BALANCE_BOOMKIN`) valued 1% Spell Hit at ~1.5 Spell Power; now 187.5, matching the Spell Power 2 raid profiles' 1% Hit = 12.5 Spell Power.
- **Raid Tank Armor**: `DEEP_PROT`, `FURY_PROT`, `PROT_DEEP` and `PROT_AOE` 0.5 -> 0.075; `FERAL_BEAR_TANK` 0.2 -> 0.1 (its Stamina weight is 1.0). Same armor math as the leveling ladder — shields and plate chests were winning raid verdicts on armor alone.

### 🧮 Forever Combat Ratings
- **Rating Stats Were Scored as Flat Percentages**: Confirmed against real datamined Forever items (foreverchanges.pro — e.g. `Stillwind String`'s "+10 Hit Rating", `Dawn Armor`'s "+14 Critical Strike Rating") that Forever gear grants raw Combat Ratings, the same TBC/Retail-style itemization as everywhere else in modern WoW, not flat Vanilla percentages.
	`MSC.GetItemScore` was multiplying every class's Hit/Crit/Weapon Skill/Defense/Dodge/Parry weight directly against that *raw* rating number, even though those weights were calibrated as "value per 1% (or per 1 skill point)". Fixed centrally in `Helpers.lua`: `GetItemScore` now runs any raw rating stat through `GetRatingPercent()` before applying the weight, so every existing weight keeps its intended meaning — no class file needed to be touched for this fix.
- **Rating Table Rebuilt With Forever's Flat Rates**: Confirmed from 600+ Classic-to-Forever item conversions in foreverchanges.pro's datamine (client 1.60.1) that Forever converts ratings at flat, level-independent rates: every Classic "+1% hit" became +10 Hit Rating, "+1% crit" +14 Critical Strike Rating, "+1% dodge" +12 Dodge Rating, and "+N Defense" became +N Defense Rating — identically from required level 17 through 90.
	`Database_Forever.lua`'s `CombatRatingScalars` had copied TBC's per-level curve, which would have overvalued every rating below level 60 (Defense ~4x at level 17) and misvalued Defense even at 60 (1.5 instead of 1.0). The rebuilt table also removes a divide-by-zero at level 8.
- **Weapon Crit Bonuses Match**: Because weights are now "per 1%", the Human/Dwarf/Orc weapon racials, Warrior Weaponmaster and Rogue Hack and Slash no longer multiply by "rating per 1%" — each +N% crit bonus is worth exactly what the equivalent Critical Strike Rating on an item scores.

### 🐛 Bug Fixes: Forever Item Parsing
- **Mana/Health Regeneration Were Ignored**: Forever prints mp5 as "+X Mana Regeneration" and hp5 as "+X Health Regeneration". The parser only knew Classic's "mana per 5 sec." wording, so both were silently skipped.
- **Spell Damage Was Credited as Healing**: Forever items carry three separate spell stats: "+X Spell Power" (damage and healing), "+X Healing", and "+X Spell Damage" (damage only — Classic healing gear was split into +Healing plus a third as +Spell Damage, e.g. Holy Shroud's +33 Healing / +11 Spell Damage). Spell Damage was read as Spell Power, which healers then counted as healing. It's now its own damage-only stat, valued at each profile's Spell Power weight; Spell Power still gives healers full credit.
- **Removed Two "1/3 of Healing" Guesses**: Both the parser and `GetItemScore` inferred a hidden third of spell damage on healing items. Forever prints it explicitly (and 77 healing items carry none), so it was being double-counted.
- **Feral Attack Power**: Forever's "+X Attack Power in Cat, Bear, and Dire Bear forms only" now parses as Feral Attack Power instead of being skipped.

### ✨ New Feature: Proc Detection Note
- **"Proc Not Yet Modeled" Tooltip Line**: When the item scanner detects raw proc/on-use text on an item but no curated database entry exists for it yet, the tooltip now shows a dim "Proc not yet modeled (score reflects stats only)" note, so it's clear the score is stats-only rather than silently missing the proc's value.

### 🔧 Weapon Skill / Expertise Handling
- **Expertise Folded into Weapon Skill (Forever Only)**: Added a `StatAliases` entry mapping `ITEM_MOD_EXPERTISE_RATING_SHORT` to `ITEM_MOD_WEAPON_SKILL_RATING_SHORT`, isolated to Forever's own copy of that table (TBC's is untouched). A safety net since Expertise's actual presence in Forever's itemization isn't yet confirmed, while Weapon Skill's is.

---

## 🚀 v3.0.10

### 🐛 Bug Fixes
- **Non-Healers Getting Phantom Score from +Healing Gear**: `Helpers.lua`'s "Forever Bonus Spell Power from Healing" conversion (1/3 of a `+Healing` stat credited as Spell Power) was gated only on "does this profile weight Spell Power" — which is true for basically every caster DPS profile too (Mage, Warlock, Shadow Priest), not just healers. A Mage comparing a hybrid heal/damage item against a symmetric one saw a large invisible score swing from the healing portion alone, never reflected in the tooltip's visible Gains/Losses list (which works off raw stat categories, not this converted pool) — surfaced as a Staff of Westfall (48 heal/16 dmg) scoring far above a Golemheart Stave (18/18) on a Mage. Fixed by gating on whether *that specific profile* already weights Spell Healing itself (`weights["...HEALING..."] > 0`), not class — a class-level check would have still wrongly included Shadow Priest, whose `SHADOW_PVE`/`SHADOW_PVP` profiles correctly carry no healing weight despite being the Priest class.
- **Tooltip Verdicts Went Completely Silent (No Errors)**: The entire tooltip verdict system stopped drawing on some client builds, with zero Lua errors — not even the base "Judge's Score" line, on any item. 
	Root cause: `TooltipManager.lua` gated its legacy `GameTooltip`/`ItemRefTooltip`/`ShoppingTooltip` `OnTooltipSetItem` hooks behind `if not TooltipDataProcessor then`, trusting that table's mere existence as proof the modern `TooltipDataProcessor.AddTooltipPostCall` path would actually fire. 
	On at least one client build it exists as a table (with real functions on it) but the registered callback never actually gets invoked by the tooltip pipeline — confirmed by adding a temporary debug print inside it that never fired, while manually calling `MSC.EvaluateAndDrawTooltip(GameTooltip)` directly worked fine. 
	So the "modern" branch got taken, found to be non-functional, and the legacy fallback that would have worked was never registered because we assumed we didn't need it. Also tried registering under `TooltipDataProcessor.AllTypes` instead of `Enum.TooltipDataType.Item` first (in case the enum value didn't line up with what this client's dispatcher actually tags item tooltips with) — didn't help either, confirming the whole `AddTooltipPostCall` path is non-functional here, not just misregistered. 
	Fix: register the legacy `OnTooltipSetItem` hooks (in both `Judge.lua` and `TooltipManager.lua`) unconditionally, regardless of whether `TooltipDataProcessor` exists. `EvaluateAndDrawTooltip`'s own duplicate-guard makes it safe for both mechanisms to fire on clients where both actually work.
- **Relic Bonus Tooltip Note Missing for Forever Druid/Paladin/Shaman**: `Judge.lua`'s "Judge's Notes" tooltip line for Idols/Librams/Totems only reads through `MSC.CurrentClass:GetRelicBonus(itemID, specName)`, which was never implemented for any Forever class even though their `.Relics` data tables existed. 
	Scoring itself was already correct (a separate mechanism in `Helpers.lua` applies `.Relics` stats directly during item scanning), but the tooltip note was silently absent. Added the missing `GetRelicBonus` to Druid, Paladin, and Shaman.

### 🧹 Data Cleanup
- **Removed TBC-Only Item Data from Forever's Database**: `Database_Forever.lua` had a ~140-entry `AddOverrides()` block of unconditional item proc/trinket data that was almost entirely real TBC raid and dungeon content (Bloodlust Brooch, Dragonspine Trophy, "Jewelcrafting Figurines (Phase 5 IDs)", etc.) — content that can't exist in Forever since TBC isn't part of it. 
	Also removed the Rank 2/3 PvP trinket entries (explicitly TBC Level 70 Medallions and WotLK Titan-Forged variants), keeping only the genuine Vanilla-era Rank 1 insignias. Also emptied the Druid/Paladin/Shaman `.Relics` tables (Idols/Librams/Totems are a TBC-introduced item type with no Vanilla equivalent, so every entry in them was TBC-only regardless of specific ID). 
	All of this starts blank and repopulates organically with confirmed Forever item IDs going forward, matching the same approach already used for the Roadmap plugin's item database in v3.0.4. `Data_Sets_Forever.lua`'s `ProcDB` was audited too and found already correctly scoped — its Classic/Era section is untouched and its TBC-specific section was already dead code behind an `if not MSC.IsVanillaRules` guard that never executes on Forever.

---
## 🚀 v3.0.9

### 🐛 Bug Fixes
- **Secondary/Tracked Specs Never Appeared in Tooltips**: `Judge.lua`'s tracked-spec tooltip line checked `if tdelta > 0.01` instead of the actual variable `tDelta` (declared two lines above). 
	Since Lua is case-sensitive, this silently referenced an undefined global (`nil`), and since the whole block runs inside an `xpcall` that only prints on `MSC.Debug`, every tracked-spec evaluation was throwing and getting swallowed silently — secondary specs enabled in Settings never showed an upgrade line in tooltips, with no visible error. Fixed the typo.
- **Forever Weapon Racials Not Scored on Gear Comparisons**: Human's Sword Specialization (+2% Crit), Dwarf's Mace Specialization (+1%), and Orc's Axe Specialization (+1%) were only ever credited in the character-sheet cap-guardian display — every Forever class's `GetWeaponBonus(itemLink, weights)` (the hook actually used when scoring/comparing candidate weapons) was a stub returning `0`. 
	Added a shared `MSC.GetForeverWeaponRacialBonus()` in `Helpers.lua` and wired it into all 9 Forever class modules, so weapon-type racials now actually affect upgrade scoring, not just the current-gear display. Also fixed Orc's Axe Specialization being hardcoded as +2% Crit in that display logic — confirmed via wowforevertools.com and Warcraft Tavern's Forever coverage that it's +1%, matching Dwarf.

### ✨ New Features
- **`/sgjscalar` Now Dumps Equipped Gear and a Full Stat Sheet**: Previously only printed primary stats, a handful of derived combat stats, and any found Combat Ratings. 
	Now also lists every equipped item by slot, plus Defense Skill, Armor, Dodge/Parry/Block%, Ranged AP, Spell Power, and Healing Power — all wrapped in the existing `MSC.SanitizeStat()` protocol to match this addon's established defense against tainted-value crashes.

---
## 🚀 v3.0.8

### 🐛 Bug Fixes
- **Combat Lockdown "Secret Number" Crash (Part 2)**: Wrapped unprotected calls to `UnitRangedAttackPower`, `UnitAttackPower`, `UnitDefense`, and `UnitPowerMax` inside the `MSC.SanitizeStat()` protocol across all class profiles and the main engine. Resolves fatal Lua taint crashes when the 11.5 engine obfuscates combat stats dynamically during encounters.
- **Druid Early-Game Stat Math**: Injected Weapon DPS weights into the `Leveling_1_10` and `Leveling_11_20` Feral Druid profiles. Previously, because Feral Druids ignore weapon DPS in Cat/Bear forms, early-game caster weapons with no primary stats were evaluating as `0.0` sidegrades before the Druid actually unlocked their shapeshifting forms.
- **Blank `/sgj` Window on Era & TBC Anniversary**: Fixed a fatal Lua error where `Interface.lua` called `NineSliceUtil.ApplyLayoutByName(..., "TooltipDefaultDarkLayout")` to skin the Weapon Thunderdome and Receipt panels. 
	That API only exists on the modern retail/WoW: Forever engine — on Era and TBC Anniversary it doesn't exist, so the call threw immediately during `MSC.InitLabView`, aborting the rest of window construction before the sidebar buttons or any tab content were ever created. 
	This left the main window rendering as an empty shell (title bar and close button only, no tabs, no content). Added `MSC.ApplyPanelSkin()`, which tries the modern NineSlice skin first and falls back to a plain Classic-safe tooltip backdrop when it's unavailable.
- **Bag Upgrade Arrows Never Appeared on Default Bags**: The only trigger for `MSC.UpdateBagOverlays` on the standard Blizzard bag frames was a `hooksecurefunc("ContainerFrame_Update", ...)`, guarded by `if ContainerFrame_Update then`. 
	That global no longer exists on the modern 11.x-derived engine TBC Anniversary and Forever now share, so the guard silently failed and the hook never attached — bag arrows had no trigger at all, even with the setting enabled, while tooltip verdicts kept working fine since they use a separate, still-valid hook. Replaced with a `BAG_UPDATE_DELAYED` / `PLAYER_EQUIPMENT_CHANGED` event listener that scans all visible `ContainerFrame` windows directly, which fires reliably across all three clients.

---

## 🚀 v3.0.7

### 🐛 Bug Fixes
- **Secret String Taint Crash**: Resolved a fatal Lua error in Judge.lua triggered during LOOT_OPENED. The 11.5 engine occasionally returns tainted <secret string> objects for UnitGUID('target'). Wrapped the dataminer's GUID parsers in a secure pcall execution block to safely ignore tainted data without crashing the client.

---
## 🚀 v3.0.6

### ✨ New Features - Mainly for testing purpose - (https://discord.gg/aYmhmtGxYs) if you wanna add to the fun
- **In-Game Combat Rating miner**: Built a dynamic /sgjscalar command designed specifically for WoW: Forever theorycrafting. Instead of fighting with hidden curves, simply equip gear with any Combat Rating (Hit, Crit, Haste, Expertise, Mastery, etc.) and type /sgjscalar. The addon will dynamically query the server API and mathematically deduce the exact rating conversion scalar (e.g., 14 rating = 1%) for your specific level.
- **Copy-Pasteable Export UI**: Modified the /sgjscalar command to render its output into a massive, copy-pasteable UI window (identical to /sgjminer) instead of vomiting text into the chat log. This allows for frictionless data logging to Discord or spreadsheets.
- **Comprehensive Character Snapshotting**: The /sgjscalar export now includes your Class, Race, Level, Total Attack Power, Total Max Health, Mana Regen (split into Not Casting vs Casting), and Energy/Focus Regen to give a 100% complete snapshot of your character.
- **Leveling Spec Splicing**: Spliced the massive Leveling_1_20 stat-weight band directly down the middle. Created a dedicated Leveling_1_10 profile and a Leveling_11_20 profile across all 9 class modules to dynamically route priorities and account for WoW: Forever's drastically boosted early-game spell power itemization.
- **Blizzard Item Budgets Databased**: Extracted and securely injected the official 11.5 engine ScalingStatValues (Item Budget) table directly into Database_Forever.lua. 

### 🐛 Bug Fixes
- **Regex Fix**: Cleaned up the routing syntax inside GetSpec() across all class modules after an automated script injected literal newline strings into the code while splitting the leveling bands.


## 🚀 v3.0.5

### ✨ New Features
- **Group Loot Side-Panel**: Completely overhauled the Group Loot frames! Instead of tiny up/down icons, the addon now attaches a sleek, rich tooltip directly to the side of the loot roll frame. It displays a clear "Recommended Roll: NEED" or "GREED/PASS" verdict, the mathematical percentage upgrade, and the exact equipped item link it's being compared against.
- **Rested XP UI Updates**: Upgraded the SharpiesGearJudge_XP plugin's visual tracking. The bar now draws a classic, translucent blue "tail" extending outward to show exactly where your rested XP ends. Also added exact Rested XP data directly into the tooltip when hovering.

### 🐛 Bug Fixes
- **Empty Slot Tooltip Clarity**: Fixed a confusing mathematical edge case where comparing an upgrade against an empty slot would display +0.0% in the tooltip. It now correctly identifies empty slot upgrades as (New).
- **Combat Lockdown "Secret Number" Crash**: Swept all class modules (Druid, Mage, Priest, etc.) and wrapped internal calls to GetSpellBonusDamage, GetSpellBonusHealing, GetCombatRating, and UnitDefense inside the addon's MSC.SanitizeStat safety protocol. This resolves a fatal Lua crash triggered when the 11.5 engine locked down combat APIs and injected un-mathable <secret number> objects instead of integers.
- **UnitBuff API Polyfill**: Fixed a fatal UI crash in the Laboratory rings caused by the modern 11.5 engine removing the UnitBuff global API. Implemented a robust fallback using AuraUtil.FindAuraByName and C_UnitAuras.
- **Missing Stat Descriptions**: Added descriptive text for SPELL_HIT, ATTACK_POWER, and DAMAGE_PER_SECOND to the stat logic breakdown.
- **Receipt Window Layout Overhaul**: Completely remodeled the Receipt UI tab. Removed the restrictive semi-transparent dark panels, boosted the window opacity for a clean "floating HUD" look, and rearranged WEAPONS into a space-efficient vertical 3rd column. The Capstone Score is now vastly enlarged and dynamically positioned next to the stat totals.
- **LabBlocks Overlap**: Corrected Y-offset math inside the Laboratory color bars to prevent the title and sub-text from colliding.

---

## 🚀 v3.0.4

### 🔧 Beta Client & API Crash Fixes
- **SavedVariables Beta Bypass**: Added a temporary hardcode override in Init.lua to guarantee essential settings (like Bag Arrows) load properly while the WoW 11.5 beta client's file I/O is broken.
- **UnitBuff Polyfill**: Fixed a fatal UI crash when calculating Spell Crit stats. Replaced the deleted global UnitBuff API with modern AuraUtil.FindAuraByName and C_UnitAuras fallbacks.
- **Roadmap MouseIsOver Crash**: Fixed a nil crash on the Roadmap interactive popup. Converted the deprecated global MouseIsOver() function to the modern rame:IsMouseOver() method.

### 🗺️ Data & Roadmap Updates
- **Data Export UI**: Added the /sgjminer export slash command. This opens an in-game UI frame that automatically serializes your discovered drops into raw Lua strings, allowing testers to cleanly Ctrl+C copy the data without navigating corrupted WTF folders.
- **Pure Dynamic Roadmap**: Completely wiped the legacy Vanilla item and quest databases (D1_Items_Forever.lua and D5_Quests_Forever.lua) for the beta. The Roadmap will now start as a blank slate and populate 100% organically based only on real-time dataminer discoveries, eliminating false positives from old expansions.

---

## 🚀 v3.0.3

### ⚔️ WoW: Forever Class Talent Overhauls
- **All 9 Classes Updated**: Completely rewrote the auto-detect routing (GetSpec) and dynamic stat scalers (ApplyScalers) for Warrior, Paladin, Hunter, Rogue, Priest, Shaman, Mage, Warlock, and Druid to accurately reflect the official WoW: Forever talent trees.
- Capstone talents, hybrid scaling multipliers (e.g. Spirit to Spell Damage, Attack Power to Intellect), and deep-tree spec detection have been fully natively integrated.

### 🐛 Bug Fixes & Minor Adjustments
- **SavedVariables Corruption Fix**: Removed legacy SavedVariablesPerCharacter tags from all .toc files. This completely bypasses a critical WoW Forever Beta bug (introduced in build 69913) that was corrupting WTF folders and preventing UI settings from saving.
- **Roadmap Modernization**: Repaired Roadmap UnitDefense crashes and TBC feature leaks caused by the new modern 11.0 hybrid engine.
- **Profession API Lua Errors**: Bridged deprecated Global APIs (GetNumSkillLines, GetNumTradeSkills) that were completely removed in the WoW: Forever (11.5) hybrid engine. Polyfilled the TradeSkillFrame scanners to silently failover, preventing severe Lua errors when opening the crafting windows.

---

## 🚀 v3.0.2

### ⚔️ WoW: Forever Stat Meta Overhaul
- **Unified Hit & Crit System**: Updated the math engine to dynamically unify physical and magical hit/crit values. Items with Hit now properly evaluate for hybrid classes (e.g., Spell Hit evaluating perfectly for physical builds, and vice-versa).
- **Healer Stat Conversion (1/3 Ratio)**: Programmed the core logic engine to natively convert 33.3% of +Healing gear into +Spell Damage to match Forever's new hybrid leveling rules for healers.
- **Removed Gemming UI**: Disabled Jewelcrafting/Gemming options from the interface menus when running on the Forever/Era engine (since the game uses Vanilla rules).
- **BlizzCon 2026 Expertise Overhaul**: Systematically re-weighted all 9 classes in the Classes/Forever folder to align with the official Kris Zierhut BlizzCon 2026 presentation:
  - **Expertise Stacking**: Injected the new Expertise stat behind Hit Cap for all physical and tank profiles.
  - **Weapon Skill Item Caps**: Restored Weapon Skill support to accommodate items that still carry skill.
  - **Racial Skill Deactivation**: Disabled all hardcoded Vanilla racial weapon skill bonuses (e.g., Human Swords, Orc Axes) for Forever.
  - **DoT Crit Scaling**: Significantly buffed Crit weights across DoT-heavy specs (Affliction Warlock, Shadow Priest) now that periodic damage can natively critically strike.

---

## 🚀 v3.0.1

### 🐛 Bug Fixes & Engine Ports (11.5)
- **11.5 Engine Taint Resolution**: Completely resolved secure environment math crashes on item hover in the WoW: Forever client. Built a new mathematical sanitization wrapper for all live-stat API calls to prevent 11.5 taint propagation.
- **Legacy API Bridges**: Bridged several deleted global APIs for the 11.5 client. Created polyfills to gracefully bridge 	ooltip:GetItem() and GetNumTalentTabs to their modern 11.0 TooltipUtil equivalents.
- **Enhanced Backpack (One-Bag) Support**: Re-engineered the bag evaluation scanner to natively support the modern 11.5 "Combined Backpack". Upgrade arrows now dynamically spawn correctly across the combined inventory.
- **Classic Bag (Separated) Array Fix**: Updated standard bag iteration to support the modern ContainerFrameX.Items array format, repairing bag arrows for players who prefer the "Classic" interface preset.

---

## 🚀 v3.0.0

### ⭐ Features & Updates
- **WoW: Forever Support**:
  - **Modern Engine UI**: The addon UI has been updated to run flawlessly on the modern retail engine used in the WoW: Forever beta.
  - **Database Split**: Safely isolated datasets, sets, and profiles into a dedicated _Forever branch. This guarantees the Classic Era and TBC versions remain 100% untouched.
  - **Weapon Racials Overhaul**: Purged old Classic Era weapon skill calculations (e.g., +5 swords) across the board for all Forever class profiles.
  - **Dynamic Math Engine**: Successfully implemented and wired up new dynamic racial values across all 9 classes (e.g., +2% Crit for Humans with Swords, +1% Crit for Dwarves with Maces).
  - **Future-Proofing Architecture**: Decoupled the MSC.IsEra flag from WoW: Forever. Created a new shared MSC.IsVanillaRules flag across the entire math engine, ensuring that WoW: Forever can safely share underlying Classic mechanics for now, but can be effortlessly decoupled later if its mechanics diverge from Era.

---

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
