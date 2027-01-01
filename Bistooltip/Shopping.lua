-- Shopping projections are disposable. Only purchases and personal vendor order persist.
local D = BistooltipData
local S = { filters={}, pick={}, marks={}, catalog={}, realm="Core", page=1, search="" }
D.Shopping = S

local none = {}
local inventory = {Head=1,Neck=2,Shoulder=3,Back=15,Chest=5,Wrist=9,Hands=10,Waist=6,
    Legs=7,Feet=8,Finger=11,Trinket=13,Weapon=16,["Off hand"]=17,Ranged=18,Relic=18}
local classes = {Druid=1,Hunter=2,Mage=3,Paladin=4,Priest=5,Rogue=6,Shaman=7,Warlock=8,Warrior=9,["Death knight"]=10}
local armor = {Warrior=4,Paladin=4,["Death knight"]=4,Hunter=3,Shaman=3,Rogue=2,Druid=2}
local weapons = {Warrior="12346789",Paladin="14679",["Death knight"]="1469",Hunter="123689",
    Mage="2589",Priest="2458",Warlock="2589",Druid="234568",Shaman="1234578",Rogue="12349"}
local ranged = {Warrior="1236",Hunter="1236",Rogue="1236",Paladin="5",Druid="4",Shaman="7",
    ["Death knight"]="9",Mage="8",Warlock="8",Priest="8"}

local function allowed(info, class, spec, slot)
    local kind, hand = info[6],info[7]
    if info[9]~="" and not (" "..info[9].." "):find(" "..tostring(classes[class]).." ",1,true) then return false end
    if info[5] > (armor[class] or 1) then return false end
    if info[8]>0 then return (ranged[class] or ""):find(tostring(info[8]),1,true)~=nil end
    if kind==0 then return true end
    if not (weapons[class] or ""):find(tostring(kind),1,true) then return false end
    if slot=="Off hand" and info[1]=="Weapon" then
        if hand==4 then return class=="Warrior" and spec=="Fury" and (kind==1 or kind==4 or kind==9) end
        return hand==2 and (class=="Warrior" or class=="Rogue" or class=="Hunter" or class=="Death knight"
            or (class=="Shaman" and spec=="Enhancement"))
    end
    return true
end

function S.bind(char)
    char.shopping=char.shopping or {}
    char.shopping[S.realm]=char.shopping[S.realm] or {}
    local db=char.shopping[S.realm]
    for _,k in ipairs({"list","order","pin","refs","outfits"}) do db[k]=db[k] or {} end
    S.db=db
end

function S.begin(class,spec,phase,horde)
    local db = BistooltipAddon.db
    local context = table.concat({S.realm,db.global.data_source or "",class,spec,phase,horde and "H" or "A"},"/")
    if S.context~=context then
        S.resetView()
        S.context=context
    end
    S.class,S.spec,S.phase,S.horde=class,spec,phase,horde
    S.bind(db.char)
    S.key=context.."/"
    S.profile=class.."/"..spec
end

function S.resetView()
    S.pick,S.expanded,S.swap,S.search,S.page={},nil,nil,"",1
    BistooltipState.ClearSelectedSwapItem()
end

function S.price(id,filtered,preferred)
    local first
    for _,route in ipairs((BisTooltip_ItemAcquisition or none)[id] or none) do
        if route.kind=="VENDOR" and route.cost and #route.cost==1 then
            local cost=route.cost[1]
            if cost.currency and type(cost.amount)=="number" and cost.amount>0 and cost.currency~="Gold"
                and (not filtered or not next(S.filters) or S.filters[cost.currency]) then
                if preferred==cost.currency then return cost end
                first=first or cost
            end
        end
    end
    if not preferred then return first end
end

function S.score(id,profile,strict)
    local index=S.profiles and S.profiles[profile]
    local row=S.ep and S.ep[id]
    if not index or (strict and S.manual[id]) then return end
    if not row then return end
    return tonumber(row:sub(index*6-5,index*6))/100
end

function S.slotName(name)
    if name=="Ring 1" or name=="Ring 2" then return "Finger" end
    if name=="Trinket 1" or name=="Trinket 2" then return "Trinket" end
    return name
end

local function capacity(slot)
    return (slot=="Finger" or slot=="Trinket") and 2 or 1
end

function S.find(slot,id)
    local count,first=0
    for i,x in ipairs(S.db.list) do
        if x.profile==S.profile and x.slot==slot then
            if x.id==id then return i end
            count=count+1
            first=first or i
        end
    end
    return nil,count>=capacity(slot) and first
