local addonName, MSC = ...

-- =============================================================
-- FOREVER LEVELING CURVES: ATTACH
-- =============================================================
-- Hand-written (not generated). Loads after every class file and every
-- <Class>_Curves.lua: hands each class its curves and rebuilds its level-band
-- rows (weights at the band's first level), so GetSpec's row checks, the
-- profile list and the XP plugin keep working. Band keys follow each class's
-- existing naming. A class's own PrettyNames win; SPEC_LABEL only names a
-- band the class file doesn't.
local BANDS = { {1, 10}, {11, 20}, {21, 40}, {41, 51}, {52, 59} }
MSC.LevelingCurveAlias = { Leveling_Ret = "Leveling" } -- Paladin's 52-59 default row

local SPEC_LABEL = {
    Leveling_DW = "Dual Wield", Leveling_Tank = "Tank", Leveling_Dagger = "Daggers", Leveling_Hemo = "Hemo",
    Leveling_Fire = "Fire", Leveling_AoE = "AoE Grinding", Leveling_Demo = "Demonology", Leveling_Healer = "Healer",
    Leveling_HealerDungeon = "Dungeon Healer", Leveling_TankDungeon = "Dungeon Tank", Leveling_RetDungeon = "Dungeon DPS", Leveling_ArmsDungeon = "Dungeon DPS",
    Leveling_Melee = "Melee/Survival", Leveling_Smite = "Discipline/Holy", Leveling_Caster = "Caster", Leveling_Bear = "Bear",
}

-- Level 50-59 drift toward the level-60 profile (2026-11-28, Level-60 pre-raid pass): the curve rows are pure leveling
-- weights through 59; MSC:GetLevelingRow slides a row toward the 60 profile its spec aims for, scaled so the profile's
-- norm key matches the row's. Two tracks: pve (solo + dungeon rows -> the 60 PvE profile, while Gear for Raiding is on and
-- PvP weights are off: MSC.GetRaidBlend) and pvp (the <role>_PvP twins -> the 60 PvP profile a Talents PvP build links
-- them to, or the class's 60 PvP profile Gear for PvP switches to (PvPCounterpart; Rogue by talents), while PvP weights
-- are on). Rows not listed stay pure through 59: Hunter melee, Mage AoE and Shaman tank aim at no 60 PvE profile of their
-- role (farm or none), and twins with no 60 PvP profile of their role.
-- { profile, norm key (ITEM_MOD_<key>_SHORT) }
local AP, RAP, SP, HEAL, STA = "ATTACK_POWER", "RANGED_ATTACK_POWER", "SPELL_POWER", "SPELL_HEALING_DONE", "STAMINA"
local DRIFT60 = {
    DRUID = {
        pve = { Leveling = { "CAT_RAID", AP }, Leveling_Dungeon = { "CAT_RAID", AP }, Leveling_Caster = { "BALANCE_RAID", SP },
                Leveling_CasterDungeon = { "BALANCE_RAID", SP }, Leveling_Healer = { "RESTO_RAID", HEAL },
                Leveling_HealerDungeon = { "RESTO_RAID", HEAL }, Leveling_Bear = { "BEAR_RAID", STA },
                Leveling_BearDungeon = { "BEAR_RAID", STA } },
        pvp = { Leveling_PvP = { "FERAL_PVP", AP }, Leveling_Healer_PvP = { "RESTO_PVP", HEAL }, Leveling_Caster_PvP = { "BALANCE_PVP", SP } },
    },
    HUNTER = {
        pve = { Leveling = { "BM_RAID", RAP }, Leveling_Dungeon = { "BM_RAID", RAP } },
        pvp = { Leveling_PvP = { "PVP_MM_UTIL", RAP } },
    },
    MAGE = {
        pve = { Leveling = { "FROST_RAID", SP }, Leveling_Dungeon = { "FROST_RAID", SP }, Leveling_Fire = { "FIRE_RAID", SP },
                Leveling_Arcane = { "ARCANE_RAID", SP } },
        pvp = { Leveling_PvP = { "FROST_PVP", SP } },
    },
    PALADIN = {
        pve = { Leveling = { "RET_STANDARD", AP }, Leveling_RetDungeon = { "RET_STANDARD", AP }, Leveling_Tank = { "PROT_DEEP", STA },
                Leveling_TankDungeon = { "PROT_DEEP", STA }, Leveling_Healer = { "HOLY_RAID", HEAL },
                Leveling_HealerDungeon = { "HOLY_RAID", HEAL } },
        pvp = { Leveling_PvP = { "RET_PVP", AP }, Leveling_Healer_PvP = { "SHOCKADIN", HEAL } },
    },
    PRIEST = {
        pve = { Leveling = { "SHADOW_RAID", SP }, Leveling_ShadowDungeon = { "SHADOW_RAID", SP }, Leveling_Healer = { "HOLY_RAID", HEAL },
                Leveling_HealerDungeon = { "HOLY_RAID", HEAL } },
        pvp = { Leveling_PvP = { "SHADOW_PVP", SP } },
    },
    ROGUE = {
        pve = { Leveling = { "COMBAT_RAID", AP }, Leveling_Dagger = { "ASSN_MUTILATE", AP }, Leveling_Hemo = { "COMBAT_DAGGERS", AP },
                Leveling_DaggerDungeon = { "COMBAT_DAGGERS", AP } },
        -- by talents, as Rogue picks its 60 PvP profile (Hemorrhage / Cold Blood signatures), else the Combat one
        pvp = { Leveling_PvP = { "PVP_MACE", AP, byTalent = { { "HEMORRHAGE", "PVP_HEMO" }, { "COLD_BLOOD", "PVP_CB_DAGGER" } } } },
    },
    SHAMAN = {
        pve = { Leveling = { "ENH_RAID", AP }, Leveling_Dungeon = { "ENH_RAID", AP }, Leveling_Caster = { "ELE_RAID", SP },
                Leveling_CasterDungeon = { "ELE_RAID", SP }, Leveling_Healer = { "RESTO_RAID", HEAL },
                Leveling_HealerDungeon = { "RESTO_RAID", HEAL } },
        pvp = { Leveling_Caster_PvP = { "ELE_PVP", SP } },
    },
    WARLOCK = {
        pve = { Leveling = { "AFF_RAID", SP }, Leveling_Dungeon = { "AFF_RAID", SP }, Leveling_Demo = { "DEMO_PACT_RAID", SP },
                Leveling_Fire = { "DESTRO_RAID", SP } },
        pvp = { Leveling_Demo_PvP = { "PVP_SOUL_LINK", SP }, Leveling_Fire_PvP = { "PVP_NF_CONFLAG", SP } },
    },
    WARRIOR = {
        pve = { Leveling = { "ARMS_RAID", AP }, Leveling_ArmsDungeon = { "ARMS_RAID", AP }, Leveling_DW = { "FURY_DW", AP },
                Leveling_Tank = { "PROT_RAID", STA }, Leveling_TankDungeon = { "PROT_RAID", STA } },
        pvp = { Leveling_PvP = { "ARMS_PVP", AP } },
    },
}
MSC.LevelingDrift60 = DRIFT60

