-- Run from the core worktree with Lua 5.1. WoW/Ace UI calls are stubbed;
-- database binding, migration, plugin replay and personal order use real code.
local failures = 0
local function test(name, fn)
    local ok, err = pcall(fn)
    if ok then print("PASS " .. name) else
        failures = failures + 1
        print("FAIL " .. name .. ": " .. tostring(err))
    end
end

local saved, options, defaults
local playerClass, professionSet
local noop = function() end
LibStub = function(name)
    if name == "AceDB-3.0" then return { New = function(_, _, values) defaults = values; return saved end } end
    if name == "AceConfig-3.0" then return { RegisterOptionsTable = function(_, _, opts) options = opts end } end
    if name == "AceConfigDialog-3.0" then return { AddToBlizOptions = noop } end
    return {}
end
UnitFactionGroup = function() return "Alliance" end
GetItemInfo = function() return nil end
GetTime = function() return 0 end
DEFAULT_CHAT_FRAME = { AddMessage = noop }
BistooltipUtils = { NormalizeItemID = function(id) return id end }
BistooltipConstants = {}
dofile("Bistooltip/Locale.lua")

local function database(a, b)
    return {
        Warrior = {
            Fury = {
                T7 = {
                    {slot_name = "Head", enhs = {}, a, b},
                    {slot_name = "Finger", enhs = {}, 10, 20, 30},
                },
                T8 = {{slot_name = "Head", enhs = {{type="item",id=80}}, a, b}},
            },
            Protection = { T7 = {
                {slot_name = "Head", enhs = {{type="item",id=70}}, a, b},
            } },
        },
        Druid = { Balance = { T7 = {
            {slot_name = "Head", enhs = {{type="item",id=700}}, a, b},
        } } },
    }
end
local function setup(state, legacyEnhancements)
    state = state or {}
    BistooltipAddon = { AceAddonName = "Bis-Tooltip" }
    Bistooltip_wowsims_final = database(1, 2)
    Bistooltip_wowtbc_bislists = database(3, 4)
    Bistooltip_wh_bislists = database(5, 6)
    Bistooltip_wowsims_horde_overrides = nil
    local classes = state.classes or {{name = "Warrior", specs = {"Fury"}}}
    Bistooltip_wowsims_final_classes, Bistooltip_wowtbc_classes, Bistooltip_wh_classes = classes, classes, classes
    Bistooltip_wowsims_final_phases, Bistooltip_wowtbc_phases, Bistooltip_wh_phases = {"T7"}, {"T7"}, {"T7"}
    saved = { global = {
        language = state.language,
        data_source = state.globalSource or "wowsims",
        account_state_migrated = state.accountMigrated,
        custom_priorities = {},
        custom_enhancements = legacyEnhancements,
    }, char = {
        version = 6.3, class_index = 1, spec_index = 1, phase_index = 1,
        data_source = state.legacyCharSource, filter_specs = {}, highlight_spec = {},
    } }
    BisTooltip, BisTooltip_SourceRegistry, BisTooltip_ItemAcquisition = {}, {}, {}
    playerClass, professionSet = "Warrior", {}
    BistooltipPlayerContext = {
        GetPlayerClassKey = function() return playerClass end,
        GetProfessionSkillLines = function()
            local copy = {}
            for id, owned in pairs(professionSet) do copy[id] = owned end
            return copy
        end,
    }
    Bistooltip_char_equipment = {}
    dofile("Bistooltip/PluginAPI.lua")
    dofile("Bistooltip/SourceFormatter.lua")
    dofile("Bistooltip/DataProvider.lua")
    dofile("Bistooltip/Config.lua")
    BistooltipAddon:initConfig()
end
local function slots() return BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T7") end
local function personalize(slot, first, second)
    BistooltipData.LoadCustomPriority(slot, "Warrior", "Fury", "T7")
    slot[1], slot[2] = first, second
    BistooltipData.SaveCustomPriority(slot, "Warrior", "Fury", "T7")
end