end

function S.add(slot,id,action)
    local same,other=S.find(slot,id)
    if same then S.active=S.db.list[same]; return "existing" end
    if other and not action then return "conflict",other end
    local price=S.price(id,true)
    if not price then return "missing" end
    local x={slot=slot,id=id,profile=S.profile,phase=S.phase,currency=price.currency}
    local pos=action=="replace" and other or #S.db.list+1
    S.db.list[pos]=x
    S.active=x
    return "added"
end

function S.nextPrice(x)
    local after,first=false
    for _,route in ipairs((BisTooltip_ItemAcquisition or {})[x.id] or {}) do
        local c=route.cost and route.cost[1]
        if route.kind=="VENDOR" and c and #route.cost==1 and c.currency and S.price(x.id,false,c.currency) then
            first=first or c.currency
            if after and x.currency~=c.currency then x.currency=c.currency; return end
            after=c.currency==x.currency
        end
    end
    x.currency=first or x.currency
end

function S.wallet()
    local counts={}
    if GetCurrencyListSize and GetCurrencyListInfo then
        for i=1,GetCurrencyListSize() do
            local name,header,_,_,_,amount,_,_,id=GetCurrencyListInfo(i)
            if not header and amount then
                if id and id>0 then counts[id]=amount end
                if name then counts[name]=amount end
            end
        end
    end
    for _,m in ipairs(S.marks) do
        local id=m[3]
        if id then counts[m[1]]=counts[id] or counts[m[1]] or (GetItemCount and GetItemCount(id)) end
    end
    return counts
end

function S.name(id)
    return GetItemInfo(id) or (S.catalog[id] and S.catalog[id][2]) or ("#"..id)
end

local function extraOrder(a,b)
    if a.score~=b.score then return a.score>b.score end
    return a.id<b.id
end

local function extras(slot)
    if S.indexProfile~=S.profile then
        local bySlot={}
        local function put(name,id,info)
            if not allowed(info,S.class,S.spec,name) then return end
            bySlot[name]=bySlot[name] or {}
            table.insert(bySlot[name],{id=id,score=S.score(id,S.profile) or -1})
        end
        for id,info in pairs(S.catalog) do
            put(info[1],id,info)
            if info[1]=="Weapon" then put("Off hand",id,info) end
        end
        for _,list in pairs(bySlot) do table.sort(list,extraOrder) end
        S.indexProfile,S.index=S.profile,bySlot
    end
    return S.index[slot]
end

function S.matches(id,search)
    return not search or search=="" or tostring(id):find(search,1,true)
        or S.name(id):lower():find(search,1,true)
        or (S.catalog[id] and S.catalog[id][2]:lower():find(search,1,true))
end

function S.vendorSlot(slot,search)
    local name=slot.slot_name
    local order=S.db.order[S.key..name] or {}
    local view={slot_name=name,enhs=slot.enhs,offers={},vendor=true,baseRanks={},vendorRanks={}}
    local seen={}
    if search and name:lower():find(search,1,true) then search="" end
    local function consider(id)
        if id and id>0 and not seen[id] then
            seen[id]=true
            if S.price(id,true) and D.GetOwnedCount(id)==0 and S.matches(id,search) then
                table.insert(view.offers,id)
                view.vendorRanks[id]=#view.offers
            end
        end
    end
    for i=1,6 do
        if slot[i] and slot[i]>0 then
            local id=D.GetDisplayItemID(slot[i],S.horde)
            view.baseRanks[id]=view.baseRanks[id] or i
            consider(id)
        end
    end
    for _,extra in ipairs(extras(name) or {}) do consider(extra.id) end
    local byID={}
    for _,id in ipairs(view.offers) do byID[id]=true end
    local function show(id)
        if byID[id] and #view<5 then view[#view+1]=id; byID[id]=nil end
    end
    for _,id in ipairs(order) do show(id) end
    for _,id in ipairs(view.offers) do show(id) end
    if #view>0 then return view end
end

