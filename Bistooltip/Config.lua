local L = BistooltipConstants and BistooltipConstants.L or function(key) return key end
-- ============================================================
-- Config.lua - Settings and configuration for BisTooltip
-- ============================================================

local AceConfigDialog = LibStub("AceConfigDialog-3.0")
local LDB = LibStub("LibDataBroker-1.1", true)
local LDBIcon = LDB and LibStub("LibDBIcon-1.0", true)

-- ============================================================
-- Local State
-- ============================================================

local icon_loaded = false
local icon_name = "BisTooltipIcon"
local WINDOW_SCALE_MIN = 0.70
local WINDOW_SCALE_MAX = 1.30
local WINDOW_SCALE_STEP = 0.05
local GENERAL_COLUMN_WIDTH = 1.65

-- ============================================================
-- Data Sources
-- ============================================================

local sources = {
    wowsims = "wowsims",
    wowtbc = "wowtbc",
}

Bistooltip_source_to_url = {
    ["wowsims"] = "WoWSimsBP (STANDARD)",
    ["wowtbc"] = "wowtbc.gg",
}

-- ============================================================
-- Database Defaults
-- ============================================================

local db_defaults = {
    -- Account-wide (W4 §12): database choice, personal BiS priorities, and
    -- window scale are shared across characters; other UI preferences stay per-char.
    global = {
        data_source = "wowsims",
        custom_priorities = {},
        window_scale = 1,
    },
    char = {
        -- Selection state
        class_index = 1,
        spec_index = 1,
        phase_index = 1,

        -- Filtering
        filter_specs = {},
        highlight_spec = {},
        filter_class_names = true,
        show_item_source = true,
        show_source_column = true,

        -- UI preferences
        minimap_icon = true,
        tooltip_with_ctrl = false,
        bis_checklist = false,
        gem_detailed = false,
        enchant_detailed = false,
        
        -- Version for migrations
        version = nil,
        
        -- Debug mode
        debug_mode = false,
    }
}

-- ============================================================
-- Configuration Table
-- ============================================================