test("both specialization groups have native images before the first click", function()
    local data = {}
    for _,file in ipairs({"Bistooltip_classes","Bistooltip_wowtbc_bislists","Bistooltip_WoWSimsBP_final"}) do
        setfenv(assert(loadfile("Bistooltip/"..file..".lua")),data)()
    end
    local previous = Bistooltip_spec_icons
    rawset(_G, "Bistooltip_spec_icons", data.Bistooltip_spec_icons)
    for _,classes in ipairs({data.Bistooltip_wowsims_final_classes,data.Bistooltip_wowtbc_classes}) do
        setup({classes=classes})
        assert(#classes==10)
        local filter,highlight = options.args.filter_specs,options.args.highlight_spec
        for ci,class in ipairs(classes) do
            for si,spec in ipairs(class.specs) do
                local key = "spec_"..ci.."_"..si
                for _,group in ipairs({filter,highlight}) do
                    local opt=assert(group.args[key])
                    assert(opt.type=="toggle" and opt.image and opt.image==data.Bistooltip_spec_icons[class.name][spec])
                    assert(not opt.name:find("|T",1,true))
                end
            end
        end
        filter.args.spec_1_1.set(nil,false)
        assert(not filter.args.spec_1_1.get() and filter.args.spec_1_2.get())
        highlight.args.spec_1_1.set(nil,true)
        highlight.args.spec_2_1.set(nil,true)
        assert(highlight.args.spec_2_1.get() and not highlight.args.spec_1_1.get())
        assert(saved.char.highlight_spec.key=="2:1")
        highlight.args.spec_2_1.set(nil,false)
        assert(not highlight.args.spec_2_1.get())
    end
    rawset(_G, "Bistooltip_spec_icons", previous)
end)

test("shopping preferences persist and have safe defaults", function()
    setup()
    local args=options.args.shopping.args
    assert(args.enabled.get() and args.compare.get() and args.graph.get())
    assert(args.size.get()==16 and args.outline.get()==3)
    for _,key in ipairs({"mainFont","wishlistFont"}) do
        assert(args[key].min==0 and args[key].max==5 and args[key].step==1)
        args[key].set(nil,5)
        assert(args[key].get()==5)
    end
    args.marker.set(nil,"dot")
    args.color.set(nil,.4,.7,1)
    args.outline.set(nil,0)
    args.compare.set(nil,false)
    assert(saved.global.shoppingUI.marker=="dot" and args.color.get()==.4)
    assert(args.outline.get()==0 and not args.compare.get())
    args.enabled.set(nil,false)
    assert(args.marker.disabled() and args.compare.disabled())
end)

test("locale changes labels without changing filter keys or rankings", function()
    for _, code in ipairs({"zhCN","zhTW","plPL","deDE","frFR","esES","esMX","ruRU"}) do
        setup({language=code})
        assert(options.args.language.get() == code)
        assert(BistooltipConstants.L("Gems") ~= "Gems")
        assert(options.args.filter_specs.args.spec_1_1.name:find(BistooltipConstants.L("Fury"),1,true))
        options.args.filter_specs.args.spec_1_1.set(nil,true)
        assert(saved.char.filter_specs.Warrior.Fury and slots()[1][1] == 1)
    end
    setup({language="unsupported"})
    assert(BistooltipConstants.L("Gems") == "Gems")
end)

test("source column starts on, redraws, and stays independent of tooltip sources", function()
    setup()
    assert(defaults.char.show_item_source == true and defaults.char.show_source_column == true,
        "fresh characters should see both source displays")
    local refreshes = 0
    BistooltipAddon.RefreshUI = function() refreshes = refreshes + 1 end
    options.args.show_item_source.set(nil, false)
    assert(options.args.show_item_source.get() == false, "source toggle did not persist")
    options.args.show_source_column.set(nil, false)
    assert(options.args.show_source_column.get() == false and options.args.show_item_source.get() == false,
        "column toggle changed tooltip preference")
    options.args.show_source_column.set(nil, true)
    assert(options.args.show_source_column.get() == true and refreshes == 2,
        "source column toggle did not refresh UI")
end)

test("root options stay flat so Blizzard settings can scroll", function()
    setup()
    assert(options.args.enchant_editor == nil, "retired enchant editor returned to the settings page")
    assert(BistooltipData.GetCustomEnhancement == nil
            and BistooltipData.SaveCustomEnhancement == nil
            and BistooltipData.ResetCustomEnhancement == nil,
        "retired personal enchant API is still exposed")
    for key, option in pairs(options.args) do
        assert(option.type ~= "group" or option.inline == true,
            key .. " is a navigation group that disables the root AceConfig scroll")
    end
end)

test("general settings use two bounded columns without child groups", function()
    setup()
    local rows = {
        {"minimap_icon", "window_scale"},
        {"filter_class_names", "reset_window_scale"},
        {"show_item_source", "general_spacer_source"},
        {"show_source_column", "general_spacer_column"},
        {"tooltip_with_ctrl", "general_spacer_ctrl"},
        {"gem_detailed", "general_spacer_gem"},
        {"enchant_detailed", "general_spacer_enchant"},
    }
    local previousOrder = 0
    for index, keys in ipairs(rows) do
        local left, right = options.args[keys[1]], options.args[keys[2]]
        assert(left and right, "general settings row " .. index .. " is incomplete")
        assert(type(left.width) == "number" and left.width > 1.5 and left.width < 1.8,
            keys[1] .. " does not stay inside the left column")
        assert(type(right.width) == "number" and right.width > 1.5 and right.width < 1.8,
            keys[2] .. " does not stay inside the right column")
        assert(left.order > previousOrder and right.order > left.order
                and right.order - left.order < 1,
            "general settings row " .. index .. " does not flow left-to-right")
        if index > 2 then
            assert(right.type == "description", keys[2] .. " is not an invisible column spacer")
        end
        previousOrder = right.order
    end
    assert(options.args.header_filter.order > previousOrder,
        "specialization settings entered the two-column general grid")
end)

test("window scale is account-wide, snapped, clamped, applied, and resettable", function()
    setup()
    local applied
    _G.BistooltipMainFrame = {SetScale = function(_, value) applied = value end}
    local scale = options.args.window_scale
    local reset = options.args.reset_window_scale
    assert(defaults.global.window_scale == 1 and defaults.char.window_scale == nil,
        "window scale default is not account-wide")
    assert(scale.type == "range" and scale.min == 0.70 and scale.max == 1.30
            and scale.step == 0.05 and scale.isPercent == true,
        "window scale control has the wrong range or step")

    scale.set(nil, 1.27)
    assert(saved.global.window_scale == 1.25 and applied == 1.25,
        "scale did not snap and apply account-wide")
    scale.set(nil, 2)
    assert(saved.global.window_scale == 1.30 and applied == 1.30,
        "scale did not clamp to 130 percent")
    reset.func()
    assert(saved.global.window_scale == 1 and applied == 1 and scale.get() == 1,
        "scale reset did not restore 100 percent")
    _G.BistooltipMainFrame = nil
end)

test("retired Wowhead selection migrates to STANDARD", function()
    setup({globalSource="wh", accountMigrated=true})
    assert(saved.global.data_source == "wowsims", "retired account source was not normalized")
    assert(Bistooltip_bislists.Warrior.Fury.T7[1][1] == 1,
        "initial bind did not use the STANDARD database")
end)

test("database selection is absent from Interface Options", function()
    setup()
    assert(options.args.data_source == nil, "database selector remains in Interface Options")
    assert(options.args.header_data == nil, "data source header remains in Interface Options")
end)

test("retired personal enchants are cleared and cannot mask plugin rules", function()
    setup(nil, {
        wowsims = { Warrior = { Fury = { T7 = {
            Head = {type="item", id=999001},
        } } } },
    })
    professionSet[773] = true
    local base = Bistooltip_bislists.Warrior.Fury.T7[1]
    base.enhs = {{type="spell",id=111}, {type="item",id=40119}}
    BisTooltip:DefineEnhancementOverride({
        profession = 773, class = "Warrior", spec = "Fury", slot = "Head",
        enhancement = {type="item",id=773001},
    }, "inscription")

    assert(saved.global.custom_enhancements == nil,
        "retired personal enchant state survived migration")
    local shown = slots()[1]
    assert(shown.enhs[1].id == 773001 and shown.enhs[2].id == 40119,
        "legacy personal state masked the plugin rule or lost the base gem")
end)

test("RESET removes the saved account order", function()
    setup()
    personalize(slots()[1], 2, 1)
    BistooltipData.ResetCustomPriorities("Warrior", "Fury", "T7")
    local slot = slots()[1]
    BistooltipData.LoadCustomPriority(slot, "Warrior", "Fury", "T7")
    assert(slot[1] == 1, "personal order returned after RESET")
    assert(next(saved.global.custom_priorities) == nil, "account order remains persisted")
end)

test("database round trip preserves default order for RESET", function()
    setup()
    personalize(slots()[1], 2, 1)
    BistooltipAddon:changeSpec("wowtbc")
    slots()
    BistooltipAddon:changeSpec("wowsims")
    local slot = slots()[1]
    BistooltipData.LoadCustomPriority(slot, "Warrior", "Fury", "T7")
    BistooltipData.RestoreOriginalOrder(slot, "Warrior", "Fury", "T7")
    assert(slot[1] == 1, "rebound database captured personalized order as default")
end)

test("database switch preserves class spec and phase by name", function()
    setup()
    Bistooltip_wowsims_final_classes = {
        {name="Warrior", specs={"Fury", "Protection"}},
        {name="Druid", specs={"Balance"}},
    }
    Bistooltip_wowtbc_classes = {
        {name="Druid", specs={"Balance"}},
        {name="Warrior", specs={"Protection", "Fury"}},
    }
    Bistooltip_wowsims_final_phases = {"T7", "T8"}
    Bistooltip_wowtbc_phases = {"T7", "T8"}
    BistooltipAddon:changeSpec("wowsims")
    saved.char.class_index, saved.char.spec_index, saved.char.phase_index = 1, 1, 2

    BistooltipAddon:changeSpec("wowtbc")

    assert(saved.char.class_index == 2, "remembered class name was not preserved")
    assert(saved.char.spec_index == 2, "remembered spec name was not preserved")
    assert(saved.char.phase_index == 2, "remembered phase name was not preserved")
end)

test("database switch falls back when the remembered profile is unavailable", function()
    setup()
    Bistooltip_wowsims_final_classes = {
        {name="Warrior", specs={"Fury"}},
        {name="Druid", specs={"Balance"}},
    }
    Bistooltip_wowtbc_classes = {{name="Warrior", specs={"Fury"}}}
    Bistooltip_wowsims_final_phases = {"T7", "T8"}
    Bistooltip_wowtbc_phases = {"T7"}
    BistooltipAddon:changeSpec("wowsims")
    saved.char.class_index, saved.char.spec_index, saved.char.phase_index = 2, 1, 2

    BistooltipAddon:changeSpec("wowtbc")

    assert(saved.char.class_index == 1, "missing class did not use the safe fallback")
    assert(saved.char.spec_index == 1, "missing spec did not use the safe fallback")
    assert(saved.char.phase_index == 1, "missing phase did not use the safe fallback")
end)

test("migration never overrides a later account source choice", function()
    setup({globalSource="wowtbc", accountMigrated=true, legacyCharSource="wh"})
    assert(saved.global.data_source == "wowtbc", "dormant char source overrode account selection")
    assert(Bistooltip_bislists.Warrior.Fury.T7[1][1] == 3,
        "valid migrated account choice did not bind wowtbc")
    saved.char = { version = 6.3, data_source = "wowsims", filter_specs = {}, highlight_spec = {} }
    BistooltipAddon:initConfig()
    assert(saved.global.data_source == "wowtbc", "another character overrode account selection")
end)

test("migration never resurrects deleted legacy priorities", function()
    setup()
    -- A different character logs in after account migration completed.
    saved.char.custom_priorities = { Warrior_Fury_T7_Head = {2, 1} }
    BistooltipAddon:initConfig()
    assert(next(saved.global.custom_priorities) == nil, "legacy priorities migrated again")
end)

test("personal order is applied before BIS virtual slots and progress", function()
    setup()
    saved.global.custom_priorities.Warrior_Fury_T7_Finger = {30, 10, 20}
    Bistooltip_char_equipment[30] = {equipped = 1}
    local filtered, progress = BistooltipData.FilterSlots(slots(), "", false, false, false, true)
    assert(progress[2][1] == 30, "progress counted database rank instead of saved rank")
    assert(#filtered == 2, "owned personalized Ring 1 was not filtered out")
end)

test("plugin rank survives reset and database round trip", function()
    setup()
    BisTooltip:SetBiSSlotRank("Warrior", "Fury", "T7", "Head", 1, 99, "test")
    personalize(slots()[1], 2, 99)
    BistooltipAddon:changeSpec("wowtbc")
    BistooltipAddon:changeSpec("wowsims")
    slots()
    BistooltipData.ResetCustomPriorities("Warrior", "Fury", "T7")
    assert(slots()[1][1] == 99, "RESET lost server plugin rank")
    assert(slots()[1][2] == 2, "replay corrupted remaining ranks")
end)

test("Horde overrides remain pristine across a database round trip", function()
    setup()
    Bistooltip_wowsims_horde_overrides = { Warrior = { Fury = { T7 = {
        [1] = {slot_name = "Head", enhs = {}, 7, 8},
    } } } }
    UnitFactionGroup = function() return "Horde" end
    BistooltipAddon:changeSpec("wowsims")
    personalize(slots()[1], 8, 7)
    BistooltipAddon:changeSpec("wowtbc")
    BistooltipAddon:changeSpec("wowsims")
    slots()
    BistooltipData.ResetCustomPriorities("Warrior", "Fury", "T7")
    assert(slots()[1][1] == 7 and slots()[1][2] == 8, "Horde source slot was mutated")
    UnitFactionGroup = function() return "Alliance" end
end)

test("profession rules apply to same-class offspec while other classes use global rules", function()
    setup()
    professionSet[333] = true
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Warrior", spec = "Protection", slot = "Head",
        enhancement = {type="item",id=333001},
    }, "test")
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Druid", spec = "Balance", slot = "Head",
        enhancement = {type="item",id=333002},
    }, "test")
    BisTooltip:DefineEnhancementOverride({
        class = "Druid", spec = "Balance", slot = "Head",
        enhancement = {type="item",id=700001},
    }, "test")
    local offspec = BistooltipData.GetSlotsForSpec("Warrior", "Protection", "T7")[1]
    local otherClass = BistooltipData.GetSlotsForSpec("Druid", "Balance", "T7")[1]
    assert(offspec.enhs[1].id == 333001,
        "same-class offspec did not receive its profession override")
    assert(otherClass.enhs[1].id == 700001,
        "profession rule leaked to another class or global rule was skipped")
