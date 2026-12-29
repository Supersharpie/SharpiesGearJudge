# Sharpie's Gear Judge (Classic Era, TBC Anniversary & WoW Forever)

**The Final Verdict on your gear.**

**Sharpie's Gear Judge (SGJ)** is a real-time **theorycrafting engine** and UI enhancement for **World of Warcraft: Classic Era**, the **TBC Anniversary Edition**, and **WoW: Forever**.

Unlike addons that give items static points (e.g. "Hit = 10 pts"), SGJ understands **context**. It knows if you are hit-capped, if a helm swap will break your Meta Gem, whether a quest reward beats what you're wearing, and in TBC it can **project** the best gems and enchants for an item before you equip it.

---

## 🗺️ WoW Forever Build Progress

Every build and its stat weights have been re-measured on **real gear** picked from the current items, in place of an older gear estimate: leveling builds on quest rewards and dungeon gear, raid builds from a fresh level 60 (the best leveling gear) through pre-raid best in slot (vendor gear included) to Tier 1.

| Class | Solo leveling | Dungeon leveling | PvP leveling | Raid (60) | Farming (60) |
|---|---|---|---|---|---|
| Warrior | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | — |
| Rogue | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | — |
| Hunter | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | — |
| Paladin | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | ✅ Done (3.10.1) |
| Mage | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | ✅ Done (3.10.1) |
| Warlock | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | ✅ Done (3.10.1) |
| Priest | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | ✅ Done (3.10.1) |
| Shaman | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | — |
| Druid | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Done (3.14.0) | ✅ Tier 1 (3.14.0) | ✅ Done (3.10.1) |

✅ done on real gear (raid: a fresh 60 through pre-raid to Tier 1, **Experimental** until tried in the raids) · 🔄 in progress · ⏳ planned. Tier 1 = Onyxia, Hyjal Summit and Barrow Deeps.

**December 19 leveling pass (done, 3.14.0):** every leveling build checked again and every leveling weight measured again on updated leveling gear; 9 builds got better talent orders.

**Level-60 raid pass (done, 3.14.0):** every raid spec's weights measured again on a fresh 60, pre-raid and Tier 1 gear, and they move between the three as your gear improves.

## 🔥 What's New

> Covers Gear Judge and its plugins (Talents, Roster, Roadmap, Laboratory, XP). Plugin changes start with the plugin's name, and each heading lists the plugin versions released with it.
>
> **WoW Forever players:** Blizzard is still changing classes with hotfixes and patches, so builds, talent orders and weights change often too. Each update brings them in line with the latest changes, and some can be a step behind for a few days after a patch.

### 3.16.1 (Roadmap 3.8.1)

- **Wearing your off-spec set:** an item could look like a main-spec upgrade while you had something better in your bags. The tooltip now adds "You already own better" and names the item, and loot alerts and loot roll arrows skip it. The score and % still compare with what you wear.
- **Off-spec upgrades:** fixed a few wrong answers for rings, trinkets, items with different suffixes, and weapons that need a partner from your bank.
- **Set bonuses (WoW Forever):** the Dungeon Set 0.5 versions sold by Mokvar and Deliana, the item level 60-61 Tier 1 pieces and some PvP cloth gloves now count toward their set.
- **Roadmap (WoW Forever):** the Vendors row now has the 144 Dungeon Set 0.5 pieces from Mokvar and Deliana, and Pix Xizzix's gear in Booty Bay with its token cost.
- **Roadmap (WoW Forever):** the Wish List at the Auction House now finds auctions for any item with a suffix, such as any cloak "of the Bear".

### 3.16.0 (Talents 1.6.3)

- **Spell Power in Gains and Losses (WoW Forever):** the Spell Power on "of Healing" items was missing from the tooltip's Gains and Losses for damage casters. The upgrade score was already right.
- **Off-spec upgrades:** item tooltips now say when an item is no upgrade for any off-spec you ticked, and the Tooltip Sections sample only shows an off-spec line once you tick one.
- **Files sorted into folders:** nothing changes in game, but restart the game (not just /reload) once after updating.
- **Talents (WoW Forever):** hover a talent your build takes later to see what a point in it is worth, and from which level. Flex Points no longer marks a talent as cheap to move when another talent in your build needs it.

### 3.15.1 (Talents 1.6.2, Roadmap 3.8.0)

- **Hit from set bonuses (WoW Forever):** hit from a set bonus was counted twice (two Devilsaur pieces showed 4% hit instead of 2%), so the hit cap was reached too early and hit on other gear was valued too low.
- **Mage (WoW Forever):** Spell Impact and the leveling weights follow the December 22 spell changes, and the Arcane and Fire raid weights are measured again.
- **Talents, Mage (WoW Forever):** new talent orders for Frost: AoE Leveling, Frost: AoE PvP Leveling, Fire: Solo and PvP Leveling, and Arcane: Raid.
- **Talents (WoW Forever):** the build panel scales with the talent window when you scale it with BlizzMove, and the mouse wheel scales Gear Judge's own talent window.
- **Roadmap (WoW Forever):** the Wish List at the Auction House now works with ForeverForge Auction's window too.

### Roadmap 3.7.2

- **Roadmap (WoW Forever):** 33 more quests with gear rewards, mostly level 54-60 in Mount Hyjal, and a Hyjal Summit row for the Tier 1 helms and shoulders you get by turning in raid drops.
- **Roadmap (WoW Forever):** quests list all their gear rewards now (24 items were missing), with corrected levels and factions.

### 3.15.0 (Talents 1.6.1, Roster 1.5.1, Roadmap 3.7.1)

- **Spell Impact (WoW Forever):** every spell's rank now shows in the Live Spell Matrix. A new **Short ranks** option (on by default) writes them as R4 so each spell fits on one line.
- **Talents (WoW Forever):** the early points from the Legacy perk Talented count now, in Flex Points and in the level shown for each talent.
- **Roster (WoW Forever):** the BoE Finder now lists items with different random suffixes ("of the Bear", "of the Eagle" ...) separately.
- **Roadmap (WoW Forever):** the Wish List beside the Auction House now scales with the Auction House window when you scale it on its own (with BlizzMove, for example).

### Talents 1.6.0 and Roadmap 3.7.0

- **Talents (WoW Forever):** an optional talent window of our own, with all three trees side by side. Its **Flex Points** button marks the points your build would hardly miss.
- **Talents (WoW Forever):** already have talents? The builds closest to your points are marked **Closest**, and hovering a talent your build doesn't take shows which points you can give up for it.
- **Roadmap (WoW Forever):** take items off your Wish List at the Auction House, or open the full list from there. Gear from content that isn't in the game yet no longer shows.