local configTable = {
    type = "group",
    name = "Bis-Tooltip",
    args = {
        header_general = {
            name = "General Settings",
            order = 0,
            type = "header",
        },
        minimap_icon = {
            name = "Show minimap icon",
            order = 1,
            desc = "Shows/hides minimap icon",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.minimap_icon = val
                if val == true then
                    if icon_loaded == true then
                        LDBIcon:Show(icon_name)
                    else
                        BistooltipAddon:addMapIcon()
                    end
                else
                    if LDBIcon then
                        LDBIcon:Hide(icon_name)
                    end
                end
            end,
            get = function(info)
                return BistooltipAddon.db.char.minimap_icon
            end
        },
        filter_class_names = {
            name = "Hide class names in tooltips",
            order = 2,
            desc = "Removes class name separators from item tooltips",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.filter_class_names = val
            end,
            get = function(info)
                return BistooltipAddon.db.char.filter_class_names
            end
        },
        show_item_source = {
            name = "Show item source in tooltips",
            order = 3,
            desc = "Shows where items drop from (boss, zone, emblems, etc.)",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.show_item_source = val
            end,
            get = function(info)
                return BistooltipAddon.db.char.show_item_source
            end
        },
        show_source_column = {
            name = "Show SOURCE column in BIS window",
            order = 4,
            desc = "Show the dedicated source column in BIS mode, independently of tooltip sources",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.show_source_column = val
                if BistooltipAddon.RefreshUI then
                    BistooltipAddon:RefreshUI()
                end
            end,
            get = function(info)
                return BistooltipAddon.db.char.show_source_column
            end
        },
        tooltip_with_ctrl = {
            name = "Show BIS info only with Ctrl",
            order = 5,
            desc = "Show BIS information in item tooltips only when holding Ctrl key",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.tooltip_with_ctrl = val
            end,
            get = function(info)
                return BistooltipAddon.db.char.tooltip_with_ctrl
            end
        },
        gem_detailed = {
            name = "Show gem stats in BIS list",
            order = 6,
            desc = "Display shortened stat bonuses below gem icons (e.g., +20 STR, +16 Crit)",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.gem_detailed = val
                if BistooltipAddon.reloadData then
                    BistooltipAddon:reloadData()
                end
            end,
            get = function(info)
                return BistooltipAddon.db.char.gem_detailed
            end
        },
        enchant_detailed = {
            name = "Show enchant names in BIS list",
            order = 7,
            desc = "Display enchant name below item icon (e.g., Gloves: Crusher)",
            type = "toggle",
            width = GENERAL_COLUMN_WIDTH,
            set = function(info, val)
                BistooltipAddon.db.char.enchant_detailed = val
                if BistooltipAddon.reloadData then
                    BistooltipAddon:reloadData()
                end
            end,
            get = function(info)
                return BistooltipAddon.db.char.enchant_detailed
            end
        },
        window_scale = {
            name = "Window scale",
            order = 1.1,
            desc = "Scale the main BiSTooltip window without changing its layout",
            type = "range",
            width = GENERAL_COLUMN_WIDTH,
            min = WINDOW_SCALE_MIN,
            max = WINDOW_SCALE_MAX,
            step = WINDOW_SCALE_STEP,
            isPercent = true,
            set = function(info, val)
                BistooltipAddon:ApplyWindowScale(val)
            end,
            get = function(info)
                return BistooltipAddon:GetWindowScale()
            end,
        },
        reset_window_scale = {
            name = "Reset window scale",
            order = 2.1,
            desc = "Restore the main window to 100% scale",
            type = "execute",
            width = GENERAL_COLUMN_WIDTH,
            func = function()
                BistooltipAddon:ResetWindowScale()
            end,
        },
        general_spacer_source = {
            name = "",
            order = 3.1,
            type = "description",
            width = GENERAL_COLUMN_WIDTH,
        },
        general_spacer_column = {
            name = "",
            order = 4.1,
            type = "description",
            width = GENERAL_COLUMN_WIDTH,
        },
        general_spacer_ctrl = {
            name = "",
            order = 5.1,
            type = "description",
            width = GENERAL_COLUMN_WIDTH,
        },
        general_spacer_gem = {
            name = "",
            order = 6.1,
            type = "description",
            width = GENERAL_COLUMN_WIDTH,
        },
        general_spacer_enchant = {
            name = "",
            order = 7.1,
            type = "description",
            width = GENERAL_COLUMN_WIDTH,
        },
        header_filter = {
            name = "Spec Filtering",
            order = 20,
            type = "header",
        },
        filter_specs = {
            name = "Show specs in tooltips",
            order = 21,
            desc = "Select which specs to show in item tooltips (unchecked = hidden)",
            type = "group",
            inline = true,
            args = {},
        },
        header_highlight = {
            name = "Spec Highlighting",
            order = 30,
            type = "header",
        },
        highlight_spec = {
            name = "Highlight spec",
            order = 31,
            desc = "Highlights selected spec in item tooltips (select only one)",
            type = "group",
            inline = true,
            args = {},
        }
    }
}

function BistooltipAddon:NormalizeWindowScale(value)
    value = tonumber(value) or 1
    if value < WINDOW_SCALE_MIN then value = WINDOW_SCALE_MIN end
    if value > WINDOW_SCALE_MAX then value = WINDOW_SCALE_MAX end
    value = math.floor((value + WINDOW_SCALE_STEP / 2) / WINDOW_SCALE_STEP) * WINDOW_SCALE_STEP
    return math.floor(value * 100 + 0.5) / 100
end

function BistooltipAddon:GetWindowScale()
    local value = self.db and self.db.global and self.db.global.window_scale or 1
    return self:NormalizeWindowScale(value)
end

function BistooltipAddon:ApplyWindowScale(value)
    local normalized = self:NormalizeWindowScale(value == nil and self:GetWindowScale() or value)
    if self.db and self.db.global then
        self.db.global.window_scale = normalized
    end
    local frame = _G.BistooltipMainFrame
    if frame and frame.SetScale then
        frame:SetScale(normalized)
    end
    return normalized
end