end)

test("Enchanting and Inscription resolve independently on disjoint slots", function()
    setup()
    professionSet[333], professionSet[773] = true, true
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Warrior", spec = "Fury", slot = "Finger",
        enhancement = {type="item",id=333001},
    }, "enchanting")
    BisTooltip:DefineEnhancementOverride({
        profession = 773, class = "Warrior", spec = "Fury", slot = "Head",
        enhancement = {type="item",id=773001},
    }, "inscription")
    local shown = slots()
    assert(shown[1].enhs[1].id == 773001, "Inscription head rule missing")
    assert(shown[2].enhs[1].id == 333001, "Enchanting finger rule missing")
end)

test("profession overrides global and replaces only index one", function()
    setup()
    professionSet[333] = true
    local base = Bistooltip_bislists.Warrior.Fury.T7[1]
    base.enhs = {
        {type="spell",id=111}, {type="item",id=222}, {type="item",id=333},
    }
    BisTooltip:DefineEnhancementOverride({
        class = "Warrior", spec = "Fury", slot = "Head",
        enhancement = {type="item",id=10},
    }, "global")
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Warrior", spec = "Fury", slot = "Head",
        enhancement = {type="item",id=20},
    }, "profession")
    local shown = slots()[1]
    assert(shown.enhs[1].id == 20, "profession rule did not outrank global")
    assert(shown.enhs[2].id == 222 and shown.enhs[3].id == 333,
        "targeted override replaced later gems")
    assert(base.enhs[1].id == 111 and base.enhs[2].id == 222,
        "targeted override mutated the bound database")