### 3.14.0 (Talents 1.5.3, Roster 1.5.0, Roadmap 3.6.2, Laboratory 3.1.8)

- **Tier 1 raid weights (WoW Forever):** level-60 raid weights keep adjusting past pre-raid gear, up to Tier 1 (Onyxia, Hyjal Summit, Barrow Deeps), as your gear improves, and every class's raid weights are measured again, now counting Pix Xizzix and Dungeon Set 0.5 vendor gear.
- **Bank Alt Mode:** hides a bank character's own scores, upgrade arrows and loot alerts. Turn it on for each bank character in Settings > Interface Options.
- **Leveling weights (WoW Forever):** every class's solo, dungeon and PvP leveling weights measured again on updated leveling gear. Bear and Shaman dungeon tank weights are steadier from level to level.
- **Talents:** new talent order for Frost: AoE Leveling, better orders for Hunter, Rogue and Balance Druid leveling builds, Discipline: PvP Leveling takes Improved Mana Burn, and the build list's numbers are measured again.
- **Roster:** a character in Bank Alt Mode isn't listed on item tooltips or as a receiver in the BoE Finder. The items it holds still are.
- **Fixes:** Feral Cat and Bear raid weights corrected, Defense no longer reads as 0 on some clients (Gear Judge, Laboratory and Roadmap), and Stat Logic describes every stat.

### 3.13.1 (Talents 1.5.2)

- **WoW Forever weights:** Warrior, Paladin, Priest and Shaman leveling weights updated for the December 15 class changes (Mortal Strike, Spearing Strike, Holy Shock, Illumination, Soul Warding, Penance, Riptide, Purification and more). Holy Paladin raid weights follow the new Holy: Raid build.
- **Talents, December 15:** new talent orders for 10 leveling builds and 3 level-60 builds, with rewritten build descriptions. Arms: Solo Leveling is now the fastest Warrior solo build.
- **Spell Impact:** numbers from the December 15 game data.
- **Fixes:** Shaman dungeon tank weights no longer value Parry far above Dodge, and two-hander Warriors without Mortal Strike value weapon speed correctly.

### 3.13.0 (Talents 1.5.1, Roadmap 3.6.1)

- **Tooltip Sections:** Settings has a box for each part of Gear Judge's item tooltips, with a sample tooltip that changes as you tick them, so you can keep tooltips short.
- **WoW Forever weights:** Warlock, Hunter and Mage leveling weights updated for the December 11 hotfix (Drain Life, Health Funnel, Healthstones, Mend Pet, Ice Barrier); Bear weights use Dire Bear Form from level 40.
- **Fix:** the mouse wheel resizes the window anywhere over it, not only over the title row.

### 3.12.0 (Talents 1.5.0, Roadmap 3.6.0, Laboratory 3.1.7, XP 1.3.0)

- **Home page:** a new first tab with your gear and the biggest upgrades in your bags, your talent build, Roadmap's best upgrades, XP, your Leveling Guide and Loot Tracker progress, and which of Sharpie's addons you have.
- **Stat Logic: Why panel:** click a stat to see where its weight comes from (your talents, a hit cap, the model for your level), where it goes as you level, and what it's worth on your gear.
- **Minimap button:** hover it for your total score, upgrades in your bags, talent points to spend (Talents) and time to level (XP). Titan Panel and ElvUI DataTexts can show the score and upgrades, and the right-click menu also opens Zone Quests and Sharpie's other addons.
- **Gear Judge window:** Escape closes it, it has its own keybind (Key Bindings > AddOns), and Settings is always the last tab.
- **My Gear:** the Receipt tab becomes My Gear, with missing enchants, your hit caps as bars and, with the Roadmap, its target item beside each slot. The Home Gear card has a Details button to it.
- **What's New:** now at the bottom of the Home page instead of a popup; after an update a chat line points to it.
- **Home page look:** a banner with your portrait and class art, coloured cards with icons, and bars for XP, talent build and guide progress.
- **Cleaner look:** flat buttons, checkboxes and dropdowns in your class colour and slim scrollbars in every tab, a more solid window with a soft shadow. Settings > Classic Blizzard Buttons brings the old ones back.
- **Set bonuses:** bonuses that only improve healing no longer count as spell power for damage specs.
- **Fixes:** Equip Best Upgrade skips weapons you haven't trained yet, Spell Impact's Compare box clears properly, and the window no longer jumps when you drag it.
- **Roadmap layout:** By slot lists your best upgrades from every dungeon and quest, Chain Upgrade plans a set dungeon by dungeon, and My Set shows it on your character with where to get each item.
- **Roadmap, WoW Forever:** new Auction House (random-suffix greens), Vendors and Crafted rows, and a Wish List that searches the Auction House for the items you want.
- **Roster:** a cleaner grid with class colours and full names.
- **Lab:** Roadmap Picks now loads the set you planned in the Roadmap's My Set tab.
- **Talents page:** long build descriptions no longer cover the settings.

### 3.11.4 (Talents 1.4.17, Roadmap 3.5.1)

- **Hunter and Warlock pet changes (WoW Forever):** weights and talent builds updated for the December 8-10 hotfix (pet auto attacks deal 17% less).
- **Tier 1 set bonuses (WoW Forever):** the new 4-piece bonuses from the December 10 hotfix now count.
- **Lesser Deflection (WoW Forever):** now counts +5 Defense on bracers and necklaces.
- **Talents build list:** "Fastest to 60" and "% slower to 60" for the whole climb, kills/h marked "now" (your level only); hover a build for details.
- **Roadmap level range:** leaves out rewards from quests far above it; moving the level bar clears the old results.

### 3.11.3

- **Raid hit cap (WoW Forever):** melee and Hunter hit now counts up to 8% at level 60, the game's own cap against raid bosses (it was 9%).

### 3.11.2

- **Bag stutter fix:** opening your bags no longer causes a brief stutter. Off-spec arrows are remembered instead of worked out again each time.

### 3.11.1 (Talents 1.4.16, Roadmap 3.5.0)