function BistooltipAddon:ResetWindowScale()
    return self:ApplyWindowScale(1)
end

-- ============================================================
-- Build Filter/Highlight Options
-- ============================================================

-- A native AceConfig toggle binds its texture via CheckBox:SetImage on
-- first layout. A multiselect can only place inline texture tags in labels.
local function specToggle(group, className, spec, key, order, highlight)
    local icons = Bistooltip_spec_icons and Bistooltip_spec_icons[className]
    return {
        type = "toggle",
        order = order,
        name = L(className) .. " " .. L(spec),
        desc = group.desc,
        image = icons and icons[spec],
        get = function()
            local char = BistooltipAddon.db.char
            if highlight then
                local choice = char.highlight_spec
                return choice.class_name == className and choice.spec_name == spec
            end
            return char.filter_specs[className][spec]
        end,
        set = function(_, enabled)
            local char = BistooltipAddon.db.char
            if highlight then
                char.highlight_spec = enabled and {key=key, class_name=className, spec_name=spec} or {}
            else
                char.filter_specs[className][spec] = enabled
            end
        end,
    }
end

local function BuildFilterSpecOptions()
    local filter, highlight = configTable.args.filter_specs, configTable.args.highlight_spec
    filter.args, highlight.args = {}, {}
    local saved = BistooltipAddon.db.char.filter_specs
    local order = 0
    for ci, class in ipairs(Bistooltip_classes or {}) do
        local name = class.name
        saved[name] = saved[name] or {}
        for si, spec in ipairs(class.specs or {}) do
            local key = ci .. ":" .. si
            if saved[name][spec] == nil then saved[name][spec] = true end
            order = order + 1
            local id = "spec_" .. ci .. "_" .. si
            filter.args[id] = specToggle(filter, name, spec, key, order, false)
            highlight.args[id] = specToggle(highlight, name, spec, key, order, true)
        end
    end
end

-- ============================================================
-- Database Migration
-- ============================================================

local function MigrateAddonDB()
    local db = BistooltipAddon.db.char

    -- W4 (§12): account-wide migration — one-time copy of the old
    -- per-character values into db.global; char copies stay dormant.
    local gdb = BistooltipAddon.db.global
    -- Personal enchant assignments were retired in favor of plugin-owned
    -- recommendations. Remove legacy state so it cannot silently return.
    gdb.custom_enhancements = nil
    if not gdb.account_state_migrated then
        if db.data_source ~= nil and gdb.data_source == "wowsims"
            and db.data_source ~= "wowsims" then
            gdb.data_source = db.data_source
        end
        if type(db.custom_priorities) == "table" then
            gdb.custom_priorities = gdb.custom_priorities or {}
            for k, v in pairs(db.custom_priorities) do
                if gdb.custom_priorities[k] == nil then gdb.custom_priorities[k] = v end
            end
        end
        gdb.account_state_migrated = true
    end

    -- Unsupported or retired account sources bind STANDARD immediately.
    if not sources[gdb.data_source] then
        gdb.data_source = "wowsims"
    end

    -- Initial migration
    if not db.version then
        db.version = 6.1
        db.highlight_spec = {}
        db.filter_specs = {}
        db.class_index = 1
        db.spec_index = 1
        db.phase_index = 1
    end

    -- Set default data source if not set
    if db.data_source == nil then
        db.data_source = "wowsims"
    end

    -- Version 6.1 -> 6.2 migration
    if db.version == 6.1 then
        db.version = 6.2
        if db.filter_specs["Death knight"] and
           db.filter_specs["Death knight"]["Blood dps"] == nil then
            db.filter_specs["Death knight"]["Blood dps"] = true
        end
    end
    
    -- Version 6.2 -> 6.3 migration (new features)
    if db.version == 6.2 then
        db.version = 6.3
        if db.bis_checklist == nil then
            db.bis_checklist = false
        end
    end
end

-- ============================================================
-- Enable Data Source
-- ============================================================

-- Each bind starts from pristine database slots. Plugin replay and saved
-- personal priorities supply the two mutable layers on top of that baseline.
local function CopySlot(value)
    if type(value) ~= "table" then return value end
    local copy = {}
    for k, v in pairs(value) do copy[k] = CopySlot(v) end
    return copy
