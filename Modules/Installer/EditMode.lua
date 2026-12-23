local addonName, ns = ...

-------------------------------------------------------------------------------
--  Installer: Blizzard's Edit Mode layout, an entry on the "other addons"
--  page (install.addons.editmode; Addons.lua runs it). Places
--  the Blizzard frames EllesmereUI leaves to Edit Mode (micro menu, bags bar,
--  buffs, extra action button and the like); EllesmereUI's own frames keep
--  their places. The layout below is an Edit Mode export (Share > Copy to
--  Clipboard), saved as the account layout "AritlokUI" and made active.
--
--  EllesmereUI does the import (EllesmereUI.ApplyPresetEditMode): it brings
--  the string up to this client's Edit Mode, replaces an earlier "AritlokUI"
--  layout instead of adding a second, and needs a reload right after, which
--  the installer ends on. Out of combat only, like the whole install.
--  EllesmereUI writes its own Edit Mode bits (chat place, action bar icon
--  counts) into whichever layout is active, so they carry over.
--
--  The layout active before is remembered (AritlokUIDB.editModeBefore) and
--  made active again when the switch is turned off. The "AritlokUI" layout
--  itself stays in Edit Mode's list.
--
--  Positions are offsets from screen points, so on another resolution a frame
--  may sit a little differently.
--
--  RETEST after an EllesmereUI update (read from 10.2.3, EllesmereUI_Profiles.lua
--  ApplyPresetEditMode, EllesmereUI_Uninstall.lua EditModeLayoutsForSave):
--  ApplyPresetEditMode(layoutString, layoutName) returns true when applied;
--  EditModeLayoutsForSave() returns Edit Mode's layout info with the presets
--  first and the preset count. It needs EditModeManagerFrame.accountSettings,
--  set at login.
-------------------------------------------------------------------------------

local I = ns.Installer

local LAYOUT_NAME = "AritlokUI"

-- stylua: ignore
local LAYOUT = "5 0 59 0 0 1 8 6 MicroMenuContainer -4.5 -4.0 -1 ##$$%/&('%)#+#,$ 0 1 1 7 7 UIParent 0.0 0.0 -1 ##$$%/&('%(#,$ 0 2 1 7 7 UIParent 0.0 0.0 -1 ##$$%/&('%(#,$ 0 3 1 5 5 UIParent -5.0 -77.0 -1 #$$$%/&('%(#,$ 0 4 1 5 5 UIParent -5.0 -77.0 -1 #$$$%/&('%(#,$ 0 5 1 1 4 UIParent 0.0 0.0 -1 ##$$%/&('%(#,$ 0 6 1 1 4 UIParent 0.0 -50.0 -1 ##$$%/&('%(#,$ 0 7 1 1 4 UIParent 0.0 -100.0 -1 ##$$%/&('%(#,$ 0 10 1 7 7 UIParent 0.0 -4.0 -1 ##$$&('% 0 11 1 7 7 UIParent 0.0 -4.0 -1 ##$$&('%,# 0 12 1 7 7 UIParent 0.0 -4.0 -1 ##$$&('% 1 -1 1 4 4 UIParent 0.0 0.0 -1 ##$#%# 2 -1 1 2 2 UIParent 0.0 0.0 -1 ##$#%(&( 3 0 1 8 7 UIParent -300.0 250.0 -1 $#3# 3 1 1 6 7 UIParent 300.0 250.0 -1 %#3# 3 2 1 6 7 UIParent 520.0 265.0 -1 %#&#3# 3 3 1 0 2 CompactRaidFrameManager 0.0 -7.0 -1 '#(#)#-=.+/#1$3#5#6(7-7$8(9( 3 4 1 0 2 CompactRaidFrameManager 0.0 -5.0 -1 ,#-=.+/#0#1#2(3#5#6(7-7$8(9( 3 5 1 5 5 UIParent 0.0 0.0 -1 &#*$3# 3 6 1 5 5 UIParent 0.0 0.0 -1 -=.+/#4$5#6(7-7$8(9( 3 7 1 4 4 UIParent 0.0 0.0 -1 3# 4 -1 1 7 7 UIParent 0.0 -4.0 -1 # 5 -1 1 7 7 UIParent 0.0 -4.0 -1 # 6 0 0 1 1 UIParent -1078.0 -2.0 -1 ##$#%$&.(()( 6 1 0 2 0 MinimapCluster -4.0 0.0 -1 ##$#%#'+(()(-$ 6 2 1 1 1 UIParent 0.0 -25.0 -1 ##$#%$&.(()(+#,-,$ 7 -1 1 7 7 UIParent 0.0 -4.0 -1 # 8 -1 1 6 6 UIParent 35.0 145.0 -1 #'$A%$&i 9 -1 1 7 7 UIParent 0.0 -4.0 -1 # 10 -1 1 0 0 UIParent 16.0 -116.0 -1 # 11 -1 1 8 8 UIParent -9.0 85.0 -1 # 12 -1 1 2 2 UIParent -110.0 -275.0 -1 #K$#%# 13 -1 1 7 7 UIParent 116.5 6.0 -1 ##$#%) 14 -1 1 6 8 MicroMenuContainer 7.0 -4.0 -1 ##$#%( 15 0 1 7 7 UIParent 0.0 0.0 -1 &- 15 1 1 7 7 UIParent 0.0 17.0 -1 &- 16 -1 0 5 5 UIParent -2.0 423.5 -1 #( 17 -1 1 1 1 UIParent 0.0 -100.0 -1 ## 18 -1 1 5 5 UIParent 0.0 0.0 -1 #- 19 -1 1 7 7 UIParent 0.0 0.0 -1 ## 20 0 1 7 7 UIParent 0.0 310.0 -1 ##$/%$&('%(-($)#+$,$-$ 20 1 1 7 7 UIParent 0.0 240.0 -1 ##$*%$&('%(-($)#+$,$-$ 20 2 1 7 7 UIParent 0.0 370.0 -1 ##$$%$&('((-($)#+$,$-$ 20 3 1 7 7 UIParent 420.0 430.0 -1 #$$$%#&('((-($)#*#+$,$-$.-.$ 21 -1 1 7 7 UIParent -410.0 380.0 -1 ##%#&#'((()#*-*$+#,&-#.#/(0#1# 22 0 1 8 7 UIParent -457.0 336.0 -1 #$$$%#&('((#)U*$+%,$-#.#/U0% 22 1 1 1 1 UIParent 0.0 -40.0 -1 &('()U*#+% 22 2 1 1 1 UIParent 0.0 -90.0 -1 &('()U*#+% 22 3 1 1 1 UIParent 0.0 -130.0 -1 &('()U*#+% 23 -1 1 0 0 UIParent 0.0 0.0 -1 ##$#%$&7&%'7(%)U+$,$-$.(/U 24 -1 1 1 1 UIParent 0.0 -182.0 -1 # 25 -1 1 5 7 UIParent -28.0 128.0 -1 # 26 0 1 5 3 MainActionBar 30.0 5.0 -1 ## 26 1 1 3 5 BagsBar -30.0 5.0 -1 ## 27 -1 0 2 2 UIParent -174.5 -227.0 -1 #- 28 -1 1 4 4 UIParent 0.0 0.0 -1 #( 29 0 1 7 7 UIParent 0.0 450.0 -1 #($U%#&D&%'2($)$ 29 1 1 7 7 UIParent 0.0 425.0 -1 #($U%#&D&%'2($)$ 29 2 1 7 7 UIParent 0.0 400.0 -1 #($U%#&D&%'2($)$"