- **December 7 class changes (WoW Forever):** Druid, Paladin, Priest, Rogue and Shaman weights (leveling, dungeon, PvP and raid) and talent builds updated.
- **Hunter melee detection (WoW Forever):** a ranged Beast Mastery Hunter is no longer read as a melee build; the melee leveling profiles are now called Melee: Solo Leveling and Melee: Dungeon Leveling.
- **Roadmap, Guide me (WoW Forever):** click a quest in the Quests tab and Sharpie's Leveling Guide walks you to the first quest of its chain, through each quest to the reward, and back to your chapter.
- **Gear for Raiding (WoW Forever):** the setting's tooltip now explains when it matters (levels 50-59) and what on and off do.
- **Dodge and parry trinkets (WoW Forever):** trinkets that lower your chance to be dodged or parried, like the Adaptive Combat Assistant, now count that bonus as Expertise.
- **Healing line in the tooltip:** Priests with Spiritual Guidance and Shamans with Nature's Blessing no longer see the talent's bonus counted twice in the Healing gain or loss.

### 3.11.0

- **Off-spec bag arrows:** items that are an upgrade for one of your ticked Off-Specs, or for your other spec with Dual Specialization, get a blue arrow in your bags and bank, so you no longer need to switch profiles to see them. Turn it off with **Off-Spec Upgrade Arrows** in Settings.
- **Login fix:** right after login an item no longer flashes a huge upgrade while your worn gear is still loading; scores and arrows wait for it.

### 3.10.1 (Talents 1.4.15)