end

local function FreshBind(src)
    if type(src) ~= "table" then return src end
    local out = {}
    for className, specs in pairs(src) do
        out[className] = {}
        for specName, phases in pairs(specs) do
            out[className][specName] = {}
            for phaseName, list in pairs(phases) do
                local arr = {}
                for i, slot in ipairs(list) do arr[i] = CopySlot(slot) end
                -- Mutation trap (row-duplication hunt): after bind these
                -- arrays should only be index-READ; any NEW key written
                -- (e.g. an appended duplicate Weapon/Off hand) logs the
                -- exact source line that did it via debugstack.
                local label = className .. "/" .. specName .. "/" .. phaseName
                local seenSites = {}
                setmetatable(arr, {
                    __newindex = function(t, k, v)
                        local site = "?"
                        if type(debugstack) == "function" then
                            site = tostring(debugstack(2, 2, 1) or "?"):gsub("\n", " ")
                        end
                        if not seenSites[site] then
                            seenSites[site] = true
                            if DEFAULT_CHAT_FRAME then
                                DEFAULT_CHAT_FRAME:AddMessage("|cffff0000[Bis-MUTATE]|r " .. label
                                    .. " [" .. tostring(k) .. "] = " .. tostring(v and v.slot_name or type(v))
                                    .. " @ " .. site)
                            end
                        end
                        rawset(t, k, v)
                    end,
                })
                out[className][specName][phaseName] = arr
            end
        end
    end
    return out
end

local function EnableSpec(spec_name)
    -- W4 DB registry (spec §4): wowsims = assembled STANDARD (alliance base
    -- + horde slot overrides via reference swaps); wowtbc / wh = plain alias.
    -- Unknown keys fall back to the STANDARD.
    local key = sources[spec_name] and spec_name or "wowsims"
    if key == "wowsims" then
        Bistooltip_bislists = FreshBind(Bistooltip_wowsims_final)
        Bistooltip_classes = Bistooltip_wowsims_final_classes
        Bistooltip_phases = Bistooltip_wowsims_final_phases
        if type(Bistooltip_wowsims_horde_overrides) == "table"
            and type(UnitFactionGroup) == "function"
            and UnitFactionGroup("player") == "Horde" then
            for className, specs in pairs(Bistooltip_wowsims_horde_overrides) do
                local classData = Bistooltip_bislists[className]
                if type(classData) == "table" then
                    for specName, phases in pairs(specs) do
                        local specData = classData[specName]
                        if type(specData) == "table" then
                            for phaseName, idxMap in pairs(phases) do
                                local phaseList = specData[phaseName]
                                if type(phaseList) == "table" then
                                    for idx, slot in pairs(idxMap) do
                                        phaseList[idx] = CopySlot(slot)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    elseif key == "wh" then
        Bistooltip_bislists = FreshBind(Bistooltip_wh_bislists)
        Bistooltip_classes = Bistooltip_wh_classes
        Bistooltip_phases = Bistooltip_wh_phases
    else -- wowtbc
        Bistooltip_bislists = FreshBind(Bistooltip_wowtbc_bislists)
        Bistooltip_classes = Bistooltip_wowtbc_classes
        Bistooltip_phases = Bistooltip_wowtbc_phases
    end

    -- Check if Bistooltip_phases is nil or not a table
    if type(Bistooltip_phases) ~= "table" then
        DEFAULT_CHAT_FRAME:AddMessage("|cffff0000Bis-Tooltip:|r Phase data not loaded. Check addon files.")
        return
    end

    -- W4 overlay replay: server plugins describe the SERVER, not a ranking
    -- DB — their mutations follow the user across database switches
    -- (warn-once skips for slots missing in the new DB).
    if type(BisTooltip_ReplayOverlay) == "function" then
        BisTooltip_ReplayOverlay()
    end

    BuildFilterSpecOptions()
end

-- ============================================================
-- Config Dialog
-- ============================================================