-- Edit Mode's layouts (presets first), the active one's index, and the preset
-- count; nil when EllesmereUI or Edit Mode cannot give them.
local function Layouts(eui)
    if type(eui.EditModeLayoutsForSave) ~= "function" then return nil end
    local ok, info, presets = pcall(eui.EditModeLayoutsForSave)
    if not ok or type(info) ~= "table" or type(info.layouts) ~= "table" then return nil end
    return info, presets
end

local function ActiveName(eui)
    local info = Layouts(eui)
    local layout = info and info.layouts[info.activeLayout]
    return type(layout) == "table" and layout.layoutName or nil
end

-- Makes the layout with this name active again; false when it is gone.
local function Activate(eui, name)
    local info = Layouts(eui)
    if not info or not (C_EditMode and C_EditMode.SetActiveLayout) then return false end
    for i = 1, #info.layouts do
        if info.layouts[i].layoutName == name then
            C_EditMode.SetActiveLayout(i)
            return true
        end
    end
    return false
end

-- An entry on the installer's "other addons" page (Addons.lua runs it), only
-- offered when the client has Edit Mode.
I.addons[#I.addons + 1] = {
    key = "editmode",
    title = "Blizzard Edit Mode",
    desc = "Places the Blizzard frames EllesmereUI leaves.",
    detect = function() return _G.EditModeManagerFrame ~= nil and C_EditMode ~= nil and C_EditMode.SetActiveLayout ~= nil end,
    apply = function(ctx)
        local eui, db = ctx.eui, ctx.db
        if type(eui.ApplyPresetEditMode) ~= "function" then
            ctx:Skip("Edit Mode layout (this EllesmereUI version cannot import one)")
            return
        end
        if not _G.EditModeManagerFrame.accountSettings then
            ctx:Skip("Edit Mode layout (Edit Mode is not ready yet, try again after a reload)")
            return
        end
        local current = ActiveName(eui)
        local ok, applied = pcall(eui.ApplyPresetEditMode, LAYOUT, LAYOUT_NAME)
        if not (ok and applied) then
            ctx:Skip("Edit Mode layout (it could not be imported)")
            return
        end
        if current and current ~= LAYOUT_NAME then db.editModeBefore = current end
        ctx:Done("Edit Mode layout")
    end,
    revert = function(ctx)
        local before = ctx.db.editModeBefore
        if type(before) ~= "string" then return end
        if ActiveName(ctx.eui) == LAYOUT_NAME and Activate(ctx.eui, before) then ctx:Done("Edit Mode layout back to %s", before) end
        ctx.db.editModeBefore = nil
    end,
}
