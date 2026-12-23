local addonName, ns = ...

-------------------------------------------------------------------------------
--  Installer step: the menu bar.
--  Built by EllesmereUI's DataBars module from its own "Bottom Info Bar"
--  template: icon micro menu, durability, clock, professions, gold, FPS,
--  latency and travel, plus two of its blocks the template leaves out:
--  Secondary Professions (Cooking, Fishing, First Aid) after the professions,
--  and Bags (free bag slots) after gold. It is only restyled here (no
--  background of its own, so the fade in InfoBar.lua shows through), and its
--  fixed-length XP block is swapped for the longer bar InfoBar.lua draws.
--
--  RETEST after an EllesmereUI update: the module publishes its functions
--  only through EllesmereUI._ModuleNS, an internal registry, so every step is
--  checked and a miss just leaves the menu bar out. Read from 10.2.3:
--  CreateBar, AddBlock(barId, type) (appends and returns the block),
--  GetProfile; block types "profession2" (Blocks/Profession.lua: left-click
--  opens one, right-click lights a Basic Campfire) and "bags", whose settings
--  are value ("free" | "used" | "freeTotal" | "usedTotal"), showIcon,
--  lowThreshold; the block look keys align, textXOff, useIconAccentColor,
--  iconColor and contentGapL / contentGapR (the "bottom" template).
-------------------------------------------------------------------------------

local I = ns.Installer
local DATABAR_NAME = "Aritlok Bar"

-- The bar's first block of a type, and its index.
local function Find(blocks, kind)
    for i = 1, #blocks do
        local block = blocks[i]
        if type(block) == "table" and block.type == kind then return block, i end
    end
    return nil
end

-- A block of `kind` right after the last block of `after`: the bar's own
-- when it has one, otherwise added through EllesmereUI (at the end, on a bar
-- without `after`; one already there then stays where it is). Returns the
-- block, or nil when it could not be added.
local function Place(mod, cfg, kind, after)
    local blocks = cfg.blocks
    local block, at = Find(blocks, kind)
    if not block and type(mod.AddBlock) == "function" and type(cfg.id) == "number" then
        local ok, added = pcall(mod.AddBlock, cfg.id, kind)
        if ok and type(added) == "table" and blocks[#blocks] == added then
            block, at = added, #blocks
        end
    end
    if not block then return nil end
    table.remove(blocks, at)
    local to
    for i = 1, #blocks do
        local b = blocks[i]
        if type(b) == "table" and b.type == after then to = i + 1 end
    end
    table.insert(blocks, to or at, block)
    return block
end

local function Write(ctx)
    local registry = ctx.eui._ModuleNS
    local mod = type(registry) == "table" and registry.EllesmereUIDataBars
    if type(mod) ~= "table" or type(mod.CreateBar) ~= "function" or type(mod.GetProfile) ~= "function" then return false end
    local profile = mod.GetProfile()
    if type(profile) ~= "table" or type(profile.bars) ~= "table" then return false end

    local cfg
    for i = 1, #profile.bars do
        local b = profile.bars[i]
        if type(b) == "table" and b.name == DATABAR_NAME then
            cfg = b
            break
        end
    end
    if not cfg then
        -- A failure inside EllesmereUI here is an ordinary Lua error, which
        -- pcall does contain.
        local ok, created = pcall(mod.CreateBar, "bottom")
        if not ok or type(created) ~= "table" then return false end
        cfg = created
        cfg.name = DATABAR_NAME
    end

    local bar = ctx.db.bar
    cfg.lengthMode = "full"
    cfg.thickness = ns.InfoBarHeight()
    cfg.snapEdge = (bar.position == "TOP") and "top" or "bottom"
    cfg.hideBorder = true
    if type(cfg.theme) ~= "table" then cfg.theme = {} end
    cfg.theme.style = "modern"
    cfg.theme.modernColor = { r = 0.035, g = 0.04, b = 0.05, a = 0 }

    if type(cfg.blocks) == "table" then
        for i = 1, #cfg.blocks do
            local block = cfg.blocks[i]
            if type(block) == "table" then
                local settings = type(block.settings) == "table" and block.settings
                if block.type == "clock" and settings then settings.twentyFour = bar.clock24 and true or false end
                -- Silver and copper as well as gold.
                if block.type == "gold" and settings then settings.showSmall = true end
                if block.type == "micromenu" then
                    -- The first menu icon was cut off by the screen edge.
                    block.xOff = 10
                    block.contentGapL = 16
                    -- Room after the icons for our own, longer XP bar.
                    if bar.showXP then
                        local length = type(bar.xpLength) == "number" and bar.xpLength or 320
                        block.contentGapR = 40 + length + 40
                    end
                end
            end
        end
        -- Cooking, Fishing and First Aid, right after the two primary
        -- professions and in their look: EllesmereUI's Secondary Professions
        -- block. A click opens one; right-click lights a Basic Campfire.
        local second = Place(mod, cfg, "profession2", "profession")
        if second then
            local primary = Find(cfg.blocks, "profession")
            second.contentGapL, second.contentGapR = 40, 40
            second.align, second.textXOff = "LEFT", 0
            second.useIconAccentColor = true
            if primary and type(primary.iconColor) == "table" then
                local c = primary.iconColor
                second.iconColor = { r = c.r, g = c.g, b = c.b }
            end
        end
        -- Free bag slots, right after gold: EllesmereUI's own Bags block
        -- (Blocks/Bags.lua), counting the bags that take ordinary loot. The
        -- number turns red below a few free slots; a click opens the bags.
        local bags = Place(mod, cfg, "bags", "gold")
        if bags then
            bags.contentGapL, bags.contentGapR = 40, 40
            if type(bags.settings) ~= "table" then bags.settings = {} end
            bags.settings.value = "free"
            bags.settings.showIcon = true
            bags.settings.lowThreshold = 5
        end
        -- EllesmereUI's XP block is only as long as its label plus 40 and has
        -- no length setting, so it is taken out in favor of the bar drawn in
        -- InfoBar.lua. (Walk backwards: entries are removed while iterating.)
        if bar.showXP then
            for i = #cfg.blocks, 1, -1 do
                local block = cfg.blocks[i]
                if type(block) == "table" and block.type == "xprep" then table.remove(cfg.blocks, i) end
            end
        end
    end
    return true
end

I.AddStep({
    order = 40,
    option = "dataBar",
    run = function(ctx)
        local bar = ctx.db.bar
        bar.xpLong = false
        if not bar.enabled then
            ctx:Skip("menu bar (switched off)")
            return
        end
        if Write(ctx) then
            ctx.menuBar = true
            bar.xpLong = bar.showXP and true or false
            ctx:Done("menu bar")
        else
            ctx:Skip("menu bar (EllesmereUI DataBars is not loaded)")
        end
    end,
})
