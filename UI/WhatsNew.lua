local addonName, MSC = ...
local L = MSC.L

-- =============================================================
-- WHAT'S NEW
-- =============================================================
-- A short rundown of the release plus the Discord invite, in a card at the
-- bottom of the Home page (3.12.0; it was a popup). After an update, one chat
-- line points to it and the window opens on Home. The last version seen is
-- stored per account in SGJ_Settings.LastSeenVersion. /sgj whatsnew opens it.
--
-- Update WHATS_NEW for each release. forever = true lines only show on the
-- Forever client; classic = true lines only show on Era and TBC; era = true
-- lines only on Era (not Season of Discovery). { version = "v3.11.4" } starts an older
-- release's group (a small heading on the Home card). plugin = "<folder>" lines only
-- show when that plugin is loaded (3.12.0). Keep it
-- short: the full list lives in CHANGELOG.md.

local DISCORD_URL = "https://discord.gg/aYmhmtGxYs"

local WHATS_NEW = {
    { version = "v3.16.1" },
    -- v3.16.1
    { text = "Wearing your off-spec set? Tooltips now say You already own better when better gear for your main spec is in your bags or bank, and loot alerts skip the item." },
    { text = "Set bonuses now count for the Dungeon Set 0.5 versions sold by Mokvar and Deliana, the item level 60-61 Tier 1 pieces and some PvP cloth gloves.", forever = true },
    { version = "Roadmap 3.8.1" },
    { text = "Roadmap: the Vendors row now has the Dungeon Set 0.5 pieces from Mokvar and Deliana, and Pix Xizzix's gear in Booty Bay with its token cost.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: the Wish List at the Auction House now finds auctions for any item with a suffix, such as any cloak of the Bear.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { version = "v3.16.0" },
    -- v3.16.0
    { text = "Tooltips: Gains and Losses now show the Spell Power on healing items for damage casters. The upgrade score was already right.", forever = true },
    { text = "Off-Specs: item tooltips now say when an item is no upgrade for any off-spec you ticked." },
    { version = "Talents 1.6.3" },
    { text = "Talents: hover a talent your build takes later to see what a point in it is worth, and from which level.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Talents: Flex Points no longer marks a talent as cheap to move when another talent in your build needs it.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { version = "v3.15.1" },
    -- v3.15.1
    { text = "Hit from set bonuses was counted twice (two Devilsaur pieces showed 4% hit instead of 2%), so the hit cap was reached too early. Fixed.", forever = true },
    { text = "Mage: Spell Impact and leveling weights follow the December 22 spell changes, and Arcane and Fire raid weights are measured again.", forever = true },
    { version = "Talents 1.6.2" },
    { text = "Talents: new Mage talent orders for Frost AoE and Fire leveling (solo and PvP) and for Arcane raid.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Talents: the build panel scales with the talent window when you scale it with BlizzMove, and the mouse wheel scales Gear Judge's own talent window.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { version = "Roadmap 3.8.0" },
    { text = "Roadmap: the Wish List at the Auction House now works with ForeverForge Auction's window too.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    -- Roadmap 3.7.2 (released 12-21, shown since this core release)
    { version = "Roadmap 3.7.2" },
    { text = "Roadmap: 33 more quests with gear rewards, mostly level 54-60 in Mount Hyjal, and a Hyjal Summit row for the Tier 1 helms and shoulders.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: quests list all their gear rewards now (24 items were missing), with corrected levels and factions.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { version = "v3.15.0" },
    -- v3.15.0
    { text = "Spell Impact: every spell's rank now shows in the Live Spell Matrix, short (R4) so each spell fits on one line. Turn off Short ranks in the tab for the full text.", forever = true },
    { version = "Roster 1.5.1" },
    { text = "Roster: the BoE Finder now lists items with different random suffixes (\"of the Bear\", \"of the Eagle\" ...) separately.", forever = true, plugin = "SharpiesGearJudge_Roster" },
    { version = "Talents 1.6.1" },
    { text = "Talents: the early points from the Legacy perk Talented count now, in Flex Points and in the level shown for each talent.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { version = "Roadmap 3.7.1" },
    { text = "Roadmap: the Wish List beside the Auction House now scales with the Auction House window when you scale it on its own (with BlizzMove, for example).", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    -- Talents 1.6.0 and Roadmap 3.7.0 (show with the next core release)
    { version = "Talents 1.6.0" },
    { text = "Talents: a new talent window you can turn on in Talent Builds (Use Gear Judge's talent window). Its Flex Points button marks the points your build would hardly miss.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Talents: already have talents? The builds closest to your points are marked Closest, and hovering a talent your build doesn't take shows which points you can give up for it.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { version = "Roadmap 3.7.0" },
    { text = "Roadmap: take items off your Wish List at the Auction House, or open the full list from there.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: gear from content that isn't in the game yet, such as Ahn'Qiraj and Naxxramas, no longer shows.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { version = "v3.14.0" },
    -- v3.14.0 (with Talents 1.5.3, Roster 1.5.0, Roadmap 3.6.2, Laboratory 3.1.8)
    { text = "Raid weights now keep adjusting past pre-raid gear, up to Tier 1, as your gear improves, and every class's raid weights are measured again, now with Pix Xizzix and Dungeon Set 0.5 vendor gear.", forever = true },
    { text = "New Bank Alt Mode (Settings > Interface Options) hides a bank character's own scores, upgrade arrows and loot alerts." },
    { text = "Every class: leveling weights measured again on updated leveling gear.", forever = true },
    { text = "Feral Cat and Bear raid weights corrected (the simulation under-counted their weapon damage).", forever = true },
    { text = "Defense no longer reads as 0 on clients where the game's Defense value comes back empty, in Gear Judge, the Lab and the Roadmap." },
    { text = "Talents: new talent order for the Mage AoE Leveling build, with Flamestrike pulls from level 16 and Blizzard pulls from 22.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Talents: better talent orders for Hunter, Rogue and Balance Druid leveling builds, and Discipline PvP leveling takes Improved Mana Burn.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { version = "v3.13.1" },
    -- v3.13.1 (with Talents 1.5.2)
    { text = "Warrior, Paladin, Priest and Shaman: weights updated for the December 15 class changes, and Spell Impact shows the new numbers.", forever = true },
    { text = "Talents: new Warrior, Paladin, Priest and Shaman talent orders for the December 15 class changes, with rewritten build descriptions.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Shaman tank weights no longer value Parry far above Dodge.", forever = true },
    { version = "v3.13.0" },
    -- v3.13.0 (with Talents 1.5.1, Roadmap 3.6.1)
    { text = "Settings > Tooltip Sections: turn each part of Gear Judge's item tooltips on or off, with a sample tooltip that changes as you tick the boxes." },
    { text = "The mouse wheel now resizes the Gear Judge window anywhere over it, not only over the title row." },
    { text = "Warlock, Hunter, Mage and Bear Druid: weights updated for the December 11 hotfix. Bear weights now use Dire Bear Form from level 40.", forever = true },
    { text = "Talents: new Affliction and Demonology solo and Destruction PvP leveling orders for the December 11 hotfix, and corrected build descriptions.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    { text = "Roadmap: works with the newest QuestieDB, which no longer says Roadmap needs an update.", plugin = "SharpiesGearJudge_Roadmap" },
    -- v3.12.0 (with Roadmap 3.6.0, Talents 1.5.0, Laboratory 3.1.7, XP 1.3.0)
    { version = "v3.12.0" },
    { text = "Home page: a new first tab with your gear and bag upgrades, your talent build, Roadmap's best upgrades, XP, your Leveling Guide and Loot Tracker progress, and which of Sharpie's addons you have." },
    { text = "Stat Logic: click a stat to see why it is worth that: your talents, caps, later levels and your gear." },
    { text = "Minimap button: hover it for your total score, upgrades in your bags, talent points to spend and time to level. Titan Panel and ElvUI can show the score and upgrades too." },
    { text = "Gear Judge window: Escape closes it, it has its own keybind (Key Bindings > AddOns), Settings is the last tab, and right-clicking the minimap button also opens Zone Quests and Sharpie's other addons." },
    { text = "Home page: a banner with your portrait and class art, coloured cards with icons, and bars for your XP, talent build and guide progress." },
    { text = "Home page: your score counts up when it changes, bag upgrades pulse, and items show their icon. Your class crest also shows in the side columns of Weapon Thunderdome, My Gear and Settings." },
    { text = "The Receipt tab is now My Gear: missing enchants, your hit caps as bars and, with the Roadmap, its target item beside each slot. Slots show their quality colour, and the Home page's Gear card has a Details button to it." },
    { text = "What's New is now a card at the bottom of the Home page instead of a popup. After an update, a line in chat points to it." },
    { text = "A cleaner look in every tab: flat buttons, slim scrollbars and matching checkboxes. Settings > Classic Blizzard Buttons brings the old ones back." },
    { text = "Set bonuses that only improve healing no longer count as spell power for damage specs." },
    { text = "Equip Best Upgrade skips weapons you haven't trained yet, Spell Impact's Compare box clears properly, and the window no longer jumps when you drag it." },
    { text = "Roadmap: new layout. By slot lists your best upgrades from every dungeon and quest, Chain Upgrade plans a set dungeon by dungeon, and My Set shows it on your character.", plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: a new Auction House row ranks the random-suffix gear you can buy (\"of the Bear\", \"of the Eagle\" ...), each suffix that beats your gear on its own row.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: a new Vendors row ranks the gear vendors and reputation quartermasters sell, with the price and the reputation you still need.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: a new Crafted row ranks the gear you can make with a profession, with the skill it needs and where to get the recipe.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roadmap: a new Wish List keeps the items you want, several per slot. At the Auction House it searches for all of them and marks the ones that beat your gear.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Roster: a cleaner grid with each character's class colour on top, no red rows for empty slots, and full names (the tooltip tick and remove button show when you hover a name).", plugin = "SharpiesGearJudge_Roster" },
    { text = "Lab: Roadmap Picks now loads the set you planned in the Roadmap's My Set tab.", plugin = "SharpiesGearJudge_Laboratory" },
    { text = "Talents: long build descriptions no longer cover the settings.", forever = true, plugin = "SharpiesGearJudge_Talents" },
    -- v3.11.4
    { version = "v3.11.4" },
    { text = "Hunter and Warlock: weights and talent builds updated for the December 8-10 hotfix (pet auto attacks deal 17% less).", forever = true },
    { text = "Tier 1 sets: the new 4-piece bonuses from the December 10 hotfix (+24 Attack Power or +14 spell power) now count.", forever = true },
    { text = "Lesser Deflection on bracers and necklaces now counts +5 Defense.", forever = true },
    -- Talents 1.4.17 (shows with the next core release)
    { version = "Talents 1.4.17" },
    { text = "Talents: the build list says \"Fastest to 60\" and \"% slower to 60\" for the whole climb, and marks kills/h as \"now\" (your level only). Hover a build for details.", plugin = "SharpiesGearJudge_Talents" },
    -- Roadmap 3.5.1 (shows with the next core release)
    { version = "Roadmap 3.5.1" },
    { text = "Roadmap: the level range now leaves out rewards from quests far above it, and moving the level bar clears the old results.", plugin = "SharpiesGearJudge_Roadmap" },
    -- v3.11.3
    { version = "v3.11.3" },
    { text = "Level 60 melee and Hunters: hit is now valued up to 8%, the game's own cap against raid bosses (it was 9%).", forever = true },
    -- v3.11.2
    { version = "v3.11.2" },
    { text = "Opening your bags no longer causes a brief stutter." },
    -- v3.11.1
    { version = "v3.11.1" },
    { text = "Druid, Paladin, Priest, Rogue and Shaman: weights and talent builds updated for the December 7 class changes.", forever = true },
    { text = "Hunters: a ranged Beast Mastery Hunter is no longer mistaken for a melee build, and the melee leveling profiles are now called Melee: Solo Leveling and Melee: Dungeon Leveling.", forever = true },
    { text = "The Gear for Raiding setting now explains what it does: it only changes scores at levels 50-59.", forever = true },
    { text = "Trinkets that lower your chance to be dodged or parried, like the Adaptive Combat Assistant, now count that bonus.", forever = true },
    { text = "Roadmap: click a quest in the Quests tab and Sharpie's Leveling Guide walks you through it and the quests before it.", forever = true, plugin = "SharpiesGearJudge_Roadmap" },
    { text = "Priests with Spiritual Guidance and Shamans with Nature's Blessing: the tooltip's Healing gain or loss no longer counts the talent's bonus twice." },
}

-- "3.1.0-Forever" -> "3.1.0", so every edition shares one "last seen" value.
local function BaseVersion(v)
    return (tostring(v or ""):gsub("%-%a+$", ""))
end

local function CurrentVersion()
    local GetMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    local v = (GetMetadata and GetMetadata(addonName, "Version")) or MSC.Version
    return BaseVersion(v)
end

-- 3.12.0: plugin lines only for players who have that plugin
local function AddOnLoaded(name)
    if C_AddOns and C_AddOns.IsAddOnLoaded then return C_AddOns.IsAddOnLoaded(name) and true or false end
    return IsAddOnLoaded and IsAddOnLoaded(name) and true or false
end

-- 3.12.0: the notes live on the Home page (a full-width card at the bottom) instead of a popup.
-- Returns the lines for this game version and installed plugins (a table { header = "v3.11.4" } starts an
-- older release), and the version.
MSC.DiscordURL = DISCORD_URL
function MSC.GetWhatsNewLines()
    local lines, pluginOnly = {}, false   -- pluginOnly: lines left out only because their plugin isn't installed
    local header   -- { version = "..." } starts an older release's group; shown only if a line of it is
    for _, entry in ipairs(WHATS_NEW) do
        if entry.version then
            header = entry.version
        elseif (not entry.forever or MSC.IsForever) and (not entry.classic or not MSC.IsForever)
            and (not entry.era or (MSC.IsEra and not MSC.IsSoD)) then
            if not entry.plugin or AddOnLoaded(entry.plugin) then
                if header then lines[#lines + 1] = { header = header }; header = nil end
                lines[#lines + 1] = L[entry.text]
            else
                pluginOnly = true
            end
        end
    end
    -- A release can be all Forever-only lines; don't show an empty list elsewhere. An empty
    -- WHATS_NEW (a version still being worked on) says nothing about Forever.
    if #lines == 0 then
        lines[1] = (#WHATS_NEW == 0 or pluginOnly) and L["Small fixes and improvements."]
            or L["Fixes and improvements for WoW Forever; nothing changed for your game version."]
    end
    return lines, CurrentVersion()
end

-- /sgj whatsnew, the minimap menu and the Options page: the window on Home, scrolled to the notes
function MSC.ShowWhatsNew()
    if MSC.ShowHomeCard then MSC.ShowHomeCard("news") end
end

-- On login after an update: one line in chat instead of a popup, and the window opens on Home next time.
-- Waits a few seconds so the line isn't lost in the login spam.
local watcher = CreateFrame("Frame")
watcher:RegisterEvent("PLAYER_LOGIN")
watcher:SetScript("OnEvent", function(self)
    self:UnregisterEvent("PLAYER_LOGIN")
    if type(SGJ_Settings) ~= "table" then return end
    local current = CurrentVersion()
    if current == "" or SGJ_Settings.LastSeenVersion == current then return end
    -- Nothing written yet for this version: say nothing, and don't mark it seen.
    if #WHATS_NEW == 0 then return end
    SGJ_Settings.LastSeenVersion = current
    SGJ_Settings.LastTab = "ViewHome"
    local function say()
        print(string.format(L["|cff00ccffSharpie's Gear Judge|r was updated to v%s. See what's new at the bottom of the Home page: /sgj whatsnew"], current))
    end
    if C_Timer and C_Timer.After then C_Timer.After(6, say) else say() end
end)
