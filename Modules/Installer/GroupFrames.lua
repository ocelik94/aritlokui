local addonName, ns = ...

-------------------------------------------------------------------------------
--  Installer step: party / raid frames and nameplates, in the same look as
--  the unit frames: the flat bar texture, the blue-black bar background, a
--  1-pixel black border. Only the look; their size and position stay as they
--  are. Text follows EllesmereUI's global font in both modules, which the font
--  step already sets. Part of the "Unit frames" option.
--
--  The Dark theme carries over to the party and raid frames (their own dark
--  health color mode). Nameplates have no dark mode, so they keep their
--  reaction colors in both themes.
--
--  RETEST after an EllesmereUI update (read from 10.2.3): both modules keep
--  their settings flat in their own table under the profile's addons.
--    EllesmereUIRaidFrames (EllesmereUIRaidFrames.lua, defaults ~l.333-845):
--      healthBarTexture, healthBarOpacity, healthColorMode ("class" | "dark"
--      | ...), customBgColor, bgClassColored, bgDarkness (background alpha,
--      0-100), borderSize, borderColor, borderAlpha. Party frames read the
--      same keys while their health bar section is synced with raid (the
--      default).
--    EllesmereUINameplates (EllesmereUINameplates.lua, defaults ~l.178-620):
--      healthBarTexture, bgColor, bgAlpha (0-1), showBorder, borderSize,
--      borderColor, levelDifficultyColor(Friendly), textSlotLeft, threatPctEnabled,
--      threatPctMode, threatPctPosition, threatPctColorByThreat
--      (EUI_Nameplates_Overlays.lua), questTextSlot, classificationSlot
--      (default "topleft"), classificationHideQuest,
--      replaceQuestIconWithObjective (EUI_Nameplates_Layout.lua Legacy,
--      QuestTextSlot; NP_MaterializeQuestText on the module's namespace,
--      EllesmereUI._ModuleNS.EllesmereUINameplates), showClassPower, classPowerPos ("bottom" | "top"),
--      classPowerShape, classPowerClassColors, classPowerBorder(Size, Color)
--      (EUI_Nameplates_ClassPower.lua; Forever: rogue and druid only).
--  Textures are stored as "sm:<LibSharedMedia name>", which both resolve
--  through EllesmereUI.ResolveTexturePath.
-------------------------------------------------------------------------------

local I = ns.Installer

local function BarBackground() return { r = ns.PANEL.r, g = ns.PANEL.g, b = ns.PANEL.b } end

local function WriteRaidFrames(ctx)
    local rf = ctx.addons.EllesmereUIRaidFrames
    if type(rf) ~= "table" then return false end
    rf.healthBarTexture = ns.FLAT_KEY
    rf.healthBarOpacity = 100
    rf.healthColorMode = (ctx.theme == "dark") and "dark" or "class"
    rf.customBgColor = BarBackground()
    rf.bgClassColored = false
    rf.bgDarkness = 90
    rf.borderTexture = "solid" -- also after an EllesmereUI 10.0 theme
    rf.borderClassColored = false
    rf.borderSizePx = nil
    rf.borderSize = 1
    rf.borderColor = { r = 0, g = 0, b = 0 }
    rf.borderAlpha = 1
    return true
end

local function WriteNameplates(ctx)
    local np = ctx.addons.EllesmereUINameplates
    if type(np) ~= "table" then return false end
    np.healthBarTexture = ns.FLAT_KEY
    np.bgColor = BarBackground()
    np.bgAlpha = 0.9
    np.customBorderEnabled = false -- when on, it replaces the plain border below
    np.showBorder = true
    np.borderSize = 1
    np.borderColor = { r = 0, g = 0, b = 0 }
    -- The mob's level in its difficulty color. Forever's nameplates show the
    -- level in the left text slot, uncolored: levelDifficultyColor is off by
    -- default (EUI_Nameplates_Layout.lua NP_SlotColorMode). Friendly units keep
    -- the plain color (levelDifficultyColorFriendly). A left slot that was
    -- switched off gets the level back; one showing something else is kept.
    np.levelDifficultyColor = true
    np.levelDifficultyColorFriendly = false
    if np.textSlotLeft == nil or np.textSlotLeft == "none" then np.textSlotLeft = "level" end
    -- Threat: your share of the mob's threat as a percentage in the middle of
    -- the bar, colored by threat state (EllesmereUI's Forever-only Threat %,
    -- off by default; it reads Blizzard's threat API, not the combat log). The
    -- bar's own threat colors are EllesmereUI's default on Forever and stay.
    np.threatPctEnabled = true
    np.threatPctMode = "percent"
    np.threatPctPosition = "CENTER"
    np.threatPctColorByThreat = true
    -- Quest objective text (2/6, 40%): on Forever it takes the Rare/Quest
    -- slot on the bar's top-left corner, where it runs into the centered
    -- name, so it moves to the right of the bar. Unset questTextSlot is
    -- EllesmereUI's legacy reading (Replace Quest Icon on, Quest Indicator
    -- on in a slot); EllesmereUI's own NP_MaterializeQuestText writes it out,
    -- with the quest icon half switched off. The copy below is only for when
    -- that function cannot be reached. Text in another slot, or switched off,
    -- is kept.
    local npNS = ctx.eui._ModuleNS and ctx.eui._ModuleNS.EllesmereUINameplates
    if np.questTextSlot == nil and type(npNS) == "table" and type(npNS.NP_MaterializeQuestText) == "function" then
        pcall(npNS.NP_MaterializeQuestText, np)
    end
    local questSlot = np.questTextSlot
    if questSlot == nil then
        local legacy = np.replaceQuestIconWithObjective ~= false and np.classificationSlot ~= "none" and not np.classificationHideQuest
        if legacy then
            questSlot = np.classificationSlot or "topleft"
            np.classificationHideQuest = true
        else
            questSlot = "none"
        end
        np.questTextSlot = questSlot
    end
    if questSlot == "topleft" or questSlot == "topright" then np.questTextSlot = "right" end
    -- Combo points on the target's plate too, where a melee player looks; the
    -- player frame keeps its own. Below the bar, clear of the name, the quest
    -- text and Questie's icon; EllesmereUI moves the cast bar under them. On
    -- Forever only rogues and druids in cat form have them, so other classes
    -- see nothing.
    np.showClassPower = true
    np.classPowerPos = "bottom"
    np.classPowerShape = "rectangle"
    np.classPowerClassColors = true
    np.classPowerBorder = true
    np.classPowerBorderSize = 1
    np.classPowerBorderColor = { r = 0, g = 0, b = 0, a = 1 }
    return true
