local addonName, ns = ...

-------------------------------------------------------------------------------
--  Shorter names on the unit frames (player, target, focus, pet, target of
--  target, focus target, boss; not nameplates): a name longer than
--  MAX characters keeps its first word whole and cuts the rest, ending in a
--  dot ("Rattlecage Skeleton" -> "Rattlecage Skel."). However long the first
--  word, at least the first letter of the second stays ("Rattlecage S.").
--
--  EllesmereUI has no name format like this (its Abbreviated shortens the
--  first words, its Character Count cuts without a dot), and no way to add a
--  text tag. So this is the one place that reaches into frames EllesmereUI
--  built: a post-hook (hooksecurefunc) on the text
--  strings of those frames. After EllesmereUI has drawn a text, a name in it
--  is swapped for the short form. Only a text holding the unit's whole name
--  is touched; a secret name or text is left as it is. The frames are not
--  protected and nothing is hooked on EllesmereUI itself.
--
--  RETEST after an EllesmereUI update (read from 10.2.3): the frames are named
--  "EllesmereUIUnitFrames_<Unit>" (EUI_UnitFrames_Init.lua, SpawnUnitFrame:
--  Player, Target, Focus, Pet, TargetTarget, FocusTarget, Boss1-5), their text
--  strings are frame.LeftText / RightText / CenterText / ExtraText
--  (EUI_UnitFrames_Builders.lua), drawn with SetFormattedText
--  (EUI_UnitFrames_Text.lua PaintZone).
-------------------------------------------------------------------------------

local MAX = 16 -- characters

-- Every EllesmereUI unit frame (not nameplates, party or raid frames).
local FRAMES = {
    EllesmereUIUnitFrames_Player = "player",
    EllesmereUIUnitFrames_Target = "target",
    EllesmereUIUnitFrames_Focus = "focus",
    EllesmereUIUnitFrames_Pet = "pet",
    EllesmereUIUnitFrames_TargetTarget = "targettarget",
    EllesmereUIUnitFrames_FocusTarget = "focustarget",
}
for i = 1, 5 do
    FRAMES["EllesmereUIUnitFrames_Boss" .. i] = "boss" .. i
end
local TEXTS = { "LeftText", "RightText", "CenterText", "ExtraText" }

-- Characters in a UTF-8 string, and its first n characters.
local function Length(s)
    local _, count = string.gsub(s, "[^\128-\191]", "")
    return count
end

local function Prefix(s, n)
    local bytes, i, chars = #s, 1, 0
    while i <= bytes do
        if chars == n then return string.sub(s, 1, i - 1) end
        local b = string.byte(s, i)
        i = i + ((b < 128 and 1) or (b < 224 and 2) or (b < 240 and 3) or 4)
        chars = chars + 1
    end
    return s
end

local cache, cached = {}, 0
local function Short(name)
    local s = cache[name]
    if s then return s end
    if cached >= 256 then
        cache, cached = {}, 0
    end
    cached = cached + 1
    s = name
    if Length(name) > MAX then
        local first, rest = string.match(name, "^(%S+)%s+(.-)%s*$")
        if first and rest ~= "" then
            local room = math.max(1, MAX - Length(first) - 2) -- the space and the dot
            s = first .. " " .. string.gsub(Prefix(rest, room), "%s+$", "") .. "."
        end
    end
    cache[name] = s
    return s
end

local hooked = setmetatable({}, { __mode = "k" })

local function Hook(fs, unit)
    if hooked[fs] or type(fs) ~= "table" or not fs.SetFormattedText then return end
    hooked[fs] = true
    hooksecurefunc(fs, "SetFormattedText", function(self)
        local name = UnitName(unit)
        if type(name) ~= "string" or ns.IsSecret(name) then return end
        local short = Short(name)
        if short == name then return end
        local text = self:GetText()
        if type(text) ~= "string" or ns.IsSecret(text) then return end
        local at, stop = string.find(text, name, 1, true)
        if not at then return end
        self:SetText(string.sub(text, 1, at - 1) .. short .. string.sub(text, stop + 1))
    end)
end

local function Scan()
    for frameName, unit in pairs(FRAMES) do
        local frame = _G[frameName]
        if type(frame) == "table" then
            for i = 1, #TEXTS do
                Hook(frame[TEXTS[i]], unit)
            end
        end
    end
end

ns.On("PLAYER_LOGIN", function()
    Scan()
    -- EllesmereUI may build a frame later (focus on first use, a rebuild).
    if C_Timer and C_Timer.After then C_Timer.After(3, Scan) end
end)
ns.On("PLAYER_TARGET_CHANGED", Scan)
ns.On("PLAYER_FOCUS_CHANGED", Scan)
-- EllesmereUI builds the pet frame when it is switched on, without a reload.
ns.On("UNIT_PET", Scan)