end)

test("an empty Trinket enhancement list gains only index one", function()
    setup()
    local base = {slot_name = "Trinket", enhs = {}, 101, 102}
    table.insert(Bistooltip_bislists.Warrior.Fury.T7, base)
    BisTooltip:DefineEnhancementOverride({
        class = "Warrior", spec = "Fury", phase = "T7", slot = "Trinket",
        enhancement = {type="item",id=5000161},
    }, "test")
    local shown = slots()[3]
    assert(shown.enhs[1].id == 5000161 and shown.enhs[2] == nil,
        "empty Trinket list was not populated cleanly")
    assert(next(base.enhs) == nil, "empty base Trinket list was mutated")
end)

test("slot views prefer exact phase and isolate registry and caller mutations", function()
    setup()
    professionSet[333] = true
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Warrior", spec = "Fury", slot = "Head",
        enhancement = {type="item",id=10},
    }, "common")
    local exactRule = {
        profession = 333, class = "Warrior", spec = "Fury", phase = "T7", slot = "Head",
        enhancement = {type="item",id=20},
    }
    BisTooltip:DefineEnhancementOverride(exactRule, "phase")
    exactRule.enhancement.id = 777
    local exact = BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T7")[1]
    local common = BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T8")[1]
    assert(exact.enhs[1].id == 20 and common.enhs[1].id == 10,
        "phase precedence or COMMON fallback was not preserved")
    exact.enhs[1].id = 999
    assert(BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T7")[1].enhs[1].id == 20,
        "caller mutation reached the override registry")
    assert(Bistooltip_bislists.Warrior.Fury.T7[1].enhs[1] == nil,
        "automatic rule mutated the bound database")