end

-- Right after the unit frames (100).
I.AddStep({
    order = 105,
    option = "unitFrames",
    run = function(ctx)
        if WriteRaidFrames(ctx) then
            ctx:Done("party and raid frames")
        else
            ctx:Skip("party and raid frames (EllesmereUI Raid Frames is not loaded)")
        end
        if WriteNameplates(ctx) then
            ctx:Done("nameplates")
        else
            ctx:Skip("nameplates (EllesmereUI Nameplates is not loaded)")
        end
    end,
})

-------------------------------------------------------------------------------
--  Party and raid frames at the bottom (install.groups = "bottom"): they move to the center
--  of the screen, in the band between the cooldown manager rows (which end 366
--  up) and the stance bar over the action bars, so the frames you heal sit
--  where you are already looking. They get smaller to fit: 88 x 36, party in
--  one row of five, raid in groups of five going down, groups side by side.
--  A 40-player raid grows to the right from there, still below the unit
--  frames.
--
--  The values it replaces are kept (AritlokUIDB.groupsBefore) and put back
--  when Left is chosen again and the installer runs.
--
--  RETEST after an EllesmereUI update (read from 10.2.3):
--    raid: unlockPos {point, relPoint, x, y} on UIParent, the TOP LEFT of the
--      20-player footprint (EUI_RaidFrames_Reload.lua _RFBaseTopLeft);
--      frameWidth, frameHeight, unitGrowth, groupGrowth.
--    party: partyUnlockPos (same shape, the party container's own point),
--      partyFrameWidth, partyFrameHeight, partyHorizontal.
--    EllesmereUIDB._capturedOnce_RF: until it is set, EllesmereUI replaces
--      unlockPos with its first-install default at login
--      (EUI_RaidFrames_Lifecycle.lua OnEnable).
--    An element anchor set in unlock mode (EllesmereUIDB.unlockAnchors)
--    takes priority over these positions.
-------------------------------------------------------------------------------
local KEPT = { "unlockPos", "partyUnlockPos", "frameWidth", "frameHeight", "unitGrowth", "groupGrowth" }
local KEPT_PARTY = { "partyFrameWidth", "partyFrameHeight", "partyHorizontal" }

local function Copy(v)
    if type(v) ~= "table" then return v end
    local out = {}
    for k, x in pairs(v) do
        out[k] = x
    end
    return out
end

local function Keep(db, rf)
    if db.groupsBefore then return end -- already kept by an earlier install
    local before = {}
    for _, list in ipairs({ KEPT, KEPT_PARTY }) do
        for i = 1, #list do
            before[list[i]] = Copy(rf[list[i]])
        end
    end
    db.groupsBefore = before
end

local function Restore(db, rf)
    local before = db.groupsBefore
    if type(before) ~= "table" then return false end
    for _, list in ipairs({ KEPT, KEPT_PARTY }) do
        for i = 1, #list do
            local key = list[i]
            rf[key] = Copy(before[key]) -- nil when it was unset before
        end
    end
    db.groupsBefore = nil
    return true
end

I.AddStep({
    order = 106,
    option = nil, -- runs either way: placing, or putting back
    run = function(ctx)
        local rf = ctx.addons.EllesmereUIRaidFrames
        if type(rf) ~= "table" then
            if ctx.want.groups == "bottom" then ctx:Skip("party and raid frames at the bottom (EllesmereUI Raid Frames is not loaded)") end
            return
        end
        if ctx.want.groups ~= "bottom" then
            if Restore(ctx.db, rf) then ctx:Done("party and raid frames back where they were") end
            return
        end
        local g = ctx:Geometry()
        if not g then
            ctx:Skip("party and raid frames at the bottom")
            return
        end

        Keep(ctx.db, rf)
        local S = g.S
        local w, h = S(88), S(36)
        local top = g.Y(366) - S(10) -- just under the cooldown manager rows

        rf.frameWidth, rf.frameHeight = w, h
        rf.unitGrowth, rf.groupGrowth = "DOWN", "RIGHT"
        -- The point is the top of the 20-player footprint (four groups side
        -- by side), so the usual raid size sits centered.
        rf.unlockPos = { point = "TOP", relPoint = "CENTER", x = 0, y = top }

        rf.partyFrameWidth, rf.partyFrameHeight = w, h
        rf.partyHorizontal = true
        rf.partyUnlockPos = { point = "TOP", relPoint = "CENTER", x = 0, y = top }

        -- Without this, EllesmereUI's first-install pass would move the raid
        -- frames back to its default spot at the next login.
        if type(_G.EllesmereUIDB) == "table" then _G.EllesmereUIDB._capturedOnce_RF = true end
        ctx:Done("party and raid frames at the bottom")
    end,
})