function S.pin(slot,id)
    local k=S.key..slot
    local order={id}
    for _,old in ipairs(S.db.order[k] or {}) do
        if old~=id then order[#order+1]=old end
    end
    S.db.order[k],S.db.pin[k]=order,id
    S.pick[slot],S.expanded,S.swap=id,nil,nil
end

function S.restore()
    for _,dict in ipairs({S.db.order,S.db.pin}) do
        for k in pairs(dict) do
            if k:sub(1,#S.key)==S.key then dict[k]=nil end
        end
    end
    S.resetView()
end

function S.swapTop(slot,index)
    local name=slot.slot_name
    local sel=S.swap
    if not sel or sel.slot~=name then
        S.swap={slot=name,id=slot[index]}
        S.pick[name]=slot[index]
        return
    end
    local order,from={}
    for j,id in ipairs(slot) do
        order[j]=id
        if id==sel.id then from=j end
    end
    if from then
        order[from],order[index]=order[index],order[from]
        S.db.order[S.key..name]=order
    end
    S.pick[name],S.swap=order[1],nil
end

function S.selected(slot)
    local first,choice
    for _,raw in ipairs(slot) do
        if raw>0 then
            local id=slot.vendor and raw or D.GetDisplayItemID(raw,S.horde)
            if S.price(id,true) and D.GetOwnedCount(id)==0 then
                first=first or id
                if id==S.pick[slot.slot_name] then choice=id end
            end
        end
    end
    return choice or first
end

function S.project(slots,search)
    local result={}
    for _,slot in ipairs(slots) do
        local view=S.vendorSlot(slot,search)
        if view then table.insert(result,view) end
    end
    return result
end

local colorIndex={r=1,y=2,b=3}
local empty={EMPTY_SOCKET_RED="r",EMPTY_SOCKET_BLUE="b",EMPTY_SOCKET_YELLOW="y",EMPTY_SOCKET_META="m"}
local function sockets(id)
    local layout=S.realmSockets and S.realmSockets[id] or S.sockets[id]
    if layout~=nil then return layout end
    if not GetItemStats then return end
    local _,link=GetItemInfo(id)
    if not link then return end
    local ok,stats=pcall(GetItemStats,link)
    if not ok or type(stats)~="table" then return end
    local result=""
    for key,c in pairs(empty) do result=result..string.rep(c,stats[key] or 0) end
    return result
end

-- Keep recommendations in the view. Never attach a new enhancement array to a ranking row.
function S.enhancements(slot,id)
    if not id or id<=0 then return nil end
    local layout=sockets(id)
    -- Uncached unknown items cannot inherit the previous item's sockets.
    if not layout then layout="" end
    local result,preferred={},{}
    for _,e in ipairs(slot.enhs or {}) do
        local color=e.type=="item" and S.colors[e.id]
        if color then
            preferred[#preferred+1]={id=e.id,color=color}
        else
            result[#result+1]=e
        end
    end
    local defaults=S.gems[S.profile]
    if not defaults and S.spec=="Spellhance" then defaults=S.gems["Shaman/Enhancement"] end
    for j=1,#layout do
        local c=layout:sub(j,j)
        local gem
        for _,g in ipairs(preferred) do
            if not g.used and g.color:find(c,1,true) then
                gem=g.id; g.used=true; break
            end
        end
        if not gem and defaults and colorIndex[c] then
            local offset=(S.phase=="T7" or S.phase=="PR") and 0 or 3
            gem=defaults[offset+colorIndex[c]]
        end
        if not gem and c=="m" then
            if S.spec:find("tank") or S.spec=="Protection" then gem=41380
            elseif S.class=="Mage" or S.class=="Warlock" or S.spec=="Shadow" or S.spec=="Elemental" or S.spec=="Balance" then gem=41285
            elseif S.spec=="Holy" or S.spec=="Discipline" or S.spec=="Restoration" then gem=41401
            else gem=41398 end
        end
        if gem then result[#result+1]={type="item",id=gem}
        else result[#result+1]={type="socket",color=c} end
    end
    return result
end

-- Raid stages affect ownership only. Never infer a family from a name or ID offset.
local lastFamilies
function S.refreshUpgradeFamilies()
    local families=_G.AtlasLoot_RebuffedUpgradeFamilies
    if not S.raidBase or type(families)~="table" or families==lastFamilies then return end
    lastFamilies=families
    for base,versions in pairs(families) do
        if type(base)=="number" and type(versions)=="table" then
            local first=versions[1]
            if type(first)=="table" and first[1]==base and first[2]==4 and type(first[3])=="number"
                and first[3]>=200 and type(first[6])=="string" and first[6]:find("raid_stage_0",1,true) then
                for _,v in ipairs(versions) do
                    if type(v)=="table" and type(v[1])=="number" and v[1]~=base and v[2]==4
                        and type(v[3])=="number" and v[3]>first[3] and type(v[6])=="string"
                        and v[6]:match("%(raid_stage_[1-9]%d*%)$") and not S.raidBase[v[1]] then
                        S.raidBase[v[1]]=base
                    end
                end
            end
        end
    end
end

function S.toggleWalletFilter(currency)
    if S.walletFilter==currency then S.walletFilter=nil else S.walletFilter=currency end
end

local function equipped(slot,profile)
    local idx=inventory[slot]
    if not idx then return end
    local function get(n)
        local link=GetInventoryItemLink("player",n)
        return link and tonumber(link:match("item:(%d+)"))
    end
    local id=get(idx)
    if capacity(slot)==2 then
        local other=get(idx+1)
        if not id or not other then return end
        local a,b=S.score(id,profile),S.score(other,profile)
        if not a or not b then return end
        if b<a then id=other end
    end
    return id
end

function S.rememberGear()
    local db=BistooltipAddon and BistooltipAddon.db
    if not db or not db.char then return end
    if not S.db or not db.char.shopping or db.char.shopping[S.realm]~=S.db then S.bind(db.char) end
    local class,spec=BistooltipPlayerContext.GetPlayerClassSpecKeys()
    if not class or not spec then return end
    local current=class.."/"..spec
    local outfit={}
    for slot in pairs(inventory) do outfit[slot]=equipped(slot,current) end
    S.db.outfits[current]=outfit
    if S.captureBaseline then S.captureBaseline(current) end
    return current
end

-- Keep the source explicit: distance from a target is not an equipped upgrade.
local function comparison(x,current)
    local a=S.score(x.id,x.profile)
    local ref=S.db.refs[x.profile.."/"..x.slot]
    local source="Manual"
    if not ref then
        ref=(S.db.outfits[x.profile] or none)[x.slot]
        source=x.profile==current and "Equipped" or "Saved set"
    end
    local original=ref
    if ref and S.raidBase and S.raidBase[ref] then
        ref=S.raidBase[ref]
        source="Base item"
    end
    local b=ref and S.score(ref,x.profile)
    if a and not b then
        local class,spec=x.profile:match("^([^/]+)/(.+)$")
        local specData=((_G.Bistooltip_bislists or none)[class] or none)[spec]
        for _,slot in ipairs(specData and specData[x.phase] or none) do
            if slot.slot_name==x.slot then
                local id=D.GetDisplayItemID(slot[1],S.horde)
                if id and S.score(id,x.profile) then
                    ref,source,b=id,"BIS "..x.phase,S.score(id,x.profile)
                    break
                end
            end
        end
        if not b then ref,source,b=nil,"Empty slot",0 end
    end
    local approximate=S.manual and (S.manual[x.id] or S.manual[ref]) or (original and original~=ref)
    return ref,source,a and b and a-b,approximate
end

local function visible(entry)
    return (not S.onlySpec or entry.profile==S.profile)
        and (not S.walletFilter or entry.currency==S.walletFilter)
end

-- A closed wishlist only needs the count, not a gear snapshot or a price calculation.
function S.visibleCount()
    if not S.onlySpec and not S.walletFilter then return #S.db.list end
    local count=0
    for _,entry in ipairs(S.db.list) do
        if visible(entry) then count=count+1 end
    end
    return count
end

function S.summary()
    local rows,totals={},{}
    local current=S.rememberGear()
    for i,x in ipairs(S.db.list) do
        local cost=S.price(x.id,false,x.currency)
        local have=D.GetOwnedCount(x.id)>0
        if not have and cost then totals[x.currency]=(totals[x.currency] or 0)+cost.amount end
        if visible(x) then
            local ref,source,delta,approximate=comparison(x,current)
            -- A missing outfit has no measured gain. Prioritize absolute item value per mark.
            local target=source:sub(1,4)=="BIS " or source=="Empty slot"
            local ratio=not have and cost and delta and (target and S.score(x.id,x.profile) or delta)/cost.amount or nil
            rows[#rows+1]={index=i,x=x,cost=cost and cost.amount,have=have,ref=ref,source=source,approximate=approximate,delta=delta,ratio=ratio}
        end
    end
    if S.optimize then
        table.sort(rows,function(a,b)
            if a.x.currency~=b.x.currency then return a.x.currency<b.x.currency end
            if a.x.profile~=b.x.profile then return a.x.profile<b.x.profile end
            local x,y=a.ratio or -math.huge,b.ratio or -math.huge
            if x~=y then return x>y end
            return a.index<b.index
        end)
    end
    return rows,totals,current
end