function BistooltipAddon:openConfigDialog()
    -- Hide main addon frame while options are open
    local mainFrame = _G["BistooltipMainFrame"]
    local shadowFrame = _G["BistooltipMainShadow"]
    if mainFrame then mainFrame:Hide() end
    if shadowFrame then shadowFrame:Hide() end

    -- Always open to addon category (fixes race condition when window closed via ESC)
    InterfaceOptionsFrame_OpenToCategory(self.AceAddonName)
    -- Call twice to ensure proper category selection (WoW bug workaround)
    InterfaceOptionsFrame_OpenToCategory(self.AceAddonName)

    -- Hook to show main frame when options are closed
    if InterfaceOptionsFrame and not InterfaceOptionsFrame._bistooltipHooked then
        InterfaceOptionsFrame:HookScript("OnHide", function()
            local mf = _G["BistooltipMainFrame"]
            local sf = _G["BistooltipMainShadow"]
            if mf then mf:Show() end
            if sf then sf:Show() end
        end)
        InterfaceOptionsFrame._bistooltipHooked = true
    end
end

-- ============================================================
-- Minimap Icon
-- ============================================================

function BistooltipAddon:addMapIcon()
    if not self.db.char.minimap_icon then return end
    if icon_loaded then return end
    
    icon_loaded = true
    
    local LDB = LibStub("LibDataBroker-1.1", true)
    local LDBIcon = LDB and LibStub("LibDBIcon-1.0", true)
    
    if not LDB then return end
    
    local PC_MinimapBtn = LDB:NewDataObject(icon_name, {
        type = "launcher",
        text = icon_name,
        icon = "interface/icons/inv_weapon_glave_01.blp",
        OnClick = function(_, button)
            if button == "LeftButton" then
                BistooltipAddon:createMainFrame()
            elseif button == "RightButton" then
                BistooltipAddon:openConfigDialog()
            end
        end,
        OnTooltipShow = function(tt)
            tt:AddLine(BistooltipAddon.AddonNameAndVersion)
            tt:AddLine("|cffffff00Left click|r to open the BiS lists window")
            tt:AddLine("|cffffff00Right click|r to open addon configuration window")
        end
    })
    
    if LDBIcon then
        LDBIcon:Register(icon_name, PC_MinimapBtn, self.db.char)
    end
end

-- ============================================================
-- Change Data Source
-- ============================================================

function BistooltipAddon:changeSpec(spec_name)
    -- W4 (owner feedback 2026-09-10): keep the LAST VIEWED profile across a
    -- database switch, resolved BY NAME against the new database (indices
    -- are database-relative; specs/phases differ between bases).
    local D = _G.BistooltipData
    local className, specName, phaseName
    if D and D.GetClassList then
        local ci = D.GetClassList()[self.db.char.class_index]
        className = ci and ci.name or nil
        if className and D.GetSpecsForClass then
            local specs = D.GetSpecsForClass(className)
            specName = specs and specs[self.db.char.spec_index] or nil
        end
    end
    if type(_G.Bistooltip_phases) == "table" then
        phaseName = _G.Bistooltip_phases[self.db.char.phase_index] or nil
    end

    -- Personal-BiS order caches are keyed to the previously bound database
    -- (ID reconciliation re-applies the saved order on read)
    if BistooltipData and BistooltipData.ResetCustomPriorityCaches then
        BistooltipData.ResetCustomPriorityCaches()
    end

    -- Enable new data source (binds aliases + replays the plugin overlay)
    EnableSpec(spec_name)

    -- Re-resolve the remembered profile in the new database (fallback 1/1/1)
    self.db.char.class_index = 1
    self.db.char.spec_index = 1
    self.db.char.phase_index = 1
    if className and D and D.GetClassList then
        for i, cls in ipairs(D.GetClassList() or {}) do
            if cls.name == className then
                self.db.char.class_index = i
                if specName and D.GetSpecsForClass then
                    for j, sn in ipairs(D.GetSpecsForClass(cls.name) or {}) do
                        if sn == specName then self.db.char.spec_index = j break end
                    end
                end
                break
            end
        end
    end
    if phaseName and type(_G.Bistooltip_phases) == "table" then
        for k, pn in ipairs(_G.Bistooltip_phases) do
            if pn == phaseName then self.db.char.phase_index = k break end
        end
    end
    
    -- Clear caches
    if self.ClearSourceCache then
        self:ClearSourceCache()
    end
    if self.ClearTooltipCache then
        self:ClearTooltipCache()
    end

    -- Reinitialize
    if self.initBislists then
        self:initBislists()
    end
    if self.reloadData then
        self:reloadData()
    end
