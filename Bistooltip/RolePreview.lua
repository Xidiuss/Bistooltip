-- Preview the marginal change to a repeatable action, never rescale an EP result.
local S=BistooltipData.Shopping
local L=BistooltipConstants.L
local min,max=math.min,math.max
local armorK=467.5*83-22167.5
local tanks={["Death knight/Blood tank"]=true,["Druid/Feral tank"]=true,
    ["Paladin/Protection"]=true,["Warrior/Protection"]=true}
-- Level 80: spell ID, school, mean direct component, coefficient, cast time (s), heal.
local flash={48071,2,2049.5,.8057,1.5,true}
local shadowBolt={47809,6,734.5,.857,3}
local spells={
    ["Priest/Holy"]=flash,["Priest/Discipline"]=flash,
    ["Paladin/Holy"]={48782,2,5166,1.679,2.5,true},
    ["Druid/Restoration"]={48443,4,2364,.538,2,true},
    ["Shaman/Restoration"]={49276,4,1720,.807,1.5,true},
    ["Priest/Shadow"]={48156,6,588,.813,3},
    ["Warlock/Affliction"]=shadowBolt,["Warlock/Demonology"]=shadowBolt,
    ["Warlock/Destruction"]={47838,3,629,.714,2.5},
    ["Mage/Fire"]={42833,3,1020.5,1,3.5},
    ["Mage/Fire FFB"]={47610,3,780,.857,3},
    ["Mage/Frost"]={42842,5,835,.857,3},
    ["Mage/Arcane"]={42897,7,1281,.714,2.5},
    ["Druid/Balance"]={48465,7,1255,1.12,3.5},
    ["Shaman/Elemental"]={49238,4,769,.7143,2.5},
}

function S.unitFor(profile)
    if tanks[profile] then return "EHP" end
    local action=spells[profile]
    return action and action[6] and "HPS" or "DPS"
end

local function rating(id)
    return GetCombatRating and GetCombatRating(id) or 0
end

-- Snapshot only player-sheet numbers, keyed by actual spec, never by the browsed spec.
function S.captureBaseline(profile)
    if not UnitLevel or UnitLevel("player")~=80 then return end
    if InCombatLockdown and InCombatLockdown() then return end
    local v={}
    local cast=spells[profile]
    if tanks[profile] then
        local _,armor=UnitArmor("player")
        v.hp,v.armor=UnitHealthMax("player"),armor
        if not v.hp or v.hp<=0 or not armor then return end
    elseif cast then
        v.power=cast[6] and GetSpellBonusHealing() or GetSpellBonusDamage(cast[2])
        v.crit=GetSpellCritChance(cast[2])/100
        v.haste,v.hit=rating(20),rating(8)
    else
        local ranged=profile:match("^Hunter/")~=nil
        local speed,lo,hi,offSpeed,offLo,offHi
        if ranged then
            speed,lo,hi=UnitRangedDamage("player")
        else
            speed,offSpeed=UnitAttackSpeed("player")
            lo,hi,offLo,offHi=UnitDamage("player")
        end
        if not speed or speed<=0 or not lo or not hi then return end
        v.swing=(lo+hi)/(2*speed)
        if offSpeed and offSpeed>0 and offLo and offHi and offHi>0 then
            v.off=(offLo+offHi)/(2*offSpeed)
        end
        v.crit=(ranged and GetRangedCritChance() or GetCritChance())/100
        v.haste,v.hit=rating(ranged and 19 or 18),rating(ranged and 7 or 6)
        v.exp,v.arp=rating(24),rating(25)
    end
    S.db.baseline=S.db.baseline or {}
    S.db.baseline[profile]=v
end

local function chance(x) return min(1,max(0,x)) end
local function ehp(hp,armor)
    return max(0,hp)*(1+min(3,max(0,armor)/armorK))
end

-- Standard level-80 benchmark when there is no corresponding character snapshot.
local standard={hp=30000,armor=25000,power=2000,crit=.2,haste=400,hit=200,
    swing=450,exp=150,arp=300}
local empty={}
local statKeys={"STRENGTH","AGILITY","STAMINA","INTELLECT","SPIRIT","SPELL_POWER","ATTACK_POWER",
    "CRIT_RATING","HIT_RATING","HASTE_RATING","EXPERTISE_RATING","ARMOR_PENETRATION_RATING",
    "DEFENSE_SKILL_RATING","DODGE_RATING","PARRY_RATING","BLOCK_RATING","BLOCK_VALUE","MANA_REGENERATION","ARMOR"}
if not S.fields then
    S.fields={"str","agi","sta","int","spi","sp","ap","crit","hit","haste","exp","arp","def","dodge","parry","block","bv","mp5","armor"}