for className, curves in pairs(MSC.ForeverLevelingCurves or {}) do
    local module = MSC.PendingModules and MSC.PendingModules[className]
    if module then
        module.LevelingDrift60 = DRIFT60[className]
        module.ForeverClassToken = className
        module.LevelingCurves = curves
        module.LevelingGear = MSC.ForeverLevelingGear and MSC.ForeverLevelingGear[className] -- quest-gear rows (MSC.LevelingGearBlend)
        module.LevelingWeights = module.LevelingWeights or {}
        module.PrettyNames = module.PrettyNames or {}
        for role, curve in pairs(curves) do
            -- <role>_PvP twins (2026-11-17 split: the PvP leveling builds' own copy of a solo row) get no band rows or
            -- picker names; MSC:GetLevelingRow reads them in place of <role> while PvP weights are on.
            local firstLevel = curve[1] and curve[1][1] or 1
            for _, b in ipairs(BANDS) do
                local lo, hi = b[1], b[2]
                if not role:find("_PvP$") and hi >= firstLevel and (role == "Leveling" or lo > 10) then
                    local keyRole = role
                    if className == "PALADIN" and role == "Leveling" and lo == 52 then keyRole = "Leveling_Ret" end
                    local key = keyRole .. "_" .. lo .. "_" .. hi
                    module.LevelingWeights[key] = MSC.EvaluateLevelingCurve(curve, lo)
                    if not module.PrettyNames[key] then
                        module.PrettyNames[key] = "Leveling: " .. (SPEC_LABEL[role] or "Default") .. " (" .. lo .. "-" .. hi .. ")"
                    end
                end
            end
        end
    end
end