end

-- ============================================================
-- Initialize Configuration
-- ============================================================

-- Account-wide appearance. The wishlist itself stays on the character.
local function shoppingOptions()
    local function settings()
        local global=BistooltipAddon.db.global
        global.shoppingUI=global.shoppingUI or {}
        return global.shoppingUI
    end
    local function changed()
        local shop=BistooltipData and BistooltipData.Shopping
        if shop and shop.settingsChanged then shop.settingsChanged() end
    end
    local function off() return settings().enabled==false end
    local function noBadge() return off() or settings().marker=="off" end
    local function opt(key,kind,title,order,default,disabled)
        return {
            name=L(title), type=kind, order=order, disabled=disabled,
            get=function()
                local value=settings()[key]
                if value==nil then return default end
                return value
            end,
            set=function(_,value) settings()[key]=value; changed() end,
        }
    end
    local args={
        enabled=opt("enabled","toggle","Enable wishlist",1,true),
        compare=opt("compare","toggle","Show comparison",2,true,off),
        graph=opt("graph","toggle","Show value bar",3,true,off),
        metric=opt("metric","select","Comparison unit",3.1,"role",off),
        mainFont=opt("mainFont","range","Main font (px)",8,0),
        wishlistFont=opt("wishlistFont","range","Wishlist font (px)",9,0,off),
        marker=opt("marker","select","Item marker",4,"cart",off),
        size=opt("size","range","Marker size",5,16,noBadge),
        outline=opt("outline","select","Marker outline",6,3,noBadge),
        color={
            name=L("Marker color"),type="color",order=7,disabled=noBadge,
            get=function()
                local c=settings().color
                if c then return c[1],c[2],c[3] end
                return 1,.86,.37
            end,
            set=function(_,r,g,b) settings().color={r,g,b}; changed() end,
        },
    }
    args.metric.values={role=L("By role").." (DPS / HPS / EHP)",ep="EP"}
    for _,key in ipairs({"mainFont","wishlistFont"}) do
        args[key].min,args[key].max,args[key].step=0,5,1
    end
    args.marker.values={cart=L("Cart"),dot=L("Dot"),off=L("Hidden")}
    args.size.min,args.size.max,args.size.step=10,24,1
    args.outline.values={[0]=L("None"),[1]=L("Thin"),[2]=L("Medium"),[3]=L("Strong")}
    return {type="group",inline=true,order=15,name=L("Wishlist"),args=args}
end

function BistooltipAddon:initConfig()
    -- Initialize database
    self.db = LibStub("AceDB-3.0"):New("BisTooltipDB", db_defaults, "Default")

    local C = BistooltipConstants
    if C and C.SetLocale then
        C.SetLocale(self.db.global.language)
        configTable.args.language = {
            type = "select", order = 0.5, name = "Language (reload UI)",
            values = C.languages,
            get = function() return self.db.global.language or "auto" end,
            set = function(_, value)
                self.db.global.language = value
                ReloadUI()
            end,
        }
        for _, option in pairs(configTable.args) do
            if type(option.name) == "string" then option.name = L(option.name) end
            if type(option.desc) == "string" then option.desc = L(option.desc) end
        end
    end

    configTable.args.shopping=shoppingOptions()

    -- Run migrations
    MigrateAddonDB()

    -- Enable current data source
    EnableSpec(self.db.global.data_source)

    -- Register with Ace3 config
    LibStub("AceConfig-3.0"):RegisterOptionsTable(self.AceAddonName, configTable)
    AceConfigDialog:AddToBlizOptions(self.AceAddonName, self.AceAddonName)
end