- **Hunter, December 4 hotfix:** every Hunter leveling and raid weight is measured again (Arcane Shot, Summon Hawk, Lone Wolf, Volley, Hunter's Mark and Trueshot Aura changes); PvP leveling weights use leveling gear without caster items.
- **Talents, Hunter:** new talent orders for Survival solo and raid, Marksmanship melee and three dungeon builds; Marksmanship and Survival dungeon builds keep the pet out (no Lone Wolf).
- **Talents, Hunter:** melee dungeon summaries give the measured gap to shooting again; Beast Mastery is now the fastest melee Hunter in groups.
- **Raid tanks:** Stamina counts at 15 health a point, so it's worth more next to the other tank stats.
- **Farming at 60:** weights measured again for the December 1 hotfix; new Mage, Priest and Druid farming gear sets.
- **Talents, Paladin and Mage:** new AoE farming builds (Paladin takes Precision and a fifth Divine Intellect point; Mage takes Arctic Reach and Arcane Resilience).
- **Tier 1 sets (WoW Forever):** set bonuses updated for the December 4 hotfix.
- **Rings and trinkets:** two that can't be worn together (Don Julio's Band and Don Rodrigo's Band) are judged as a swap for each other.

### 3.10.0 (Talents 1.4.14, Roster 1.3.0)

- **December 1 hotfix, dungeons and PvP:** every class's dungeon leveling weights (damage, healers and tanks) and PvP leveling weights are measured again.
- **Talents:** 23 dungeon builds and 9 PvP leveling builds get faster talent orders after the hotfix.
- **Roster:** other addons can now show your alts' upgrades with Roster's own numbers.
- **Hunter:** Spell Power no longer counts in Hunter leveling weights, so caster weapons no longer show as Hunter upgrades.
- **EllesmereUI:** bag upgrade arrows now show in EllesmereUI's bags and bank.
- **Spell Impact Only With Shift:** keep the upgrade verdict on every tooltip and see Spell Impact only while you hold Shift.

### 3.9.9 (Talents 1.4.13, XP 1.2.0)

- **December 1 hotfix:** Stamina counts as 15 health a point, and every class's solo leveling weights are measured again with the stronger food, drinks and outdoor mobs (for Priests, the dungeon and PvP weights too).
- **Talents:** 20 leveling builds get faster talent orders after the hotfix.
- **XP Bar:** works with Sharpie's Leveling Guide: the guide's next turn-ins show on the bar, with a marker for its level goals and the chapter's time left.

### 3.9.8

- **Fixed:** "of Healing" items (such as +35 Healing, +12 Spell Power) counted the Spell Power as extra healing, so healers overrated them.

### 3.9.7

- **Fixed:** older items that give healing and spell damage as two numbers (such as Hand of Righteousness) counted their spell damage twice since 3.9.6, so some caster upgrades showed as downgrades.

### 3.9.6

- **Frost: AoE Farming:** weights mix open-world mobs with tougher elite and dungeon packs; running out of mana with a pack on you counts as a likely death, so Intellect and Mp5 lead.
- **AoE farming:** no health or mana comes back while you gather a pack; Protection and Hurricane farming weights change a little.
- **Frost Mage AoE leveling:** solo and PvP weights measured again with the same AoE fixes; Intellect counts more from 30, Stamina and Hp5 less.
- **Fixed (Forever):** damage-only spell items (like Seascale Bracers, "Increases damage done by magical spells and effects") no longer count as Healing for healers.
- **Fixed:** gear no longer drops to a 0 score when a stat like Armor has a tiny weight (such as at levels 50-59 with Gear for Raiding on).

### 3.9.5 (Talents 1.4.12, Laboratory 3.1.6)

- **Farming profiles:** the Warrior Protection and Arms, Retribution, and Shaman Elemental and Tank AoE farming profiles are removed; a saved choice uses the matching raid profile.
- **Talents, Shaman:** the Tank: AoE Farming build is removed; Tank: Dungeon Leveling leads to Enhancement: Raid at 60.
- **Fixed (fishing):** while a fishing pole is equipped, weapons aren't judged, so Equip Best Upgrade, loot alerts and the Lab's Best in Bag no longer swap your pole for a weapon.
- **AllClassPlan:** its tooltip upgrade check adds lines Gear Judge read as item stats; Gear Judge now offers to turn that check off, like it does for Pawn.
- **Farming profiles:** the Frost Mage, Protection Paladin, Shadow Priest, Demonology Warlock and Hurricane Druid farming weights and builds are redone with a new farm model.
- **Protection: AoE Farming:** thorns, damage on block, Force Reactive Disk and heal-when-struck gear now count.

### 3.9.4 (Talents 1.4.11, Roster 1.2.3, Laboratory 3.1.5, XP 1.1.9)

- **Raid weights (60):** every raid profile measured again on its new raid build; at 60 the weights slide with your gear from a fresh level 60 to pre-raid best in slot. Healers' mana stats count more.
- **Talents, raid builds:** all 29 searched again; the Warrior, Rogue, Elemental and Balance raid builds are back.
- **Fixed:** Defense on gear no longer shows as a percent in the tooltip's losses.
- **Fixed (Roster):** "This realm and faction only" no longer hides your other characters when the game gave no realm name for one of them.
- **Fixed:** characters played only while the game gave no realm name keep their settings, chosen build, XP log and Lab sets once the realm name is known.
- **Talents, Hunter:** the theorycraft Survival: Melee Weave (Raid) build is removed.
- **Leveling weights 50-59:** with Gear for Raiding on, solo and dungeon weights slide toward your level-60 raid weights from 50; with it off they stay pure leveling weights until 60. PvP leveling weights slide toward the matching level-60 PvP weights.
- **Fixed (enchanters):** Bind on Equip gear that is already bound to you now gets the disenchant mark.
- **Fixed:** armor of 1,000 or more (like 1,739 Armor on a shield) counted as 0; thousands separators now read in every language.
- **Paladin weights:** Holy dungeon leveling weights count heal crit as Spell Crit, so Illumination and Healing Light adjust it.
- **Paladin weights:** Oath of Light now lasts 60 minutes (November 25 hotfix), so mana stats count slightly less on the Holy dungeon leveling weights.

### 3.9.3 (Talents 1.4.10)

- **Talents, Mage:** the AoE model is reworked (Permafrost, Frost Nova cycles, Ice Barrier, Cone of Cold, Ice Block). Frost: AoE Leveling and Frost: AoE PvP Leveling take their points in a better order, 6-10% faster; Arcane: AoE Leveling and Arcane: AoE PvP Leveling are retired (about 47% slower). Frost: AoE Leveling's notes add Arcane Missiles at 10-15 and 19 and optional Flamestrike pulls at 16-18.
- **Mage weights:** AoE leveling weights follow the new model and talent orders, with Hp5 capped (it had reached 70 at level 34).

### 3.9.2 (Talents 1.4.9, Roadmap 3.4.2, Roster 1.2.2)

- **Talents, Druid:** Balance and Restoration builds searched again for the November 25 Balance changes (Starlight Wrath, Moon and Stars, Improved Starfire at 2 points, Dreamstate); the old ones reset your talents. Balance: Raid and Hurricane Farming are hidden for now.
- **Druid weights:** Balance and Restoration weights follow the new talents.
- **Talents, Hunter:** Summon Hawk's +5% crit (November 25 hotfix) is in. Marksmanship: Melee Dungeon and Beast Mastery: Dungeon Leveling take their points in a better order, and the Hunter dungeon weights follow it. With Summon Hawk, Crit and Hit count less on the shooting leveling weights.
- **Fixed (enchants):** Projected Enchant names the recipe for the item's own slot (bracers and boots showed the chest one), recipe tooltips list only their own slots, and boots get the enchants that were missing. "Safe to disenchant" no longer shows on what you wear.
- **Roadmap:** full loot for Krol'dok Stronghold, The Drowned City, Alcaz Prison and Blackmaw Hold, plus The Shaper's Terrace (58-60).

### 3.9.1 (Talents 1.4.8)

- **Talents, PvP leveling:** every PvP leveling build searched again on total leveling time, questing plus world fights. 24 builds are faster: Shaman 16-18%, Hunter 7-10%, Rogue 2-6%, the others up to 5%. Restoration Shaman PvP is removed.
- **PvP leveling weights:** measured again from each new PvP build; they stay PvP weights up to 59, and your talents keep their full effect on them.
- **Talents, Frost AoE Leveling note:** says how to play it: one or two mobs at a time until 24 (Arcane Missiles or Frostbolt), then the Blizzard pull once Improved Blizzard has all 3 points (was 22). Talent order unchanged.
- **Daylight UI Rich tooltips:** Spell Impact and Roster section titles are boxed like the card's tags.
- **Fixed (enchanters):** soulbound gear an alt could use now gets the disenchant mark too, since it can't be sent to that alt.
- **Changed:** the Protocol tab is now called **Settings**.
- **Fixed (RestedXP):** the offer to turn off its Item Upgrade tips works again; it missed characters whose realm name the game reported empty.
- **Fixed:** Gear for PvP no longer changes the weights of your PvE off-specs; an off-spec is scored for PvP only when it is a PvP profile itself. Low-Attack-Power tank profiles now get the PvP adjustments.

### 3.9.0 (Talents 1.4.7, Roster 1.2.1)

- **Enchanters:** Enchanting recipe tooltips show what the enchant is worth on your gear, off-specs and alts, and the best recipe for each slot gets a green arrow in Daylight UI's profession window. Projected Enchant says whether you know the recipe (with an option to project only enchants you can make), and gear that is no upgrade for anyone gets a disenchant mark in your bags.
- **Enchant and set data:** read again from the current game client. Minor Stats (chest) is +1 to every stat (was counted as +2), new Lesser Spirit (+4) and Lesser Intellect (+3) suggestions, and the 9 Tier 1 sets now count their set bonuses.
- **Fixed:** Talents' level-up reminder no longer prints the next talent twice.
- **Fixed (French client):** bonus armor, Defense and weapon skill (+3), critical strike, spell critical strike, dodge, parry and block chance, and Mana and Health per 5 sec. on gear are counted.

### 3.8.1 (Talents 1.4.6, Roadmap 3.4.1)

- **Talents, solo leveling builds:** 22 builds searched again after model fixes (Mage AoE pulls with Blink and a check on how likely a pull kills you, Nightfall, Insect Swarm, Heart of the Wild). Fury two-hander about 4% faster (deep Fury, Bloodthirst at 40), Arcane AoE 3.5-4%, Protection Warrior, Demonology and Beast Mastery shooting about 2%, the others 0.1-1.5%. Notes rewritten; Retribution is now the fastest Paladin solo build in quest gear.
- **Solo leveling weights:** rebuilt for Warrior, Hunter, Mage, Warlock, Priest, Paladin and Druid. Frost AoE Mage Intellect, Spirit and Mp5 count for much more (Stamina no more than Intellect), Hunter ranged weapon DPS for about half, Affliction Spirit for about a quarter more.
- **Fixed:** Korean and Traditional Chinese Spell Impact shows its own word for DPS again (Talents' role filter replaced it).
- **Fixed:** Roadmap's "...and N more" in Russian and Traditional Chinese no longer clashes with XP Bar and Roster.

### 3.8.0 (Talents 1.4.5, Roster 1.2.0)

- **Talents, Retribution dungeon build:** searched again on a model checked against logged Ret Paladins (two-hander, mana over a run of pulls, Seal of Command at 7 procs a minute): about 1.9% faster. The note says Blessing of Wisdom and when to use Consecration.
- **Retribution dungeon weights:** rebuilt for it. Mp5 and Spirit count for more, Spell Power a little more.
- **Talents, dungeon DPS builds:** Affliction, Demonology, Destruction, Shadow Priest, Balance and Enhancement searched again on dungeon models checked against logs (Rain of Fire and Hellfire on packs, Shadow Word: Pain on every pack mob, Hurricane): Affliction about 4% faster, Shadow 2-3%, Balance 1.5-3.5%, the others 0.3-0.6%.
- **Their dungeon weights:** rebuilt. Warlock Spirit counts for less, Shadow Spirit for nothing from 45, Balance spell crit for about twice as much from 40, Enhancement hit for about twice as much from 50.
- **Talents, Hunter dungeon builds:** searched again after fixing the Hunter dungeon model from logged Hunters (Multi-Shot and Explosive Trap hit about 2.6 mobs, Volley stops Auto Shot): Beast Mastery about 3% faster, Survival about 2.5%, Marksmanship about 1%. **Hunter dungeon weights** rebuilt: crit a little lower from 40, Intellect higher.
- **Talents, Cat dungeon build:** searched again after fixing the Cat dungeon model from logged Feral Druids (Rip and Rake stop ticking when a trash mob dies): about 0.5% faster; Rip bosses, Ferocious Bite on trash from 32. **Cat dungeon weights** rebuilt: hit and weapon DPS higher.

- **Daylight UI Rich tooltips:** Gear Judge's lines draw as the card's own rows. The Upgrade / Downgrade verdict is a colored tag in the card's header, Spell Impact gets a section with each spell's full name and its numbers under it, and Roster upgrades show each alt's name, gain, spec and when without being cut short. The game's tooltip and Daylight UI's Simple look are unchanged.
- **Fixed:** with a Talents build picked, the profile name shows that build (a Marksmanship build said "Beast Mastery: Solo Leveling").
- **Fixed:** Talents' "Panel beside the talent window" no longer unticks itself. The panel's X now hides it until you open the talent window again; untick the box to turn it off.

### 3.7.0 (Talents 1.4.4)

- **Talents, dungeon tank builds:** all four searched again on a tank model checked against dungeon logs, each a little faster: Protection Paladin about 0.7%, Protection Warrior 0.15%, Shaman tank 0.1%, Bear 0.05%. The Shaman tank build still ends at 30.
- **Dungeon tank weights:** rebuilt for these builds. Block value counts for less, Bear Dodge and Defense for more, and Shaman tanks rate Intellect above Stamina at 30.
- **Spell Impact, add your own spells:** the Add Spell button in the Spell Impact tab (`/sgj spells`) adds any other damage or healing spell you know, such as Blizzard, Cone of Cold, Fire Blast, Rend or Prayer of Healing, to the spell list and the tooltip. Ground spells like Blizzard, Consecration and Rain of Fire are included and count 3 mobs with Count extra targets on.
- **Fixed:** Spell Impact's Rows choice is saved per character (a Paladin's "melee" showed on a Mage).
- **Fixed:** per-character settings and the plugins' saved data no longer look reset on logins where the game gives no realm name (a recent change against layer hopping).

### 3.6.1 (Talents 1.4.3)

- **Talents, dungeon healer builds:** all five searched again on a healer model checked against dungeon logs. Restoration Shaman about 4.5% faster, Holy Priest 4%, Restoration Druid 1.5%, Holy Paladin 1.4%, Discipline 0.9%.
- **Dungeon healer weights:** rebuilt on the new model. Stamina and Armor follow how often healers really get hit (much lower), and damage stats never rate above Stamina.

### 3.6.0 (Talents 1.4.2)

- **Spell Impact tab (new, WoW Forever):** Spell Impact has its own tab in the Gear Judge window (`/sgj spells`, or Spell Impact Options under Tooltip Visuals). It lists every main spell you know with your current gear (per cast, per second, per mana), compares any item you drag in, shift-click or hover, and holds the options: which rows to show, how many tooltip rows, target level (your level up to a boss), the most mana-efficient heal rank for downranking, extra targets for chain and area spells, and spell rank on or off.
- **Talents, Mage PvP leveling:** judged by total leveling time, questing plus world fights. Frost, Arcane and Fire quest single target and are 5-8% faster; new Frost and Arcane AoE PvP builds for players who pull packs.
- **Talents, Arcane: AoE Leveling:** a faster talent order (about 6%).
- **Mage PvP weights:** follow the solo weights again; the AoE PvP builds use the AoE weights.
- **Talents, Warlock PvP leveling:** judged by total leveling time, questing plus world fights. Affliction and Demonology take their solo talents and Destruction a new order: 8-12% faster.
- **Warlock PvP weights:** Affliction follows the solo weights again (small changes).

### 3.5.0 (Talents 1.4.1)

- **Spell Impact (new, WoW Forever, on by default):** item tooltips show how an item changes your main spells at the highest rank you know. Casters see damage per second and per mana (healers: healing), for example "Frostbolt DPS 152 > 158, DPM 1.42 > 1.47"; melee sees auto-attack damage per second and damage per use of the main abilities (Retribution, Enhancement and Feral get their melee abilities instead of spells). Now in yellow, with the item in green (better) or red (worse). Against a mob of your level, before talents.

- **Talents, fix:** Priest build notes show Dark Inspiration in your language instead of English.
- **Talents, Druid PvP leveling:** judged by total leveling time, questing plus world fights. Feral now fights in Cat Form and is about 10% faster; Balance about 4% and Restoration about 9%, all close to their solo builds.
- **Druid PvP weights:** Feral PvP uses Cat weights; the other Druid PvP weights follow the solo weights again.

## 🚀 Key Features

### ⚔️ Built for WoW Forever

- **Level-60 weights for every class**, worked out with each build's own talents: damage and tank profiles from the wowsims Forever simulator, healer profiles from a healing model in which healers downrank as they do in game.
- **Profiles that match how you play:** Raid, Solo Leveling, Dungeon Leveling, PvP Leveling, AoE Farming and PvP, named after the builds in the Talents plugin (for example "Arms: Raid", "Holy: Dungeon Leveling").
- **Leveling weights level by level** for every Forever spec, from 10 to 59, built from the talents, spells and gear stats each spec actually has at that level. Your actual talents adjust them, and so does your gear (`/sgj gearpoint`).
- **Hit and defense targets follow your level.** While leveling that's 5% hit (4% spell hit) against same-level mobs. With **Gear for Raiding** on, the targets rise step by step toward the raid caps (8% hit, 17% spell hit, 440 Defense, uncrushable) from level 50.
- **Gear for PvP:** Stamina, armor and burst count for more, and hit stays at the player-vs-player caps. The first time a realm looks like a PvP realm, Gear Judge offers to turn it on.
- **Relics are rated**, and new race/class combinations are supported.

### 🧠 Dynamic "Cap Guardian" Engine

The Judge watches your stats in real time and penalizes gear that would drop you below a critical threshold.

1. **Weight scalers (proactive):** hit and defense weights shrink as you approach your caps, so every item is scored with your current needs in mind.
2. **Cap Guardian (reactive):** if you're at or above a cap and a swap would drop you below it, the item gets a score penalty and a tooltip warning.

- **Tank defense:** 490 at 70 on TBC, 440 at 60 on Era, and on Forever it rises gradually to 440 from level 50 (with Gear for Raiding on). Only applies when your profile weights defense.
- **Judged without buffs:** caps and thresholds read your gear and talents, not the food, elixirs or party buffs you happen to have on.
- **Buff Assumptions (all versions):** turn on **Assume Raid Buffed** or **Assume World Buffed** to credit the buffs you'd have in a group, raid or with world buffs.
- **Hybrid live preview:** tooltips answer *"if I swap this piece, where does my hit land?"* without you equipping it.

### 🔮 Smart Projection (SimC-Lite)

- **Gem simulator (TBC):** three strategies — **The Skeptic** (empty sockets = 0), **The Casual** (respect socket colors), **The Pro** (min-max, off-color gems included).
- **Gem quality tier (TBC):** project sockets with Common, Uncommon, Rare or Epic gems.
- **Enchant projector:** compare items as if they had the best enchant for your level and spec. Your worn item shows which enchant that is.
- **Meta gem enforcement (TBC):** detects when a swap would turn off your Meta Gem.
- **Progression-aware gem pool:** on TBC progression servers, projected gems follow the **Content Phase** set in Roadmap.

### 📊 Tooltip Verdicts

Hover any item: world drops, vendor goods, quest rewards, dungeon loot or AH listings.

- **Judge's Score** for your active spec (and any tracked off-specs).
- **Item Score:** the item's own score in its slot, and the score of what you wear there.
- **Spell Impact (WoW Forever, on by default):** how the item changes your main spells at the highest rank you know, now vs. with the item. Casters see damage per second and per mana (healers: healing), melee sees auto-attack damage per second and damage per use of its main abilities. Turn it off under **Tooltip Visuals**.
- **Upgrade / Downgrade verdict** with the score difference. One-handers for dual wielders are judged in the hand where they gain the most.
- **Other spec (Dual Specialization):** an extra line when an item upgrades the spec you're not in.
- **Context warnings:** cap breaks, set bonus loss, meta deactivation, missing enchants, off-hand requirements and more.
- **Shift-only mode:** show verdicts only while holding **Shift**.

### 🎒 Bag, Loot, Quest & Profession Overlays

Turn the bag and loot arrows and the loot alerts on or off in **Settings → Interface Options**.

- **Bag upgrade arrows** (**on** by default): green and red arrows on bag items, and a blue arrow for an upgrade for one of your Off-Specs or your other spec. Works with Blizzard bags, **Bagnon**, **ElvUI**, **GudaBags**, **DaylightUI** (bags and bank, WoW Forever), **EllesmereUI** (bags and bank) and **XLoot**. Baganator: the arrow is a **Sharpie's Gear Judge** widget in Baganator's *Icons* tab, and SGJ can also be picked under *Upgrade detection* for the `upgrade` search.
- **Fast bag arrows** (on when bag arrows are enabled): quick single-slot scoring, with a full check for set pieces and weapons.
- **Loot roll arrows** (**off** by default): highlights the best upgrade on group loot popups.
- **Loot upgrade alerts** (**on** by default): when an item you loot or receive is an upgrade, a small alert shows it with the gain. Click it to equip (out of combat), right-click to close.
- **Minimap button:** left-click opens the window, right-click lists every page plus Zone Quests, What's New and Sharpie's Leveling Guide or Loot Tracker if installed. Hover it for your profile, total score, upgrades in your bags, talent points to spend and time to level. Titan Panel, Bazooka and ElvUI's LDB DataTexts can show the score and upgrade count. The window also has a keybind (Key Bindings > AddOns > Sharpie's Gear Judge).
- **Equip Best Upgrade:** a keybind (Key Bindings > AddOns > Sharpie's Gear Judge) or `/sgj equip` puts on the biggest upgrade in your bags, one item per press (out of combat). Bind-on-Equip items show the game's bind confirmation first. Works in a macro, so it can go on a controller button.
- **Quest reward overlays:** marks the best choice among quest rewards, in the game's quest window and in **DaylightUI**'s NPC window (WoW Forever).
- **Profession arrows** (always on): recipes that craft an upgrade for you get a green arrow, in Forever's professions window (**DaylightUI**'s too) and in the Classic profession and Enchanting windows (Era, TBC).

