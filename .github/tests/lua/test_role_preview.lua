-- Run from Core with Lua 5.1. Numbers are component previews, not full raid simulations.
local S={db={},stats={[1]={},[2]={}},realm="Core"}
local host=setmetatable({
    BistooltipData={Shopping=S},BistooltipConstants={L=function(k) return k end},
    UnitLevel=function() return 80 end,
    UnitArmor=function() return 123,16635 end,
    UnitHealthMax=function() return 30000 end,
    GetCombatRating=function() return 0 end,
    GetSpellBonusHealing=function() return 2100 end,
    GetSpellBonusDamage=function() return 2200 end,
    GetSpellCritChance=function() return 0 end,
    UnitAttackSpeed=function() return 2.5 end,
    UnitDamage=function() return 800,1000 end,
    UnitRangedDamage=function() return 2.8,750,850 end,
    GetCritChance=function() return 24 end,
    GetRangedCritChance=function() return 28 end,
},{__index=_G})
setfenv(assert(loadfile("Bistooltip/RolePreview.lua")),host)()

local function test(profile,item,unit)
    S.captureBaseline(profile)
    S.stats[1]=item
    local row={x={id=1,slot="Back",profile=profile},ref=2,source="Equipped",delta=-555}
    S.preview(row,false)
    assert(row.unit==unit and row.basis and row.delta==-555)
    local result=row.value
    S.preview(row,true)
    assert(row.unit=="EP" and row.value==-555 and not row.basis)
    return result
end
assert(test("Warrior/Protection",{[3]=100},"EHP")==2000)
assert(test("Death knight/Blood tank",{[3]=-100},"EHP")==-2000)
assert(test("Paladin/Protection",{[19]=16635},"EHP")==30000)
assert(test("Druid/Feral tank",{[19]=99999},"EHP")==60000)
assert(test("Warrior/Fury",{[7]=160},"DPS")>0)
assert(test("Hunter/Survival",{[2]=80},"DPS")>0)
assert(test("Mage/Arcane",{[6]=100},"DPS")>0)
assert(test("Priest/Holy",{},"HPS")==0)
local normal=test("Priest/Holy",{[5]=100},"HPS")
assert(math.abs(normal-25*1.0057/1.5)<.0001)
S.realm="Frostmourne"
local holy=test("Priest/Holy",{[5]=100},"HPS")
assert(math.abs(holy-45.5*1.1057/1.5)<.0001)
assert(test("Paladin/Holy",{[5]=100},"HPS")==0)
assert(test("Shaman/Restoration",{[6]=100},"HPS")>0)
assert(test("Druid/Restoration",{[6]=100},"HPS")>0)
local ref={x={profile="Priest/Holy",slot="Neck",id=1},ref=2,source="BIS T8",delta=20}
S.preview(ref,false)
assert(ref.unit=="HPS" and ref.basis:find("Standard model",1,true))
ref.ref=99
S.preview(ref,false)
assert(ref.unit=="EP" and ref.value==20)
print("role preview: OK (physical EHP, auto attacks, spell rates, profiles and EP fallback)")
