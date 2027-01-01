-- Offline Lua 5.1. Run from Core, optionally pass the Whitemane addon directory.
local host=setmetatable({}, {__index=_G})
host._G=host
local function load(path)
    return setfenv(assert(loadfile(path)),host)()
end
local function addon(name) load("Bistooltip/"..name..".lua") end
host.GetItemInfo=function(id) return "Test "..id end
host.GetCurrencyListSize=function() return 1 end
host.GetCurrencyListInfo=function() return "Mark",false,nil,nil,nil,44,nil,nil,131010 end
host.GetItemCount=function() return 8 end
host.BistooltipAddon={db={char={},global={data_source="wowsims"}}}
host.Bistooltip_char_equipment={}
host.BistooltipPlayerContext={GetPlayerClassSpecKeys=function() return "Warrior","Fury" end}
host.GetInventoryItemLink=function() return "item:45138:0" end
addon("Constants")
addon("Locale")
addon("Utils")
addon("GemData")
addon("DataProvider")
addon("StateManager")
addon("Shopping")
addon("RolePreview")
addon("SocketData")
addon("ShoppingUI")
local shop=host.BistooltipData.Shopping
local function offer(currency,amount)
    return {kind="VENDOR",cost={{currency=currency,amount=amount}}}
end
local mark="Echo of the Titans"
shop.marks={{mark,"Titans",131010,"Test"},{"Crest","Crest",1401732,"Test"}}
host.BisTooltip_ItemAcquisition={}
for i=1,8 do host.BisTooltip_ItemAcquisition[i]={offer(mark,i*10)} end
host.BisTooltip_ItemAcquisition[7][2]=offer("Crest",15)
host.BisTooltip_ItemAcquisition[9]={{kind="VENDOR",cost={{currency=mark,amount=2},{item=5,amount=3}}}}
shop.catalog={[7]={"Back","Extra","",213,1,0,0,0,""}}
shop.begin("Warrior","Fury","T8",false)
local slot={slot_name="Back",1,2,3,4,5,6,enhs={{type="spell",id=123},{type="item",id=40142}}}
local view=shop.vendorSlot(slot)
assert(#view==5 and #view.offers==7 and view[1]==1)
assert(shop.vendorSlot(slot,"test 7")[1]==7)
assert(not shop.price(9))
shop.filters.Crest=true
assert(#shop.vendorSlot(slot)==1 and shop.vendorSlot(slot)[1]==7)
assert(shop.add("Back",7)=="added" and shop.active.currency=="Crest")
shop.filters={}
assert(shop.add("Back",7)=="existing" and #shop.db.list==1)
assert(shop.add("Back",2)=="conflict" and #shop.db.list==1)
local _,totals=shop.summary()
assert(totals.Crest==15 and shop.wallet()[mark]==44)
shop.nextPrice(shop.active)
local _,after=shop.summary()
assert(after[mark]==70 and not after.Crest)
shop.add("Back",2,"replace")
assert(#shop.db.list==1 and shop.db.list[1].id==2)
for _,name in ipairs({"Finger","Trinket"}) do
    assert(shop.add(name,3)=="added" and shop.add(name,4)=="added")
    assert(shop.add(name,5)=="conflict")
end
shop.pin("Back",7)
view=shop.vendorSlot(slot)
assert(view[1]==7 and slot[1]==1)
shop.sockets[7]="ryb"
shop.sockets[1]=""
local gems=shop.enhancements(view,7)
assert(#gems==4 and gems[1].id==123)
for i,c in ipairs({"r","y","b"}) do assert(shop.colors[gems[i+1].id]:find(c,1,true)) end
shop.swapTop(view,1)
shop.swapTop(view,2)
view=shop.vendorSlot(slot)
assert(view[1]==1 and view[2]==7 and #shop.enhancements(view,1)==1)
assert(slot[1]==1 and #slot.enhs==2 and slot.enhs[2].id==40142)
shop.begin("Paladin","Holy","T8",false)
assert(shop.add("Back",1)=="added")
shop.onlySpec=true
local holy=shop.summary()
assert(#holy==1 and not holy[1].ref and not holy[1].delta)
shop.begin("Warrior","Fury","T8",false)
assert(shop.vendorSlot(slot)[2]==7)
shop.restore()
assert(shop.vendorSlot(slot)[2]==2)
shop.profiles={["Warrior/Fury"]=1}
shop.ep={[45138]="000100",[2]="000200",[3]="000800",[4]="000300"}
shop.manual={}
shop.optimize=true
local ordered=shop.summary()
assert(ordered[1].x.id==3 and shop.db.list[1].id==2)
host.Bistooltip_char_equipment[3]={bags=1}
assert(shop.vendorSlot(slot)[3]==4)
local gridFilter=shop.filters
shop.toggleWalletFilter("Crest")
local restricted,whole=shop.summary()
assert(#restricted==0 and whole[mark]>0 and shop.filters==gridFilter and not next(gridFilter))
shop.toggleWalletFilter("Crest")
host.Bistooltip_bislists={Paladin={Holy={T8={{slot_name="Back",45138}}}}}
shop.profiles["Paladin/Holy"]=1
shop.ep[1]="000300"
shop.begin("Paladin","Holy","T8",false)
local off=shop.summary()
assert(off[1].source=="BIS T8" and off[1].delta==2)
shop.db.outfits["Paladin/Holy"]={Back=2}
off=shop.summary()
assert(off[1].source=="Saved set" and off[1].delta==1)
shop.db.refs["Paladin/Holy/Back"]=3
off=shop.summary()
assert(off[1].source=="Manual" and off[1].delta==-5)
shop.begin("Warrior","Fury","T8",false)
print("shopping: OK (filters, alternate prices, roles, dual slots, sockets, ordering)")
if arg and arg[1] and not arg[1]:match('%.lua$') then
    addon("SourceRegistry")
    addon("ItemAcquisition")
    addon("SourceFormatter")
    addon("PluginAPI")
    host.BisTooltip.InsertBiSSlotRank=function() end
    load(arg[1].."/main.lua")
    load(arg[1].."/ShoppingData.lua")
    load(arg[1].."/WeaponData.lua")
    load(arg[1].."/RaidUpgrades.lua")
    assert(shop.raidBase[1401035]==40395 and not shop.raidBase[440395] and not shop.raidBase[1500123])
    for id in pairs(shop.catalog) do assert(shop.ep[id],"no static score for "..id) end
    assert(shop.realm=="Frostmourne" and #shop.marks==8)
    shop.begin("Warrior","Fury","T8",false)
    shop.indexProfile=nil
    assert(shop.price(1500123,false,"Echo of the Necropolis").amount==32)
    assert(shop.price(1500123,false,"Ascended Crest").amount==15)
    assert(shop.realmSockets[1500678]=="" and shop.realmSockets[1500003]=="mb")
    local back={slot_name="Back",46032,45461,45588,46320,45704,45138}
    assert(#shop.vendorSlot(back)==5 and shop.vendorSlot(back)[1]==46032)
    assert(shop.vendorSlot(back,"1500192")[1]==1500192)
    shop.add("Back",46032)
    local current=shop.summary()
    assert(math.abs(current[1].delta-68.72)<0.02)
    print("shopping: real Whitemane overlay OK")
end
-- Run real shopping UI callbacks with a small frame host.
local noop=function() end
local widgets={}
local methods={}
local function widget(_,_,parent)
    local f=setmetatable({shown=true,parent=parent,h=470,scripts={}}, {__index=function(_,k)
        if methods[k] then return methods[k] end
        if k:match("^[A-Z]") then return noop end
    end})
    widgets[#widgets+1]=f
    return f
end
function methods:GetParent() return self.parent end
function methods:SetScript(k,v) self.scripts[k]=v end
function methods:SetText(t) self.label=t end
function methods:GetText() return self.label end
function methods:IsShown() return self.shown end
function methods:IsVisible() return self.shown end
function methods:GetFrameLevel() return 20 end
function methods:GetHeight() return self.h end
function methods:GetFont() return "Font",self.height or 11,"" end
function methods:SetFont(_,height) self.height=height end
function methods:SetHeight(h) self.h=h end
function methods:SetWidth(w) self.w=w end
function methods:SetSize(w,h) self.w,self.h=w,h end
function methods:SetVertexColor(r,g,b) self.r,self.g,self.b=r,g,b end
function methods:SetTexCoord(a,b,c,d) self.coords={a,b,c,d} end
function methods:GetStringWidth() return self.label and #self.label*7 or 0 end
function methods:HookScript(k,v)
    local before=self.scripts[k]
    self.scripts[k]=function(...) if before then before(...) end;v(...) end
end
function methods:GetLeft() return 0 end
function methods:GetRight() return 600 end
function methods:GetWidth() return 1400 end
function methods:GetEffectiveScale() return 1 end
function methods:Show() self.shown=true end
function methods:Hide() self.shown=false end
function methods:CreateFontString() return widget(nil,nil,self) end
function methods:CreateTexture() return widget(nil,nil,self) end
function methods:click() self.scripts.OnClick(self,"LeftButton") end
host.CreateFrame=widget
host.UIParent=widget()
host.IsShiftKeyDown=function() return false end
host.IsControlKeyDown=host.IsShiftKeyDown
local parent,bottom,scroll=widget(),widget(),widget()
local function byLabel(label)
    for _,w in ipairs(widgets) do
        if w.label==label and w.scripts.OnClick then return w end
    end
    error("button not found: "..label)
end
local function refresh() shop.layout(bottom,scroll) end
shop.attach(parent,refresh)
host.BistooltipState.SetVendorFilterMode(true)
refresh()
assert(scroll.h==426)
byLabel("Vendor BIS"):click()
assert(shop.top)
shop.open:click()
host.GameTooltip=widget()
host.GameTooltip.SetHyperlink=function(self,link) self.link=link end
host.GameTooltip.SetText=function(self,label) self.label=label end
local function up(fn,key)
    for i=1,100 do
        local name,v=debug.getupvalue(fn,i)
        if name==key then return v end
    end
    error(key)
end
local panel=up(shop.refresh,"panel")
local function hoverItem(link,id)
    assert(link.item==id and link.pic.shown)
    link.scripts.OnEnter(link)
    assert(host.GameTooltip.link:find("item:"..id..":",1,true))
    link.scripts.OnLeave(link)
end
local settings={}
host.BistooltipAddon.db.global.shoppingUI=settings
assert(shop.epBand(-1)==1 and shop.epBand(0)==5 and shop.epBand(24.99)==2)
assert(shop.epBand(25)==3 and shop.epBand(74.99)==3 and shop.epBand(75)==4)
assert(panel.preview.shown and panel.meter.shown)
assert(panel.lines[1].status.shown and panel.lines[1].status.b==1)
assert(panel.money[1].tint.r==.92 or panel.money[1].tint.g==.74)
panel.lines[1].cost.scripts.OnEnter(panel.lines[1].cost)
assert(panel.lines[1].shopHover.shown)
panel.lines[1].cost.scripts.OnLeave(panel.lines[1].cost)
assert(not panel.lines[1].shopHover.shown)
local mainText=shop.trackFont(widget())
local wishText=shop.trackFont(widget(),"wishlistFont")
settings.wishlistFont=5
settings.mainFont=1
shop.settingsChanged()
shop.settingsChanged()
assert(mainText.height==12 and wishText.height==16 and panel.costTitle.height==16)
settings.mainFont,settings.wishlistFont=5,0
shop.settingsChanged()
assert(mainText.height==16 and wishText.height==11)
settings.mainFont,settings.wishlistFont=0,0
shop.settingsChanged()
assert(mainText.height==11 and wishText.height==11)
settings.metric="ep"
shop.refresh()
assert(panel.valueTitle.label=="EP")
settings.metric="role"
shop.refresh()
settings.graph=false
shop.refresh()
assert(not panel.meter.shown and not panel.lines[1].meter.shown)
settings.compare=false
shop.refresh()
assert(not panel.preview.shown)
settings.compare,settings.graph=true,true
shop.refresh()
local selection=assert(shop.active)
hoverItem(panel.compare,selection.id)
hoverItem(panel.reference,45138)
local row=widget()
local source=shop.realm=='Frostmourne' and {slot_name="Back",46032,46320} or slot
local current=shop.vendorSlot(source)
assert(current and current[1])
shop.renderRow(row,current,current[1],0)
row.shopList:click()
assert(shop.renderRow(row,current,current[1],0)==188)
row.catalog.lines[1].title:click()
assert(shop.db.pin[shop.key.."Back"]==current[1])
shop.resetRow(row)
assert(not row.shopBuy.shown and not row.shopList.shown and not row.catalog.shown)
local before=#widgets
for _=1,10 do
    shop.expanded="Back"
    shop.renderRow(row,current,current[1],0)
    shop.resetRow(row)
end
assert(#widgets==before,"row leaked catalog frames")
host.BistooltipState.SetVendorFilterMode(false)
refresh()
assert(not shop.top and scroll.h==426)
print("shopping UI: OK (height, navigation, catalog pooling, pin)")

host.LibStub=function() return {} end
host.BistooltipPools={}
host.BistooltipUI={}
host.wipe=function(t) for k in pairs(t) do t[k]=nil end end
host.GetSpellInfo=function() return "Enchant",nil,"Icon" end
host.GetItemInfo=function(id) return "Test "..id,nil,4,nil,nil,"Armor",nil,nil,nil,"Icon" end
addon("BislistUI")
local draw=up(host.BistooltipAddon.showMainFrame,"drawSpecData")
local render=up(draw,"CreateCustomSlotRow")
local cleanup=up(draw,"ClearCustomRows")
host.BistooltipState.SetVendorFilterMode(true)
shop.top=true
host.BisTooltip_ItemAcquisition[1]={offer(mark,10)}
host.BisTooltip_ItemAcquisition[7]={offer(mark,70)}
shop.pick={}
local one={slot_name="Back",vendor=true,offers={1,7},1,7}
shop.sockets[1]=""
shop.sockets[7]="ryb"
local first=render(one,0,1)
local oldCount=first._iconBtnIndex
local marker=first._iconButtons[1]
assert(marker.shopBadge.w==16 and marker.shopBadge.coords[3]>.75 and not marker.shopOutline)
local beforeBadge=marker.shopBadge.coords[3]
parent:Hide();parent:Show()
shop.resetIcon(marker)
shop.decorate(marker,one,1,1,false)
assert(marker.shopBadge.coords[3]==beforeBadge and not marker.shopOutline)
marker.scripts.OnEnter(marker)
assert(first.shopHover.shown)
marker.scripts.OnLeave(marker)
assert(not first.shopHover.shown)
settings.size,settings.marker,settings.outline,settings.color=13,"dot",0,{.5,.4,.3}
shop.resetIcon(marker)
shop.decorate(marker,one,1,1,false)
assert(marker.shopBadge.w==13 and marker.shopBadge.r==.5 and marker.shopBadge.coords[3]<.01)
assert(marker.shopBadge.coords[1]>.25)
settings.marker="off"
shop.resetIcon(marker)
shop.decorate(marker,one,1,1,false)
assert(not marker.shopBadge.shown)
settings.marker="cart"
local hit=first._iconButtons[1].priceHit
assert(hit.shown and hit.hint==mark)
hit.scripts.OnEnter(hit)
assert(host.GameTooltip.label==mark)
hit.scripts.OnLeave(hit)
cleanup()
shop.pick.Back=7
local second=render(one,0,1)
assert(second._iconButtons[4].shopBadge:IsShown() and not second._iconButtons[4]._border:IsShown())
assert(first==second and second._iconBtnIndex==oldCount+3, "gem icons did not follow selection")
assert(second.shopBuy.item==7 and second.shopList.shown)
cleanup()
shop.top=false
host.BistooltipState.SetVendorFilterMode(false)
local normal=render({slot_name="Back",1},0,1)
assert(not hit.shown, "pooled price tooltip was not reset")
assert(not normal.shopList.shown and not normal.shopBuy.shown and normal._iconBtnIndex==1)
local bis=widget()
assert(shop.bisCost(bis,{x=366,width=55},1,0) and bis.priceHit.hint==mark)
shop.resetRow(bis)
assert(not bis.priceHit.shown)
host.BisTooltip_ItemAcquisition[8]={offer(mark,1250)}
host.BistooltipState.SetVendorFilterMode(true)
shop.decorate(marker,one,8,8,false)
assert(marker.priceAmount.label=="1250" and marker.priceAmount.w==0)
host.BistooltipState.SetVendorFilterMode(false)
settings.enabled=false
shop.settingsChanged()
assert(not panel.shown and not shop.open.shown)
shop.resetRow(normal)
shop.renderRow(normal,one,1)
assert(not normal.shopBuy.shown)
settings.enabled=true
shop.settingsChanged()
assert(shop.open.shown)
print("shopping grid: OK (real renderer, selection, MAIN reuse)")

-- Inventory aliases are one-way and never leak into ranking, pricing or EP.
host.LibStub=function() return {NewAddon=function() return host.BistooltipAddon end} end
host.NUM_BAG_SLOTS=0
host.GetTime=function() return 0 end
host.GetContainerNumSlots=function() return 1 end
host.GetContainerItemID=function() return 40395 end
host.GetInventoryItemID=function(_,i) if i==16 then return 1401035 end end
shop.raidBase=shop.raidBase or {[1401035]=40395}
addon("Core")
host.BistooltipAddon:ScanEquipment()
local owned=host.BistooltipData.GetOwnedRow(40395)
assert(owned.bags==1 and owned.equipped==1 and owned.upgraded==1401035)
assert(host.BistooltipData.GetOwnedCount(40395)==2 and not host.BistooltipData.GetOwnedRow(1401035))
assert(not shop.score(1401035,"Priest/Holy"))
host.GetContainerItemID=function() return 1401035 end
host.GetInventoryItemID=function() return nil end
host.BistooltipAddon:ScanEquipment()
assert(host.BistooltipData.GetOwnedState(40395)=="bags")
local marked=render({slot_name="Weapon",40395},0,1)
assert(marked._iconButtons[1].upgrade.shown and marked._iconButtons[1]._border.shown)
cleanup()
host.GetContainerItemID=function() return 440395 end
host.BistooltipAddon:ScanEquipment()
assert(host.BistooltipData.GetOwnedCount(40395)==0)
local cleared=render({slot_name="Weapon",40395},0,1)
assert(not cleared._iconButtons[1].upgrade.shown and not cleared._iconButtons[1]._border.shown)
cleanup()
host.AtlasLoot_RebuffedUpgradeFamilies={
    [12345]={{12345,4,226,"A","B","Base - Epic (raid_stage_0)"},{98765,4,232,"A","B","Epic (raid_stage_1)"}},
    [12346]={{12346,4,226,"A","B","Base - Epic"},{98766,4,232,"A","B","Ascended II"}},
}
shop.refreshUpgradeFamilies()
assert(shop.raidBase[98765]==12345 and not shop.raidBase[98766])
print("raid ownership: OK (base, equipped, bag, alias removal, distinct variants)")

if shop.realm=="Frostmourne" then
    addon("Bistooltip_WoWSimsBP_final")
    host.Bistooltip_bislists=host.Bistooltip_wowsims_final
    shop.db.list={} -- isolated seven-item basket from the Holy priest report
    shop.begin("Priest","Holy","T8",false)
    shop.onlySpec=true
    for _,id in ipairs({45447,46068,46321,44002,44008,45840,40561}) do
        assert(shop.add(shop.catalog[id][1],id)=="added")
    end
    local items=shop.summary()
    assert(#items==7)
    for _,r in ipairs(items) do
        assert(r.delta and r.source=="BIS T8", "missing off-spec target for "..r.x.id)
    end
    host.BistooltipPlayerContext.GetPlayerClassSpecKeys=function() return "Priest","Holy" end
    host.GetInventoryItemLink=function(_,n) if n==10 then return "item:45927:0" end end
    local worn=shop.summary()
    for _,r in ipairs(worn) do
        if r.x.id==45840 then assert(r.source=="Equipped" and math.abs(r.delta-36.79)<.01) end
    end
    host.BistooltipPlayerContext.GetPlayerClassSpecKeys=function() return "Warrior","Fury" end
    local saved=shop.summary()
    for _,r in ipairs(saved) do
        if r.x.id==45840 then assert(r.source=="Saved set" and math.abs(r.delta-36.79)<.01) end
    end
    shop.db.refs["Priest/Holy/Hands"]=45927
    local compared=shop.summary()
    for _,r in ipairs(compared) do
        if r.x.id==45840 then
            assert(r.source=="Manual" and r.ref==45927 and math.abs(r.delta-36.79)<.01)
            print("Holy T8: Touch of the Occult vs Handwraps of Resonance",r.delta,r.approximate)
        end
    end
    local prior=shop.filters
    shop.toggleWalletFilter(mark)
    local filtered,all=shop.summary()
    assert(#filtered==3 and all[mark]==112 and all["Emblem of Ascension"]==101 and all.Valor==1650)
    assert(prior==shop.filters)
    shop.toggleWalletFilter(mark)
    print("Holy T8: seven wishlist items, reference and wallet OK")
end

-- The title badge follows the same scope as the wishlist, even when collapsed.
shop.begin("Priest","Discipline","T8",false)
shop.db.list={}
shop.onlySpec=true
shop.walletFilter=nil
shop.optimize=false
for i=1,6 do
    shop.db.list[i]={id=i,slot="Back",profile="Priest/Holy",phase="T8",currency=i==1 and "Crest" or mark}
end
panel:Hide()
refresh()
assert(tonumber(shop.open.label)==0,"empty Discipline basket shows Holy items")
shop.open:click()
assert(#panel.rows==0 and tonumber(shop.open.label)==0 and panel.clearFilters.shown)
panel.clearFilters:click()
assert(not panel.clearFilters.shown and not shop.onlySpec and not shop.walletFilter)
panel.scope:click()
assert(#panel.rows==0 and tonumber(shop.open.label)==0)
panel.scope:click()
assert(#panel.rows==6 and tonumber(shop.open.label)==6)
panel.walletButtons[1]:click()
assert(#panel.rows==5 and tonumber(shop.open.label)==5)
panel.lines[1].remove:click()
assert(#panel.rows==4 and tonumber(shop.open.label)==4)
panel.scope:click()
assert(#panel.rows==0 and tonumber(shop.open.label)==0)
panel.walletButtons[1]:click()
assert(tonumber(shop.open.label)==0 and #shop.db.list==5)
shop.begin("Priest","Holy","T8",false)
refresh()
assert(tonumber(shop.open.label)==5)
for _=1,5 do panel.lines[1].remove:click() end
assert(#shop.db.list==0 and tonumber(shop.open.label)==0 and panel.empty.shown and not panel.clearFilters.shown)
print("shopping badge: OK (role, wallet, removal, closed panel)")