end)

test("an exact-phase rule leaves other phases unchanged without COMMON", function()
    setup()
    BisTooltip:DefineEnhancementOverride({
        class = "Warrior", spec = "Fury", phase = "T7", slot = "Head",
        enhancement = {type="item",id=20},
    }, "phase")
    local t7 = BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T7")[1]
    local t8 = BistooltipData.GetSlotsForSpec("Warrior", "Fury", "T8")[1]
    assert(t7.enhs[1].id == 20, "exact phase rule was skipped")
    assert(t8.enhs[1].id == 80, "exact phase rule leaked to another phase")
end)

test("targeted rules survive database switches without stale mutation", function()
    setup()
    professionSet[333] = true
    BisTooltip:DefineEnhancementOverride({
        profession = 333, class = "Warrior", spec = "Fury", slot = "Finger",
        enhancement = {type="item",id=333001},
    }, "test")
    assert(slots()[2].enhs[1].id == 333001, "rule missing from initial database")
    saved.global.data_source = "wowtbc"
    BistooltipAddon:changeSpec("wowtbc")
    assert(slots()[2].enhs[1].id == 333001, "rule was lost after database switch")
    assert(Bistooltip_bislists.Warrior.Fury.T7[2].enhs[1] == nil,
        "rule was replayed destructively into the new database")
end)

assert(failures == 0, tostring(failures) .. " data state regression(s)")
print("data_state: OK")