### 🏠 Home Page

The window's first tab (`/sgj` → **Home**): your name, level and total score, then a card from every installed Sharpie's addon: **Your Gear** (profile, score, missing enchants, the biggest upgrades in your bags, an Equip Best Upgrade button and Details for the My Gear tab), **Talent Builds** (your build's progress and next talent), **Roadmap** (the best upgrade per slot from your last scan and where it drops), **XP Tracker**, **Sharpie's Leveling Guide** (chapter, step and time left), **Sharpie's Loot Tracker** (session value and gold per hour) and a list of Sharpie's addons with their versions.

### 🧾 My Gear

Your equipped gear in detail (`/sgj` → **My Gear**, or **Details** on the Home page's Your Gear card).

- **Left:** missing enchants (click to flash their slots), your hit caps (and defense for tanks) as bars and, with the Roadmap, how many slots it has a target for.
- **Middle:** your character with each slot's score beside it and, with the Roadmap, its best item for the slot and the gain. Click a slot for its score breakdown.
- **Right:** your weighted stat totals.

### ⚔️ Weapon Thunderdome (built-in)

A core `/sgj` tab: compare six weapon setups (two-hander, one-hand + off-hand, dual wield) side by side without equipping anything, with the winner and a ranking of every setup. This is **not** the full Laboratory paperdoll.

### 📐 Stat Logic

Your active profile, your cap rings (hit, defense and the like, picked for your role) and every stat weight. Hover a bar for the math behind it. Click a stat and the **Why** panel shows where its weight comes from: the model's number for your level, what each of your talents adds or takes away, a hit cap you've reached, the weight at your next levels, and what the stat is worth on your gear.

### 🔬 The Laboratory Plugin

*(Separate addon: **SharpiesGearJudge_Laboratory**)*

- Build and compare full gear sets without owning the items: drag items from chat or bags onto a virtual paperdoll.

### 🗺️ The Roadmap Plugin

*(Separate addon: **SharpiesGearJudge_Roadmap**)*

- Ranks dungeons and quest zones by the upgrades they hold for your character, with each dungeon's boss loot and quest rewards, and a quest list per zone showing each quest's best reward for you.
- **Zone Quests (WoW Forever, needs QuestieDB):** `/sgjq` lists every quest you can pick up in the zone you're in, for your class, race and level. Click one for a waypoint to the quest giver.
- **Content Phase** dropdown (TBC progression) sets which projected gems are available. Without Roadmap, the phase setting exists but has no in-core UI.

### 📋 The Roster Plugin

*(Separate addon: **SharpiesGearJudge_Roster**)*

- **Alt upgrades on tooltips:** hover a tradeable item to see which of your other characters it upgrades, and by how much.
- **Roster grid:** a tab with one column per character and each slot's item and score, so you can see who needs gear most.
- **BoE Finder:** lists the tradeable items your characters hold (bags, bank and mail) that upgrade another of your characters, and who to send them to.

### 🌳 The Talents Plugin

*(Separate addon: **SharpiesGearJudge_Talents** — WoW: Forever only)*

- Talent build guide from level 10 to 60: the next talent glows in the talent window, a side panel shows your progress, and off-build points are flagged.
- Builds for every class, sorted by **Max Level**, **Leveling** (Solo / Dungeon), **Farming** or **PvP** and by role.
- **Learn Next:** a button in the panel picks your build's next talents, one for each unspent point. Click **Apply Changes** in the talent window to keep them.
- **Dual Specialization:** from level 40 each spec keeps its own build.
- Gear Judge's weights follow the chosen build: its leveling profile while you level, its level-60 profile at 60.
- **Browse every build online:** [Forever Class Builds](https://sharpiesgearjudge.web.app) lists each class's builds with their talent order by level and the leveling stat weights Gear Judge uses. It's updated as builds change, so it can be a little ahead of the latest release.

### 📈 The XP Plugin

*(Separate addon: **SharpiesGearJudge_XP**)*

- Experience bar with rested XP and quest turn-in projection, upgrades waiting in your bags, a level-up gear alert and a warning before your leveling weights change.

### 👥 Off-Specs & Dual Specialization

- **Off-specs:** tick the profiles a character also plays in **Settings → Off-Specs** (saved per character), and tooltips show an *(off-spec)* upgrade line for each.
- Off-spec upgrades are judged against the **best gear you own** for that profile: what you wear, your bags, and your bank as seen on your last visit. A Feral Druid sees whether a healing drop beats the healing set in the bank, not the cat gear it's wearing.
- Leveling profiles follow your level, and each profile is scored with the talents you last played it with.
- **Dual Specialization (WoW Forever, Season of Discovery, TBC Anniversary):** each spec keeps its own scoring profile (and Gear for PvP on Forever).

---

## 💻 Slash Commands

| Command                 | Action                                                              |
| ----------------------- | ------------------------------------------------------------------- |
| `/sgj` or `/judge`      | Open or close the Gear Judge window                                 |
| `/sgj config`           | Open **Settings**. `/sgj options` works too.                        |
| `/sgj import`           | Import weights (Pawn strings, Sixty Upgrades)                       |
| `/sgj simple`           | Toggle shortened stat names in tooltips                             |
| `/sgj colors`           | Toggle stat colors in tooltips                                      |
| `/sgj whatsnew`         | Show what changed in this version, on the Home page                 |
| `/sgj equip`            | Equip the biggest upgrade in your bags (one item per use)           |
| `/sgj pvp`              | Toggle **Gear for PvP** (WoW Forever)                               |
| `/sgj jc`               | Toggle Jewelcrafter gem evaluation (TBC)                            |
| `/sgj hitcheck`         | Show your hit, where it comes from, and your targets (WoW Forever)  |
| `/sgj gearpoint`        | Show where your gear sits between your gear points (WoW Forever: fresh level 60, pre-raid and Tier 1) |
| `/sgj talents`          | Show the talents Gear Judge reads and the profile it picks          |
| `/sgj dualspec`         | Show what Gear Judge reads for each spec                            |
| `/sgj realm`            | Show what the PvP realm check reads                                 |
| `/sgjsave`              | Reload the UI to save addon data to disk                            |
| `/sgjwipe`              | Reset all Gear Judge settings to their defaults                     |

Gear Judge also has a page under **Game Menu → Options → AddOns** to open the window or its settings, see What's New and bring back the minimap button.

---

## ⚙️ Settings Guide

Open **Settings** from the Gear Judge window or with `/sgj config`.

### Interface Options

- **Hide Minimap Button** — Remove the minimap icon.
- **Hide Tooltip Verdict** — Disable SGJ lines on item tooltips.
- **Show Only via Shift Key** — Verdicts appear only while holding Shift.
- **Bank Alt Mode (This Character Only)** — Off by default, saved per character. Hides that character's own scores, upgrade arrows and loot alerts; Roster's upgrade lines for your other characters and the disenchant mark still show.
- **Mute Error Sounds** — Stop the error sound when clicking invalid items.
- **Disable Conflict Check** — Stop the chat warning about Pawn/Zygor.
- **Show Bag Upgrade Arrows** — **On by default.** Green/red arrows on bag items.
- **Fast Bag Arrows** — On by default; only applies when bag arrows are enabled.
- **Off-Spec Upgrade Arrows** — On by default. A blue bag arrow for items that are an upgrade for a ticked Off-Spec or your other Dual Specialization spec, but not for your main profile.
- **Show Loot Roll Arrows** — **Off by default.** Arrows on group loot frames.
- **Show Loot Upgrade Alerts** — **On by default.** An alert when an item you loot or receive is an upgrade.

### Tooltip Visuals

- **Compact Equip Text** · **Shorten Stat Names** · **Colorize Stats**
- **Show Spell Impact** (WoW Forever) — how an item changes your main spells. **Spell Impact Only With Shift** shows that block only while you hold Shift; the verdict always shows.

### Comparison Logic

- **Enchant Mode** — Off (Raw Stats) / Current Only / Project Best.
- **Gemming Logic** (TBC) — The Skeptic / The Casual / The Pro.
- **Gem Quality** (TBC) — Common / Uncommon / Rare / Epic tier used when projecting empty sockets.
- **Shield Tanks: No Two-Handers** — On by default. With a shield tank profile, two-handers are never shown as upgrades.

### Buff Assumptions (all versions)

Gear is always judged without the buffs you happen to have on. These add the ones you'd have in a group or raid.

- **Assume Raid Buffed** with a **Raid Buff Preset** — Off / Full Raid / 5-Player Group (Era, Forever) or Off / 25-Man Full / 10-Man Minimal (TBC).
- **Assume World Buffed** with a **World Buff Preset** — Off / Full World Buffed / DM Tribute Only.
- **Assume Consumables** — Assume temporary weapon buffs like Sharpening Stones or Weightstones.
- **Gear for Raiding** (WoW Forever, on by default) — Only changes scores at levels 50-59 (at 60 the raid caps always apply). On: hit and tank defense count up to the raid caps, and your leveling weights shift gradually toward your level-60 weights. Off: gear is judged for leveling until 60; turn it off if you won't raid. Greyed out while Gear for PvP is on.
- **Gear for PvP** (WoW Forever, off by default) — Score gear for fighting other players. Saved for each spec.

Your own racials are always applied.

### Character Profile

- **Active Scoring Profile** — **Auto-Detect** picks a profile from your talents. It does not pick imported Pawn profiles. Hybrid builds may show an "uncertain" note in Stat Logic, so pick one by hand if needed.
- **Delete Custom Profile** — Remove a profile you imported.

### Tooltip Sections

A box for each part of Gear Judge's item tooltips, all on by default, with a sample tooltip beside them that changes as you tick them.

- **Essential:** Judge's Score · Upgrade or Downgrade % · Item Score.
- **Helpful:** Verdict Profile · Off-spec upgrades · Show Other Spec on Tooltips (Dual Specialization) · Set bonus gained or broken · Show Spell Impact (WoW Forever) · Roster: your alts' upgrades (with Roster).
- **Extra:** Judge's Notes and proc estimates · Projected enchant and gems · Stat gains and losses · Equipped tag and the ring or trinket compared · Safe to disenchant (enchanters).

### Off-Specs

- Tick the profiles this character also plays. Tooltips show an upgrade line for each, judged against the best gear you own for it (worn, bags, bank).

---

## 📥 Importing Custom Weights

Import **Pawn strings** (from SimC or WowSims) or **Sixty Upgrades** exports:

1. Copy your Pawn string or Sixty Upgrades export.
2. Type `/sgj import` in game (or use **Import Pawn String** in Settings).
3. Paste and confirm. SGJ creates a custom profile you can select in Settings.

---

## 📥 Installation & Compatibility

One download for every client. SGJ detects which game you're running:

| Client                      | Support                                                                                      |
| --------------------------- | -------------------------------------------------------------------------------------------- |
| **Classic Era (1.15.x)**    | Hit %, Defense skill, T0–T3 sets, vanilla proc logic                                         |
| **TBC Anniversary (2.5.x)** | Combat ratings, gems, meta gems, TBC sets, progression gem phases                            |
| **WoW: Forever**            | Sim-built weights, level-by-level leveling weights, PvP weights, relics and class combinations |

### Install

Install with the CurseForge app, or extract the `SharpiesGearJudge` folder into your game's `Interface/AddOns` folder:

- `_classic_era_/Interface/AddOns` — Classic Era
- `_anniversary_/Interface/AddOns` — TBC Anniversary
- `_forever_/Interface/AddOns` — WoW: Forever

### Optional plugins

- **SharpiesGearJudge_Laboratory** — Virtual paperdoll / loadout testing.
- **SharpiesGearJudge_Roadmap** — Zone and dungeon loot rankings, and Content Phase control.
- **SharpiesGearJudge_Roster** — Alt upgrades on tooltips, a grid of every character's gear scores, and the BoE Finder.
- **SharpiesGearJudge_Talents** — Talent build guide for WoW: Forever, linked to Gear Judge's weights.
- **SharpiesGearJudge_XP** — Gear-aware experience bar.

### Supported bag addons

Blizzard default bags, **Bagnon**, **ElvUI Bags**, **Baganator**, **GudaBags**, **DaylightUI Bags**, **EllesmereUI Bags**, **XLoot** (loot rolls).

### Localization

English, plus German (**deDE**), Spanish (**esES**, **esMX**), French (**frFR**), Brazilian Portuguese (**ptBR**), Russian (**ruRU**), Korean (**koKR**) and Traditional Chinese (**zhTW**). In Korean and Traditional Chinese the interface is translated, but some profile names and TBC gem and enchant names still show in English.

---

## 🏗️ How It Works (Brief)

```
Item tooltip / bag link
    → Parsers/Parse.lua (scan stats, procs, sockets, set headers)
    → Engine/Helpers.lua (raw stats, ProcDB, gem/enchant projection)
    → Engine/Evaluator.lua (character score, upgrade delta, cap guardian)
    → UI/Judge.lua / UI/Interface.lua (draw tooltip verdict or bag arrow)
```

Set bonuses, meta requirements, weapon specialization, and raid-buff-adjusted caps are applied in the scoring engine — not as flat per-stat multipliers on individual items.

---

## 📜 License

- **Code:** MIT License.
- **Stat weights** (from 3.3.3): [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You can use them in your own addon, as long as you credit Sharpie's Gear Judge by Supersharpie and link back to it or to the [builds site](https://sharpiesgearjudge.web.app).
- See [LICENSE](LICENSE) for which files that covers. Earlier versions stay MIT.

## Credits

- **Author:** SuperSharpie
- **Version:** 3.16.1 (Classic Era, TBC Anniversary & WoW Forever)
- **GitHub:** [Supersharpie/SharpiesGearJudge](https://github.com/Supersharpie/SharpiesGearJudge)
- **Discord:** [Join the Theorycrafting Hub](https://discord.gg/aYmhmtGxYs)
- **Feedback:** Found a weight that feels off? Drop by the Discord or open an issue on GitHub!

For detailed version history, see [CHANGELOG.md](CHANGELOG.md).
