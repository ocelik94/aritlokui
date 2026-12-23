local addonName, ns = ...

-------------------------------------------------------------------------------
--  Release notes, shown on the Changelog page of the settings (Options.lua).
--  The client cannot read CHANGELOG.md, so the same notes are kept here:
--  newest first, one entry per release, and a new release adds to both files.
--  The text is English only, like CHANGELOG.md itself.
-------------------------------------------------------------------------------

ns.changelog = {
    {
        version = "1.1.2",
        items = {
            "Works with EllesmereUI 10.2.3, now the tested version.",
            "The installer and the first-run tour also wait for EllesmereUI's Simple Loot Council announcement (new in "
                .. "10.2) instead of opening underneath it.",
            "AritlokUI's own texts (menu bar, tooltips, installer) use EllesmereUI's font and drop shadow the way "
                .. "EllesmereUI draws them.",
            'Target frame: buffs and debuffs stay two stacks even when EllesmereUI\'s "Anchor Debuffs with Buffs" was ' .. "switched on.",
            "Nameplate quest text is moved with EllesmereUI's own setting logic.",
            "Short names also reach a pet frame switched on during play.",
            "Menu bar: Cooking, Fishing and First Aid get their own buttons next to the professions (EllesmereUI's "
                .. "Secondary Professions block; right-click lights a campfire). This replaces AritlokUI's right-click on the "
                .. "profession buttons and its setting.",
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "1.1.1",
        items = {
            "Works with EllesmereUI 10.0, now the tested version (no more red cross in the installer).",
            "Window color: set through EllesmereUI 10.0's new Background Style (Custom Color), so it reaches every skinned "
                .. "window again, the new ones included.",
            "The installer and the first-run tour wait until EllesmereUI's setup wizard and its 10.0 announcement are "
                .. "closed, instead of opening underneath them.",
            "Borders: action bars, unit frames, party and raid frames and nameplates get their plain 1-pixel black edge "
                .. "back even after one of EllesmereUI's new Appearance themes, and the cropped action buttons keep their "
                .. "height.",
            "Unit frames all follow the Dark theme switch again after EllesmereUI's dark mode was used.",
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "1.1.0",
        items = {
            'Edit Mode layout: a new "Blizzard Edit Mode" switch on the installer\'s other addons page adds an "AritlokUI" '
                .. "Edit Mode layout and makes it active. It places the Blizzard frames EllesmereUI leaves to Edit Mode, such "
                .. "as the micro menu, bags bar and buffs. Switched off, your earlier layout is active again.",
            "Questie: its quest icon on the target frame (the sword on a mob to kill) moves just outside the frame's right "
                .. "edge, level with the name, instead of on top of the name.",
            "Combo points on the target's nameplate as well, below its bar, in the class color with a thin black border "
                .. "(rogues and druids in cat form). The player frame keeps its own.",
            "Shorter names on the unit frames (player, target, focus, pet, target of target, focus target, boss; not "
                .. "nameplates): a name longer than 16 characters keeps its first word and "
                .. 'is cut after that, ending in a dot ("Rattlecage Skel."). At least the first letter of the second word always '
                .. "shows.",
            "Fixed: an offline or dead player filled the big health number with OFFLINE or DEAD, across the name, and the "
                .. "small health text said it again. The big number now shows only the percentage; the status shows once, in "
                .. "the small text.",
        },
        note = "Run /aui install again for the Edit Mode layout, the Questie icon, the nameplate combo points and the health number.",
    },
    {
        version = "1.0.5",
        items = {
            "Bag space on the menu bar: free bag slots, next to gold. The number turns red when fewer than five "
                .. "slots are left; click it to open your bags.",
            "Fixed: action bar 5 (the block right of the main bars) could not be seen until a spell was put on it; empty "
                .. "slots now show on every bar.",
            "Fixed: rogues had no combo points; they now show as pips along the top of the player frame, like the other "
                .. "classes' resources.",
            "The big health number on the player and target frames now sits above the bar, next to the name, instead of "
                .. "on its top edge, so the combo points no longer run through it. Target buffs and debuffs move up with it.",
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "1.0.4",
        items = {
            "Nameplates: a quest mob's objective text (2/6, 40%) now shows to the right of the bar instead of on its "
                .. "top-left corner, where it ran into the name.",
            "BugSack: a new entry on the installer's Addons page gives BugSack's error window the AritlokUI look (dark "
                .. "panel, accent line, the interface font for the error text) and mentions caught errors in chat.",
            "Fixed: with the Leaf shape the pet frame was rounded the mirrored way, like the frames on the target side.",
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "1.0.3",
        items = {
            "Loot feed: EllesmereUI's Loot Feed is switched on and placed left of the damage meters. Looted items, money, "
                .. "reputation and skill-ups (professions and weapon skills) show there as short rows that fade out after a few "
                .. 'seconds. New "Loot feed by the meters" switch on the installer\'s Layout page.',
            "Threat on nameplates: your share of a mob's threat shows as a percentage in the middle of its nameplate, "
                .. "colored by threat (EllesmereUI's Forever threat display).",
            "XP bar tooltip: how many kills and how many quests the level still takes, from the average experience of your "
                .. "last ten kills and last ten quests.",
        },
        note = "Run /aui install again to switch these on.",
    },
    {
        version = "1.0.2",
        items = {
            "Level colors: the level on the target and focus frames and on nameplates is now shown in its difficulty color "
                .. "(gray, green, yellow, orange, red) for mobs you can attack.",
        },
        note = "Run /aui install again to apply it.",
    },
    {
        version = "1.0.1",
        items = {
            "Fixed: choosing to keep the party and raid frames at the side still moved them to the center.",
            "The Role page is now called Groups and simply asks where the party and raid frames go: Left or Bottom. "
                .. "Your earlier choice carries over.",
        },
        note = "Run /aui install again with Left to put the frames back at the side.",
    },
    {
        version = "1.0.0",
        items = {
            "The healer layout is now a choice on its own Role page of the installer (Damage & Tank or Healer) instead of "
                .. "a switch on the Layout page. Your earlier choice carries over.",
            "Frame shape: a new Shape page in the installer rounds the unit frames, party and raid frames and nameplates. "
                .. "Choose Rectangle, Leaf (two opposite corners rounded and mirrored on the target side; the default) or Rounded. "
                .. "It uses EllesmereUI's "
                .. "own rounded corners.",
            "The accent color is now chosen on the installer's Theme page (class color, or one fixed color with a color "
                .. "picker) instead of being a switch on the Look page.",
            "The installer no longer spells out the EllesmereUI version; a small tick (or cross) next to AritlokUI's version "
                .. "in its corner shows whether EllesmereUI's major version matches.",
        },
        note = "Run /aui install again to pick your role, frame shape and accent color.",
    },
    {
        version = "0.8.0",
        items = {
            "Rested experience on the long XP bar: a lighter section shows how far your rested bonus reaches, and the label "
                .. "shows it in percent. Hover the bar for experience, rested amount and resting status.",
            "At max level the XP bar shows your watched faction's reputation instead, in the standing's color (with a "
                .. "tooltip). Both can be switched off under Menu Bar in the settings.",
            "First-run tour: after installing, a few short steps point out the menu bar, the mouse-over side bar, what hides "
                .. "out of combat, and where the settings are. /aui tour or the button on the Theme page shows it again.",
        },
    },
    {
        version = "0.7.0",
        items = {
            "AFK screen: while you are away the interface fades out, the camera turns slowly, and a panel shows your "
                .. "character, level, guild, time away and the clock. Ends when you come back, on a click, or when combat "
                .. "starts. Settings on the Theme page; /aui afk shows a preview.",
            "Healer layout: a new switch on the installer's Layout page puts the party and raid frames in the center, below "
                .. "the cooldown manager. Switching it off and installing again puts them back where they were.",
            "Party and raid frames get the same bar gradients as the unit frames.",
            "On a fresh EllesmereUI install, the AritlokUI installer now waits until EllesmereUI's own first-run windows "
                .. "(module picker, then style picker) are done and opens after them, instead of on top of them.",
            "Accent color: class color (as before) or one fixed color for every character, chosen on the Theme page. It "
                .. "applies right away on an AritlokUI profile, otherwise at the next install.",
        },
        note = "Run /aui install again for the healer layout and a fixed accent color.",
    },
    {
        version = "0.6.0",
        items = {
            "Party and raid frames and nameplates get the unit frame look: flat bar texture, the same dark bar background "
                .. 'and a thin black border (part of the "Unit frames" switch). Party and raid frames follow the Dark theme too.',
            "On narrow screens (4:3, 5:4) the chat is narrower, so it and the side bar next to it no longer overlap the " .. "action bars.",
            "The tooltip of the menu bar's profession buttons now says what right-click opens (First Aid or Cooking) "
                .. "instead of the profession book.",
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "0.5.0",
        items = {
            "One background color for every window: bags, the Blizzard windows EllesmereUI skins (switched to its flat "
                .. 'Modern style), tooltips and the RestedXP guide. New "One window color" switch on the Look page; the window '
                .. "and tooltip part applies to every EllesmereUI profile.",
        },
        note = "Run /aui install again to apply it.",
    },
    {
        version = "0.4.0",
        items = {
            "Cast bars no longer draw over windows such as the bags.",
            'Bags open as one bag by default (part of the "Compact bags" switch).',
            "Right-click the first profession on the menu bar to open First Aid, the second to open Cooking; left-click still "
                .. "opens the profession itself. Can be switched off under Menu Bar in the settings.",
        },
        note = "Run /aui install again to apply the cast bar and bag changes.",
    },
    {
        version = "0.3.0",
        items = {
            'RestedXP Guides: a new "AritlokUI" theme for its guide window, arrow, map pins and tooltips, in your accent color '
                .. "and interface font. The installer selects it when RestedXP is loaded; it can also be picked in RestedXP's own "
                .. "theme list.",
            "The installer's Addons page is a plain list with one switch per addon; Questie's two switches are now one.",
            'The name is written "AritlokUI" everywhere, including the addon list.',
            "The settings show AritlokUI's pages under General, next to this new Changelog page.",
        },
        note = "Run /aui install again to apply the RestedXP theme.",
    },
    {
        version = "0.2.0",
        items = {
            "The pet frame's health bar now uses your class color, a shade darker than the player frame, instead of green.",
            "EllesmereUI's minimap button is placed on the button row, outside the addon-button group.",
            'Bags open in EllesmereUI\'s compact view (new "Compact bags" switch on the Look page).',
        },
        note = "Run /aui install again to apply these.",
    },
    {
        version = "0.1.1",
        items = {
            "Smaller name text on the player and target frames, so a long name no longer runs into the health percentage.",
        },
        note = "Run /aui install again to apply it.",
    },
    {
        version = "0.1.0",
        items = {
            "First release.",
            "Installer (/aui install): a few short pages with a clickable step sidebar, theme previews and switches; themes a "
                .. "copy of your EllesmereUI profile and warns when your EllesmereUI version is not the tested one.",
            "Install into the shared AritlokUI profile or one with a name you choose.",
            "Questie: its quest tracker can take the place of EllesmereUI's, in the same font and spot.",
            "Choose what hides out of combat: action bars, pet bar, unit frames, meters.",
            "Gradient and Dark themes for EllesmereUI's unit frame bars.",
            "ToxiUI-style layout: unit frames either side of a free center, action bars at the bottom, cooldown manager rows "
                .. "under the power bar, cast bars under their frames.",
            "Menu bar built on EllesmereUI DataBars, with a fading backdrop and a longer experience bar.",
            "Chat in the bottom-left corner; minimap, quest tracker, tooltip and damage / healing meters on the right edge.",
            "Pixel-perfect UI scale.",
            "Monaspace Neon font (Argon bundled as an alternative).",
            "English, German and French localization.",
        },
    },
}