end
local known={}
function S.previewStats(id)
    if not id then return end
    if S.stats and S.stats[id] then return S.stats[id] end
    if known[id] then return known[id] end
    if not GetItemStats then return end
    local _,link=GetItemInfo(id)
    if not link then return end
    local ok,raw=pcall(GetItemStats,link)
    if not ok or type(raw)~="table" then return end
    local stats={}
    for i,k in ipairs(statKeys) do stats[i]=raw["ITEM_MOD_"..k.."_SHORT"] end
    stats[19]=stats[19] or raw.RESISTANCE0_NAME
    if next(stats) then known[id]=stats; return stats end
end

local function calculate(profile,v,slot,a,b,id,ref)
    local function diff(i) return (a[i] or 0)-(b[i] or 0) end
    if tanks[profile] then
        local armor=diff(19)+2*diff(2)
        return ehp(v.hp+10*diff(3),v.armor+armor)-ehp(v.hp,v.armor),L("Physical hits").." (83)"
    end
    local cast=spells[profile]
    if cast then
        local coeff=cast[4]
        local power=diff(6)
        if profile=="Priest/Holy" then
            local wh=S.realm=="Frostmourne"
            power=power+diff(5)*(wh and .455 or .25)
            coeff=coeff+(wh and .30 or .20)
        end
        local function rate(add)
            local haste=1+max(0,v.haste+add*diff(10))/3279
            local crit=chance(v.crit+add*diff(8)/4590.6)
            local hit=cast[6] and 1 or chance(.83+max(0,v.hit+add*diff(9))/2623.2)
            local base=cast[3]+coeff*max(0,v.power+add*power)
            return base*hit*(1+.5*crit)/max(1,cast[5]/haste)
        end
        return rate(1)-rate(0),(GetSpellInfo and GetSpellInfo(cast[1])) or ("#"..cast[1])
    end
    local class=profile:match("^([^/]+)")
    local ranged=class=="Hunter"
    local agility=class=="Rogue" or class=="Shaman" or class=="Druid" or ranged
    local attack=diff(7)
    if ranged then attack=attack+diff(2)
    elseif agility then attack=attack+diff(2)+diff(1)*(class=="Druid" and 2 or 1)
    else attack=attack+2*diff(1) end
    local dual=class=="Rogue" or profile=="Warrior/Fury" or profile=="Shaman/Enhancement" or profile=="Death knight/Frost"
    if v~=standard and not ranged then dual=v.off~=nil end
    local weapon=0
    if (ranged and slot=="Ranged") or (not ranged and (slot=="Weapon" or slot=="Off hand")) then
        local wd=S.weaponDPS or empty
        if not wd[id] or (ref and not wd[ref]) then return end
        weapon=wd[id]-(wd[ref] or 0)
        if slot=="Off hand" then
            if not dual then return end
            weapon=weapon*.5
        elseif class=="Druid" then
            -- Cat form converts weapon DPS above the feral threshold to AP.
            local function fap(dps) return max(0,math.floor((dps-54.8)*14)) end
            attack=attack+fap(wd[id])-fap(wd[ref] or 0)
            weapon=0
        end
    end
    local baseSwing=v.swing+(dual and (v.off or v.swing*.5) or 0)
    local extra=weapon+attack/14*(dual and 1.5 or 1)
    local function rate(add)
        local haste=1+max(0,v.haste+add*diff(10))/3279
        local swing=baseSwing/(1+v.haste/3279)+add*extra
        local miss=max(0,(dual and .27 or .08)-max(0,v.hit+add*diff(9))/3279)
        local dodge=ranged and 0 or max(0,.065-max(0,v.exp+add*diff(11))/3279)
        local hit=chance(1-miss-dodge)
        local crit=chance(v.crit+add*diff(8)/4590.6)
        local pen=chance((v.arp+add*diff(12))/1399.57)
        local armor=10643-pen*min(10643,(10643+armorK)/3)
        return max(0,swing)*haste*(hit+min(hit,crit))*15232.5/(15232.5+armor)
    end
    return rate(1)-rate(0),L(ranged and "Auto Shot" or "Auto attacks")
end

function S.preview(row,preferEP)
    local x=row.x
    row.value,row.unit,row.basis=row.delta,"EP",nil
    if preferEP then return end
    local a,b=S.previewStats(x.id),S.previewStats(row.ref)
    if row.source=="Empty slot" then b=empty end
    if not a or not b then return end
    local live=(row.source=="Equipped" or row.source=="Saved set") and S.db.baseline and S.db.baseline[x.profile]
    local value,action=calculate(x.profile,live or standard,x.slot,a,b,x.id,row.ref)
    if not value then return end
    row.unit=S.unitFor(x.profile)
    row.value=value
    row.basis=(live and L(row.source) or L("Standard model")).." · "..action
end
