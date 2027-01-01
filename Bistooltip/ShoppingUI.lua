local D,State=BistooltipData,BistooltipState
local S,L=D.Shopping,BistooltipConstants.L
local white="Interface\\Buttons\\WHITE8X8"
local green,gold,gray,red="|cff51e3c2","|cffffd761","|cffacaec0","|cffff896b"
local panel,bar,dialog,redraw
local function show(frame,on)
    if on then frame:Show() else frame:Hide() end
end

local function shade(f,r,g,b)
    local bg=f:CreateTexture(nil,"BACKGROUND")
    bg:SetAllPoints()
    bg:SetTexture(white)
    bg:SetVertexColor(r,g,b,1)
    f.fill=bg
end

local fallback={}
local function options()
    local db=BistooltipAddon and BistooltipAddon.db
    return db and db.global and db.global.shoppingUI or fallback
end
-- Only opt-in addon regions. Store the original size so opening OPTIONS never compounds it.
local fonts=setmetatable({}, {__mode="k"})
local function applyFont(label,base)
    local extra=options()[base.scope] or 0
    if base.applied~=extra then
        label:SetFont(base.path,base.height+extra,base.flags)
        base.applied=extra
    end
end
function S.trackFont(label,scope)
    if not label or not label.GetFont or fonts[label] then return label end
    local path,height,flags=label:GetFont()
    if path and height and height>0 then
        local base={scope=scope or "mainFont",path=path,height=height,flags=flags or "",applied=0}
        fonts[label]=base
        applyFont(label,base)
    end
    return label
end

local function frame(parent,x,y,w,h)
    local f=CreateFrame("Frame",nil,parent)
    f.fontScope=parent.fontScope
    f:SetPoint("TOPLEFT",parent,"TOPLEFT",x,-y)
    f:SetSize(w,h)
    shade(f,.07,.07,.095)
    return f
end

local function text(parent,x,y,w,size)
    local label=parent:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    label:SetPoint("TOPLEFT",parent,"TOPLEFT",x,-y)
    label:SetWidth(w)
    label:SetJustifyH("LEFT")
    if size then label:SetFont(BistooltipConstants.FONTS.DEFAULT,size,"") end
    return S.trackFont(label,parent.fontScope)
end

local function strip(f,x,y,w,h,r,g,b,a)
    local t=f:CreateTexture(nil,"BORDER")
    t:SetPoint("TOPLEFT",x,-y)
    t:SetSize(w,h)
    t:SetTexture(white)
    t:SetVertexColor(r,g,b,a or 1)
    return t
end

-- Keep the highlight on the row, including when a child button owns the mouse.
local function rowLight(row,on)
    if not row or not row.shopHover then return end
    show(row.shopHover,on)
    if row.shopChildren then
        for _,light in ipairs(row.shopChildren) do show(light,on) end
    end
end
local function enterRow(self) rowLight(self.shopRow,true) end
local function leaveRow(self) rowLight(self.shopRow,false) end
local function hoverTarget(f,row)
    f.shopRow=row
    if f.fill and not f.shopLight then
        f.shopLight=f:CreateTexture(nil,"OVERLAY")
        f.shopLight:SetTexture(.28,.65,.85,.13)
        f.shopLight:SetAllPoints()
        f.shopLight:Hide()
        row.shopChildren=row.shopChildren or {}
        table.insert(row.shopChildren,f.shopLight)
    end
    f:HookScript("OnEnter",enterRow)
    f:HookScript("OnLeave",leaveRow)
end
local function highlight(row)
    if not row.shopHover then
        row.shopHover=row:CreateTexture(nil,"BORDER",nil,2)
        row.shopHover:SetAllPoints()
        row.shopHover:SetTexture(.28,.65,.85,.13)
        row:EnableMouse(true)
        row.shopRow=row
    end
    rowLight(row,false)
    row:SetScript("OnEnter",enterRow)
    row:SetScript("OnLeave",leaveRow)
end

-- Fixed EP scale centered at zero. Numeric values remain readable above 100.
local bands={
    {1,.34,.28,"|cffff5747"},
    {1,.58,.18,"|cffff942e"},
    {1,.86,.27,"|cffffdb45"},
    {.32,.95,.54,"|cff52f28a"},
    {.65,.66,.72,gray},
}
function S.epBand(delta)
    if not delta or delta==0 then return 5 end
    if delta<0 then return 1 end
    if delta<25 then return 2 end
    if delta<75 then return 3 end
    return 4
end

local function meter(parent,x,y,w)
    local f=frame(parent,x,y,w,6)
    f.fill:SetVertexColor(.04,.04,.055,1)
    f.value=strip(f,0,1,1,4,1,1,1)
    local zero=strip(f,w/2,0,1,6,.86,.86,.9)
    zero:SetDrawLayer("ARTWORK")
    f.half=w/2
    return f
end

local function paintMeter(f,delta)
    if options().graph==false or not delta then f:Hide();return end
    f:Show()
    local color=bands[S.epBand(delta)]
    local fill=f.value
    show(fill,delta~=0)
    if delta==0 then return end
    fill:ClearAllPoints()
    fill:SetPoint(delta<0 and "RIGHT" or "LEFT",f,"CENTER",0,0)
    fill:SetWidth(math.max(1,f.half*math.min(1,math.abs(delta)/100)))
    fill:SetVertexColor(color[1],color[2],color[3],1)
end

local function badge(b,id,slot)
    local cfg=options()
    if cfg.enabled==false or cfg.marker=="off" or not S.price(id) then return end
    local size=cfg.size or 16
    local outline=cfg.outline or 3
    local col=cfg.marker=="dot" and 1 or 0
    if S.find(S.slotName(slot.slot_name),id) then col=col+2 end
    local color=cfg.color
    local a,bx=col/4+.002,(col+1)/4-.002
    local t=b.shopBadge
    t:SetSize(size,size)
    -- Fill and outline are one baked texture. UI hide/show cannot reverse their draw order.
    t:SetTexCoord(a,bx,outline/4+.002,(outline+1)/4-.002)
    if color then t:SetVertexColor(color[1],color[2],color[3],1)
    else t:SetVertexColor(1,.86,.37,1) end
    t:Show()

end

local function priceStatus(f,r,current,active,available)
    local state=f.status
    local code,label
    if active then code,label="selected",L("Selected")
    elseif current and r.x.profile~=current then code,label="other",L("Other spec")
    elseif r.have then code,label="owned",L("Owned")
    elseif available and r.cost then
        if available>=r.cost then code,label="ready",L("Affordable")
        else code,label="short",L("Missing marks") end
    end
    show(state,code)
    if code=="selected" then state:SetVertexColor(.28,.64,1,1)
    elseif code=="other" then state:SetVertexColor(.76,.44,1,1)
    elseif code=="ready" or code=="owned" then state:SetVertexColor(.21,.88,.47,1)
    elseif code=="short" then state:SetVertexColor(1,.82,.22,1) end
    f.cost.hint=(label and label.."\n" or "")..r.x.currency.."\n"..L("Cycle vendor price")
end
local function tooltip(self)
    GameTooltip:SetOwner(self,"ANCHOR_RIGHT")
    if self.item then
        BistooltipUtils.TooltipSetItemByID(GameTooltip,self.item)
        if self.hint then GameTooltip:AddLine(self.hint,.65,1,.9,true) end
    elseif self.hint then
        GameTooltip:SetText(self.hint,1,.85,.35,1,true)
    end
    GameTooltip:Show()
end

local function button(parent,x,y,w,h,label,click)
    local b=CreateFrame("Button",nil,parent)
    b:SetSize(w,h)
    b:SetPoint("TOPLEFT",parent,"TOPLEFT",x,-y)
    shade(b,.13,.13,.17)
    b:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight2")
    b:SetNormalFontObject("GameFontHighlightSmall")
    b:SetText(label)
    b.fontScope=parent.fontScope
    S.trackFont(b:GetFontString(),b.fontScope)
    b:SetScript("OnClick",click)
    b:SetScript("OnEnter",function(self)
        if self.item or self.hint then tooltip(self) end
    end)
    b:SetScript("OnLeave",function() GameTooltip:Hide() end)
    return b
end
local function toggle(b,on)
    b.fill:SetVertexColor(.12,on and .43 or .12,on and .37 or .16)
end

local atlas="Interface\\AddOns\\Bistooltip\\ShoppingIcons"
local function glyph(parent,index,size,anchor,x,y)
    local t=parent:CreateTexture(nil,"OVERLAY",nil,6)
    t:SetSize(size,size)
    t:SetPoint(anchor,x,y)
    t:SetTexture(atlas)
    t:SetTexCoord((index-1)/4+.004,index/4-.004,.015,.985)
    return t
end

local function mark(t,index)
    if S.markTexture then
        t:SetTexture(S.markTexture)
        t:SetTexCoord((index-1)/8,index/8,0,1)
    else
        t:SetTexture("Interface\\Icons\\"..S.marks[index][4])
    end
end

local function picture(t,id)
    local meta=S.catalog[id]
    local path=(GetItemIcon and GetItemIcon(id)) or (meta and meta[3]~="" and ("Interface\\Icons\\"..meta[3]))
    t:SetTexture(path or "Interface\\Icons\\INV_Misc_QuestionMark")
    t:SetTexCoord(.07,.93,.07,.93)
end

-- Real texture regions keep their dimensions even when the client scales fonts.
local function setPrice(parent,c,x,y,w,size)
    if not parent.priceIcon then
        local t=parent:CreateTexture(nil,"OVERLAY")
        t:SetSize(size,size)
        parent.priceIcon=t
        local hit=CreateFrame("Frame",nil,parent)
        hit:SetAllPoints(t)
        hit:EnableMouse(true)
        hit:SetScript("OnEnter",tooltip)
        hit:SetScript("OnLeave",function() GameTooltip:Hide() end)
        parent.priceHit=hit
        hoverTarget(hit,parent.shopRow or parent)
        local amount=text(parent,x,-y,w-size-1,w<50 and 10 or 11)
        amount:SetHeight(size)
        amount:SetJustifyH("RIGHT")
        parent.priceAmount=amount
    end
    parent.priceIcon:ClearAllPoints()
    parent.priceIcon:SetPoint("TOPLEFT",x+w-size,y)
    parent.priceAmount:ClearAllPoints()
    -- Keep the number right-aligned against the coin. An unconstrained
    -- FontString cannot replace its last digits with an ellipsis.
    parent.priceAmount:SetPoint("RIGHT",parent.priceIcon,"LEFT",-1,0)
    parent.priceIcon:Hide()
    parent.priceHit:Hide()
    parent.priceAmount:Hide()
    if not c then return end
    for i,m in ipairs(S.marks) do
        if c.currency==m[1] then
            mark(parent.priceIcon,i)
            parent.priceIcon:Show()
            parent.priceHit.hint=m[1]
            parent.priceHit:Show()
            local amount=parent.priceAmount
            local digits=tostring(c.amount)
            local space=w-size-1
            local font=BistooltipConstants.FONTS.DEFAULT
            local px=(w<50 and (#digits>=4 and 9 or 10) or 11)+(options().mainFont or 0)
            amount:SetWidth(0)
            amount:SetFont(font,px,"")
            amount:SetText(digits..(w<50 and "" or "x"))
            if (amount:GetStringWidth() or 0)>space then
                amount:SetText(digits)
                while px>8 and (amount:GetStringWidth() or 0)>space do
                    px=px-1
                    amount:SetFont(font,px,"")
                end
            end
            parent.priceAmount:Show()
            return true
        end
    end
end

function S.bisCost(row,col,id,offset)
    local c=S.price(id,true)
    if not c then return end
    local y=offset-row:GetHeight()/2+9
    return setPrice(row,c,col.x,y,col.width,18)
end

local function points(r)
    if not r.value then return "" end
    local value=r.value
    local sign=bands[S.epBand(r.scale)][4]
    local number=value==0 and "0" or string.format("%+.1f",value):gsub("%.0$","")
    if math.abs(value)>=100 then number=string.format("%+.0f",value) end
    if value~=0 and math.abs(value)<.05 then number=string.format("%+.2f",value) end
    return sign..number..(r.basis and "~" or (r.approximate and "*" or "")).."|r"
end

local function price(c)
    if not c then return "—" end
    for _,m in ipairs(S.marks) do
        if c.currency==m[1] then return c.amount.." "..m[2] end
    end
    return c.amount.." "..c.currency
end

local function selectPage()
    panel.findActive=true
    S.refresh()
end

local function comparisonItem(parent,x)
    local link=button(parent,x,4,216,40,"",function(self)
        if not self.item then return end
        local _,itemLink=GetItemInfo(self.item)
        if itemLink and IsShiftKeyDown() then
            ChatEdit_InsertLink(itemLink)
        elseif itemLink and IsControlKeyDown() then
            DressUpItemLink(itemLink)
        elseif SetItemRef then
            SetItemRef("item:"..self.item,itemLink or S.name(self.item),"LeftButton")
        end
    end)
    link.pic=link:CreateTexture(nil,"ARTWORK")
    link.pic:SetSize(34,34)
    link.pic:SetPoint("LEFT",3,0)
    link.caption=text(link,42,3,171,10)
    link.caption:SetHeight(17)
    link.name=text(link,42,19,171,11)
    link.name:SetHeight(20)
    if link.name.SetWordWrap then link.name:SetWordWrap(false) end
    return link
end

local function setComparisonItem(link,id,source)
    link.item=id
    link.caption:SetText(gray..L(source).."|r")
    link.name:SetText(id and "|cffd4a0ff"..S.name(id).."|r" or "")
    show(link.pic,id)
    if id then picture(link.pic,id) end
    link:EnableMouse(id~=nil)
end

local function updateComparison(r)
    local x=r.x
    setComparisonItem(panel.compare,x.id,"Wishlist")
    setComparisonItem(panel.reference,r.ref,r.source)
    panel.change:SetText(points(r)..(r.value and " "..r.unit or ""))
    local a,b=S.previewStats(x.id),S.previewStats(r.ref)
    if not r.ref and r.source=="Empty slot" then b={} end
    local plus,minus={},{}
    if a and b then
        for i,k in ipairs(S.fields) do
            local diff=(a[i] or 0)-(b[i] or 0)
            if diff~=0 then
                local group=diff>0 and plus or minus
                group[#group+1]=string.format("%+d %s",diff,k:upper())
            end
        end
    end
    panel.plus:SetText(green..table.concat(plus,"   ").."|r")
    panel.minus:SetText(red..table.concat(minus,"   ").."|r")
    panel.note:SetText(gray..(r.basis or (r.approximate and L("* Static stats only") or
        (r.delta and L("Estimated EP, 32 rating below caps") or L("Right-click a reference item in MAIN")))).."|r")
end

local function moveEntry(b)
    local n=b.n
    local other=panel.rows[n+b.step]
    if not other or S.optimize then return end
    local a,c=panel.rows[n].index,other.index
    local list=S.db.list
    list[a],list[c]=list[c],list[a]
    S.refresh()
end

local function line(parent,n)
    local f=frame(parent,7,66+(n-1)*43,476,42)
    local base=n%2==0 and .102 or .072
    f.fill:SetVertexColor(base,base,base+.02,1)
    highlight(f)
    f.up=button(f,0,1,18,19,"+",moveEntry)
    f.down=button(f,0,22,18,19,"-",moveEntry)
    f.up.step,f.down.step=-1,1
    f.up.hint,f.down.hint=L("Move up"),L("Move down")
    f.pos=text(f,2,14,22)
    f.item=button(f,22,2,240,39,"",function(self)
        S.active=self.entry
        S.refresh()
    end)
    f.item.pic=f.item:CreateTexture(nil,"ARTWORK")
    f.item.pic:SetSize(37,37)
    f.item.pic:SetPoint("LEFT",1,0)
    f.item.title=text(f.item,42,3,194)
    f.item.title:SetHeight(18)
    f.item.info=text(f.item,42,20,196)
    f.item.info:SetHeight(18)
    f.cost=button(f,265,3,109,37,"",function(self)
        S.nextPrice(self.entry)
        S.refresh()
    end)
    f.cost.hint=L("Cycle vendor price")
    f.status=strip(f.cost,0,1,3,35,1,1,1)
    f.points=text(f,378,9,65)
    f.meter=meter(f,382,28,58)
    f.points:SetJustifyH("CENTER")
    f.remove=button(f,446,8,24,24,"x",function(self)
        table.remove(S.db.list,self.index)
        redraw()
    end)
    for _,child in ipairs({f.item,f.cost,f.up,f.down,f.remove}) do hoverTarget(child,f) end
    return f
end

local function ledger()
    local marks=S.marks
    local y=533
    panel.budget=text(panel,12,y+4,470)
    panel.budget:SetText(gold..L("Character budget").."|r")
    for j,key in ipairs({"Cart","Owned","Net balance"}) do
        text(panel,10,y+65+22*j,73,10):SetText(L(key))
    end
    strip(panel,6,y-2,478,21,.14,.14,.17)
    strip(panel,6,y+122,478,1,.34,.34,.38)
    panel.money={}
    panel.walletButtons={}
    for i,m in ipairs(marks) do
        local x=80+(i-1)*50
        strip(panel,x-2,y+22,1,126,.23,.23,.27)
        local f=button(panel,x,y+22,48,38,"",function()
            S.toggleWalletFilter(m[1])
            panel.page=1
            S.refresh()
        end)
        panel.walletButtons[i]=f
        f.hint=m[1]
        local t=f:CreateTexture(nil,"ARTWORK")
        t:SetSize(34,34)
        t:SetPoint("CENTER")
        t:SetTexture(S.markTexture or "Interface\\Icons\\"..m[4])
        if S.markTexture then t:SetTexCoord((i-1)/8,i/8,0,1) end
        local label=text(panel,x,y+63,48,10)
        label:SetJustifyH("CENTER")
        label:SetText(m[2]:gsub("ASC ","ASC"))
        local cells={tint=strip(panel,x,y+124,48,21,0,0,0,0)}
        for j=1,3 do
            cells[j]=text(panel,x,y+65+22*j,48)
            cells[j]:SetJustifyH("CENTER")
        end
        panel.money[i]=cells
    end
end

local function updateBadge(count)
    S.open:SetText("       "..count)
    S.open.hint=L("Wishlist").."  "..count
    if count<#S.db.list then
        S.open.hint=S.open.hint.."\n"..L("All specs").." · "..L("All currencies").."  "..#S.db.list
    end
end

function S.refresh()
    if not panel or not S.db or options().enabled==false then return end
    if not panel:IsShown() then
        updateBadge(S.visibleCount())
        return
    end
    local rows,totals,current=S.summary()
    updateBadge(#rows)
    local counts=S.wallet()
    local epOnly=options().metric=="ep"
    local unit
    for _,r in ipairs(rows) do
        S.preview(r,epOnly)
        r.scale=r.value and r.value/(r.unit=="EHP" and 10 or 1)
        if not unit then unit=r.unit elseif unit~=r.unit then unit="mixed" end
    end
    unit=unit or (epOnly and "EP" or S.unitFor(S.profile))
    panel.valueTitle:SetText(unit=="mixed" and "+/-" or unit)
    local missing,spent={},{}
    local active
    panel.rows=rows
    for i,r in ipairs(rows) do
        local m=r.x.currency
        if r.x==S.active then active=i end
        if r.ratio and r.ratio>0 then
            spent[m]=(spent[m] or 0)+r.cost
            if counts[m] then missing[i]=math.max(0,spent[m]-counts[m]) end
        end
    end
    active=active or (#rows>0 and 1)
    local count=options().compare==false and 10 or 8
    local pages=math.max(1,math.ceil(#rows/count))
    if active and panel.findActive then panel.page=math.ceil(active/count) end
    panel.findActive=false
    panel.page=math.min(pages,math.max(1,panel.page))
    if active and math.ceil(active/count)~=panel.page then active=(panel.page-1)*count+1 end
    panel.pageLabel:SetText(panel.page.." / "..pages)
    panel.scope:SetText(S.onlySpec and L(S.spec) or L("All specs"))
    panel.sort:SetText((S.optimize and green.."* |r" or "")..L("Optimize purchases"))
    toggle(panel.sort,S.optimize)
    local filter=""
    for _,m in ipairs(S.marks) do
        if S.walletFilter==m[1] then filter=" · "..m[2] end
    end
    panel.title:SetText(gold..L("Wishlist").." ("..#rows..")"..filter.."|r")
    for n,f in ipairs(panel.lines) do
        local idx=(panel.page-1)*count+n
        local r=rows[idx]
        show(f,r and n<=count)
        if r and n<=count then
            local x=r.x
            f.up.n,f.down.n=idx,idx
            show(f.up,not S.optimize)
            show(f.down,not S.optimize)
            f.pos:SetText(S.optimize and tostring(idx) or "")
            f.item.item,f.item.entry=x.id,x
            f.item.hint=L(r.source).."  "..(r.ref and S.name(r.ref) or "")
            if r.basis then f.item.hint=f.item.hint.."\n~"..r.unit.." · "..r.basis.."\n"..L(r.unit=="EHP" and "Physical EHP vs level 83" or "Single-action estimate, not a full fight") end
            picture(f.item.pic,x.id)
            f.item.title:SetText("|cffd4a0ff"..S.name(x.id).."|r")
            local badge=r.source=="Equipped" and "" or (" · "..L(r.source))
            f.item.info:SetText(gray..L(x.slot).." · "..x.phase..badge.."|r")
            if not S.onlySpec then f.item.info:SetText(gray..x.profile.." · "..x.slot.."|r") end
            local selected=idx==active
            f.item.fill:SetVertexColor(.12,selected and .23 or .12,selected and .32 or .16,1)
            rowLight(f,false)
            f.cost.entry=x
            local label=price(S.price(x.id,false,x.currency))
            if r.have then label=green..L("Owned").."|r"
            elseif S.optimize and S.onlySpec and missing[idx] then
                label=label.."\n"..(missing[idx]==0 and green.."OK" or red.."-"..missing[idx]).."|r"
            end
            f.cost:SetText(label)
            local available=counts[x.currency]
            if S.optimize and S.onlySpec and missing[idx] then available=r.cost-missing[idx] end
            priceStatus(f,r,current,selected,available)
            f.points:ClearAllPoints()
            f.points:SetPoint("TOPLEFT",378,options().graph==false and -13 or -7)
            f.points:SetText(points(r))
            if unit=="mixed" then
                f.item.info:SetText(gray..x.profile.." · "..r.unit.."|r")
            end
            paintMeter(f.meter,r.scale)
            f.remove.index=r.index
        end
    end
    local compare=active and options().compare~=false
    show(panel.preview,compare)
    show(panel.empty,not active and #S.db.list==0)
    show(panel.clearFilters,not active and #S.db.list>0)
    if not active and #S.db.list>0 then
        panel.clearFilters:SetText(L("Show all purchases").." ("..#S.db.list..")")
    end
    if active then S.active=rows[active].x end
    if compare then
        updateComparison(rows[active])
        paintMeter(panel.meter,rows[active].scale)
    end
    local unmatched={}
    for currency,total in pairs(totals) do unmatched[currency]=total end
    for i,m in ipairs(S.marks) do
        local owned,need=counts[m[1]],totals[m[1]] or 0
        toggle(panel.walletButtons[i],S.walletFilter==m[1])
        local cells=panel.money[i]
        cells[1]:SetText((m[3] or need>0) and tostring(need) or "—")
        cells[2]:SetText(owned and tostring(owned) or "—")
        if not owned or owned==need then cells.tint:SetVertexColor(0,0,0,0)
        elseif owned>need then cells.tint:SetVertexColor(.12,.74,.38,.16)
        else cells.tint:SetVertexColor(.92,.24,.20,.2) end
        cells[3]:SetText(owned and (owned>=need and green or red)..string.format("%+d|r",owned-need) or "—")
        unmatched[m[1]]=nil
    end
    local extra={}
    for k,v in pairs(unmatched) do extra[#extra+1]=v.." "..k end
    panel.extra:SetText(table.concat(extra,", "))
end

local function page(step)
    panel.page=panel.page+step
    S.refresh()
end
local function openPanel()
    local parent=panel:GetParent()
    panel:ClearAllPoints()
    local right=parent:GetRight()
    if right and (right+505)*parent:GetEffectiveScale()<=UIParent:GetWidth()*UIParent:GetEffectiveScale() then
        panel:SetPoint("TOPLEFT",parent,"TOPRIGHT",8,0)
    elseif (parent:GetLeft() or 0)>500 then
        panel:SetPoint("TOPRIGHT",parent,"TOPLEFT",-8,0)
    else
        panel:SetPoint("TOPLEFT",parent,"TOPRIGHT",8,0)
    end
    panel:Show()
    toggle(S.open,true)
    selectPage()
end


local function createPanel(parent)
    panel=frame(parent,608,0,490,700)
    panel.fontScope="wishlistFont"
    panel:SetClampedToScreen(true)
    panel:SetFrameLevel(parent:GetFrameLevel()+16)
    panel:SetMovable(true)
    panel:EnableMouse(true)
    panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart",panel.StartMoving)
    panel:SetScript("OnDragStop",panel.StopMovingOrSizing)
    panel:EnableMouseWheel(true)
    panel:SetScript("OnMouseWheel",function(_,d) page(-d) end)
    panel:Hide()
    panel:SetScript("OnShow",function() toggle(S.open,true) end)
    panel:SetScript("OnHide",function() toggle(S.open,false) end)
    panel.page=1
    strip(panel,5,4,480,26,.14,.14,.17)
    strip(panel,6,61,478,1,.23,.23,.27)
    panel.title=text(panel,10,9,180,12)
    panel.scope=button(panel,196,4,126,24,"",function()
        S.onlySpec=not S.onlySpec
        panel.page=1
        S.refresh()
    end)
    S.onlySpec=true
    button(panel,331,4,24,24,"<",function() page(-1) end)
    panel.pageLabel=text(panel,362,10,64)
    button(panel,424,4,24,24,">",function() page(1) end)
    button(panel,458,4,24,24,"x",function() panel:Hide() end)
    panel.sort=button(panel,8,34,210,25,"",function()
        S.optimize=not S.optimize
        panel.page=1
        S.refresh()
    end)
    panel.sort.hint=L("Toggle EP per mark. Manual order is preserved.")
    panel.costTitle=text(panel,272,41,109)
    panel.costTitle:SetJustifyH("CENTER")
    panel.costTitle:SetText(L("COST"))
    panel.valueTitle=text(panel,385,41,65)
    panel.valueTitle:SetJustifyH("CENTER")
    panel.clearFilters=button(panel,95,118,300,30,"",function()
        S.onlySpec=false
        S.walletFilter=nil
        panel.page=1
        S.refresh()
    end)
    panel.empty=text(panel,26,125,430)
    panel.empty:SetText(L("Select an item, then click the cart."))
    panel.lines={}
    for i=1,10 do panel.lines[i]=line(panel,i) end
    local preview=frame(panel,7,414,476,116)
    preview.fill:SetVertexColor(.09,.11,.14,1)
    panel.compare=comparisonItem(preview,5)
    panel.reference=comparisonItem(preview,255)
    local vs=text(preview,221,17,34,11)
    vs:SetJustifyH("CENTER")
    vs:SetText(gold.."vs|r")
    panel.plus=text(preview,7,49,462,11)
    panel.minus=text(preview,7,69,462,11)
    panel.note=text(preview,7,91,273,10)
    panel.meter=meter(preview,283,97,82)
    panel.change=text(preview,361,91,108,12)
    panel.preview=preview
    for _,field in ipairs({panel.change,panel.plus,panel.minus,panel.note}) do field:SetHeight(18) end
    panel.change:SetJustifyH("RIGHT")
    ledger()
    panel.extra=text(panel,9,686,470)
    panel:SetScript("OnEvent",function() if panel:IsVisible() then S.refresh() end end)
    panel:RegisterEvent("CURRENCY_DISPLAY_UPDATE")
    panel:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
end

local function confirm(action)
    local p=dialog.pending
    dialog:Hide()
    dialog.pending=nil
    if not action or not p or S.context~=p.context or not S.price(p.id,true) then return end
    if action=="replace" and p.replace then
        local list=S.db.list
        for i,x in ipairs(list) do
            if x==p.replace then table.remove(list,i);break end
        end
    end
    S.add(p.slot,p.id,"keep")
    if p.pin then S.pin(p.slot,p.id) end
    S.walletFilter=nil
    openPanel()
    redraw()
end

local function ask(slot,id,pin)
    if options().enabled==false then return end
    local status=S.add(slot,id)
    if status=="conflict" then
        local p={slot=slot,id=id,pin=pin,context=S.context,choices={},index=1}
        for _,x in ipairs(S.db.list) do
            if x.profile==S.profile and x.slot==slot then p.choices[#p.choices+1]=x end
        end
        p.replace=p.choices[1]
        dialog.pending=p
        dialog.title:SetText(gold..S.profile.." · "..slot.."|r\n"..S.name(id).."\n"..L("This slot is already planned. Both items count toward cost."))
        dialog.old:SetText(S.name(p.replace.id)..(#p.choices>1 and "  >" or ""))
        dialog:Show()
        return
    end
    if pin then S.pin(slot,id) end
    S.walletFilter=nil
    openPanel()
    redraw()
end

local function createDialog(parent)
    dialog=frame(parent,88,215,424,166)
    dialog:SetFrameLevel(parent:GetFrameLevel()+50)
    dialog:EnableMouse(true)
    parent:HookScript("OnHide",function() dialog:Hide() end)
    dialog:Hide()
    dialog.title=text(dialog,12,10,398)
    dialog.old=button(dialog,12,77,400,29,"",function(self)
        local p=dialog.pending
        p.index=p.index%#p.choices+1
        p.replace=p.choices[p.index]
        self:SetText(S.name(p.replace.id).."  >")
    end)
    button(dialog,12,120,128,30,L("Replace"),function() confirm("replace") end)
    button(dialog,148,120,128,30,L("Keep both"),function() confirm("keep") end)
    button(dialog,284,120,128,30,CANCEL or "Cancel",function() confirm() end)
end

local function pin(b)
    S.pin(b.slot,b.item)
    redraw()
end
local function purchase(b)
    ask(b.slot,b.item,b.pin)
end

local function populate(f)
    local list={}
    local s=f.slot
    local q=S.search:lower()
    for _,id in ipairs(s.offers) do
        if S.matches(id,q) then list[#list+1]=id end
    end
    local stat=S.sort
    if stat then
        table.sort(list,function(a,b)
            local va=(S.previewStats(a) or {})[stat] or 0
            local vb=(S.previewStats(b) or {})[stat] or 0
            if va~=vb then return va>vb end
            return a<b
        end)
    end
    local pages=math.max(1,math.ceil(#list/4))
    S.page=math.min(pages,math.max(1,S.page))
    f.count:SetText(S.page.."/"..pages.." ("..#list..")")
    f.sort:SetText(stat and S.fields[stat]:upper() or L("Rank"))
    for j,lineUI in ipairs(f.lines) do
        local id=list[(S.page-1)*4+j]
        show(lineUI,id)
        if id then
            local x=S.catalog[id]
            picture(lineUI.pic,id)
            lineUI.name:SetText("|cffd6a5ff"..S.name(id).."|r")
            lineUI.level:SetText(gray..(x and x[4] or "").."|r")
            lineUI.stat:SetText(stat and green..((S.previewStats(id) or {})[stat] or 0).." "..S.fields[stat]:upper().."|r" or "")
            lineUI.title.item,lineUI.buy.item=id,id
            show(lineUI.buy,options().enabled~=false)
            lineUI.title.slot,lineUI.buy.slot=s.slot_name,s.slot_name
            local cost=S.price(id,true)
            lineUI.fallback:SetText(setPrice(lineUI,cost,424,-7,68,18) and "" or price(cost))
            toggle(lineUI.buy,S.find(s.slot_name,id)~=nil)
        end
    end
end

local function createCatalog(parent)
    local f=frame(parent,0,0,558,184)
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT",parent,"BOTTOMLEFT",0,0)
    f:SetFrameLevel(parent:GetFrameLevel()+5)
    f.fill:SetVertexColor(.06,.095,.115,1)
    local box=frame(f,7,6,256,26)
    local search=CreateFrame("EditBox",nil,box)
    search:SetAutoFocus(false)
    search:SetSize(244,24)
    search:SetPoint("TOPLEFT",6,-1)
    search:SetFrameLevel(box:GetFrameLevel()+1)
    local hint=text(search,2,5,220)
    hint:SetText(gray..L("Search...").."|r")
    f.hint=hint
    search:SetScript("OnEditFocusGained",function() hint:Hide() end)
    search:SetScript("OnEditFocusLost",function(self) show(hint,self:GetText()=="") end)
    search:SetFontObject("GameFontHighlightSmall")
    search:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
    search:SetScript("OnTextChanged",function(self,user)
        show(hint,self:GetText()=="")
        if not user then return end
        S.search,S.page=self:GetText(),1
        populate(f)
    end)
    f.search=search
    f.sort=button(f,271,6,101,26,"",function()
        local nextKey={[10]=9,[9]=12,[12]=8,[8]=6,[6]=3}
        if S.sort then S.sort=nextKey[S.sort] elseif S.fields then S.sort=10 end
        S.page=1
        populate(f)
    end)
    f.sort.hint=L("Rank").." / Haste / Hit / ArP / Crit / SP / STA"
    button(f,382,6,26,26,"<",function() S.page=S.page-1;populate(f) end)
    f.count=text(f,415,13,80)
    button(f,493,6,26,26,">",function() S.page=S.page+1;populate(f) end)
    button(f,525,6,26,26,"x",function() S.expanded=nil;redraw() end)
    f.lines={}
    for i=1,4 do
        local row=frame(f,5,38+(i-1)*36,548,34)
        row.title=button(row,0,0,416,34,"",pin)
        row.title.fill:SetVertexColor(.1,.11,.14,1)
        row.title.hint=L("Pin as Your choice")
        row.pic=row.title:CreateTexture(nil,"ARTWORK")
        row.pic:SetSize(30,30)
        row.pic:SetPoint("LEFT",3,0)
        row.name=text(row.title,41,9,239)
        row.name:SetHeight(19)
        row.level=text(row.title,288,10,40)
        row.stat=text(row.title,329,10,86)
        row.fallback=text(row,416,10,82)
        row.buy=button(row,504,1,39,32,"",purchase)
        glyph(row.buy,1,25,"CENTER",0,0)
        row.buy.pin=true
        highlight(row)
        hoverTarget(row.title,row)
        hoverTarget(row.buy,row)
        f.lines[i]=row
    end
    return f
end

function S.resetRow(row)
    rowLight(row,false)
    if row.priceIcon then row.priceIcon:Hide();row.priceHit:Hide();row.priceAmount:Hide() end
    if row.shopBuy then row.shopBuy:Hide() end
    if row.shopList then row.shopList:Hide() end
    if row.catalog then row.catalog:Hide() end
end

function S.renderRow(row,slot,selected)
    local name=S.slotName(slot.slot_name)
    highlight(row)
    for i=1,row._iconBtnIndex or 0 do
        local btn=row._iconButtons[i]
        hoverTarget(btn,row)
        if btn.priceHit then btn.priceHit.shopRow=row end
    end
    if selected and options().enabled~=false then
        if not row.shopBuy then
            row.shopBuy=button(row,0,0,46,36,"",purchase)
            glyph(row.shopBuy,1,30,"CENTER",0,0)
            hoverTarget(row.shopBuy,row)
        end
        local b=row.shopBuy
        b:ClearAllPoints()
        b:SetPoint("LEFT",row,"LEFT",496,0)
        b.item,b.slot=selected,name
        local offer=S.price(selected,true)
        b.hint=offer.amount.." "..offer.currency.." · "..L("Wishlist")
        toggle(b,S.find(name,selected)~=nil)
        b:Show()
    end
    if not slot.vendor then return 0 end
    if not row.shopList then
        row.shopList=button(row,410,0,42,34,"",function(self)
            if S.expanded==self.slot then S.expanded=nil else S.expanded=self.slot end
            S.page,S.search,S.sort=1,"",nil
            redraw()
        end)
        glyph(row.shopList,3,22,"CENTER",0,0)
        hoverTarget(row.shopList,row)
        row.shopList.hint=L("All offers")
    end
    local list=row.shopList
    list:ClearAllPoints()
    list:SetPoint("LEFT",row,"LEFT",414,0)
    list.slot=name
    list:Show()
    toggle(list,S.expanded==name)
    if S.expanded~=name then return 0 end
    if not row.catalog then row.catalog=createCatalog(row) end
    local f=row.catalog
    f.slot=slot
    if f.search:GetText()~=S.search then f.search:SetText(S.search) end
    show(f.hint,S.search=="")
    populate(f)
    f:Show()
    return 188
end

function S.resetIcon(b)
    if not b.shopBadge then return end
    b.shopBadge:Hide()
    b.shopPin:Hide()
    b.upgrade:Hide()
    b.indicator:Hide()
    if b.priceIcon then b.priceIcon:Hide(); b.priceHit:Hide(); b.priceAmount:Hide() end
end

function S.decorate(b,slot,id,selected,bis)
    if not b.shopBadge then
        local path="Interface\\AddOns\\Bistooltip\\ShoppingBadges"
        b.shopBadge=b:CreateTexture(nil,"OVERLAY",nil,6)
        b.shopBadge:SetTexture(path)
        b.shopBadge:SetPoint("BOTTOMRIGHT",2,-2)
        b.shopBadge:Hide()
        b.shopPin=text(b,0,0,16)
        b.shopPin:SetText(gold.."*|r")
        b.upgrade=glyph(b,2,18,"TOPLEFT",0,0)
        b.indicator=b:CreateTexture(nil,"OVERLAY")
        b.indicator:SetSize(36,2)
        b.indicator:SetPoint("BOTTOM",0,0)
        b.indicator:SetTexture(.15,1,.85,1)
    end
    local owned=D.GetOwnedRow(id)
    show(b.upgrade,owned and owned.upgraded)
    local cost=S.price(id,true)
    badge(b,id,slot)
    show(b.shopPin,slot.vendor and S.db.pin[S.key..slot.slot_name]==id)
    if slot.vendor and S.swap and S.swap.slot==slot.slot_name and S.swap.id==id then
        b._selGlow:SetVertexColor(1,.24,.1,1)
        b._selGlow:Show()
    end
    local grid=State.Get("vendorFilterMode") and not bis
    show(b.indicator,grid and selected==id)
    if grid and cost then
        setPrice(b,cost,-2,-42,44,cost.amount>=1000 and 16 or 18)
    elseif grid then
        b._tex:SetVertexColor(.36,.36,.36,1)
    end
end

function S.click(mouse,slot,index,id)
    if IsShiftKeyDown() or IsControlKeyDown() then return false end
    local name=S.slotName(slot.slot_name)
    if mouse=="RightButton" then
        if options().enabled==false or options().compare==false then return false end
        if not State.Get("vendorFilterMode") and not (panel and panel:IsShown()) then return false end
        local k=S.profile.."/"..name
        if S.db.refs[k]==id then S.db.refs[k]=nil else S.db.refs[k]=id end
        S.refresh()
        return true
    end
    if mouse~="LeftButton" then return false end
    if slot.vendor and State.Get("customizeMode") then
        S.swapTop(slot,index)
    elseif State.Get("vendorFilterMode") and not State.Get("customizeMode") and S.price(id,true) then
        S.pick[name]=id
    else return false end
    redraw()
    return true
end

local function markClick(self)
    local name=self.currency
    S.filters[name]=not S.filters[name] or nil
    S.resetView()
    redraw()
end

function S.attach(parent,draw)
    redraw=draw
    if panel then return end
    createPanel(parent)
    createDialog(parent)
    local open=button(parent,491,6,69,24,"",function()
        if panel:IsShown() then panel:Hide(); toggle(S.open,false) else openPanel() end
    end)
    if parent._titleBar then
        open:ClearAllPoints()
        open:SetPoint("RIGHT",parent._titleBar,"RIGHT",-34,0)
    end
    glyph(open,1,22,"LEFT",4,0)
    open:SetFrameLevel(parent:GetFrameLevel()+10)
    open.hint=L("Wishlist")
    S.open=open
    show(open,options().enabled~=false)
    bar=frame(parent,0,0,584,32)
    bar:ClearAllPoints()
    bar:SetPoint("BOTTOMLEFT",parent,"BOTTOMLEFT",8,34)
    bar:SetFrameLevel(parent:GetFrameLevel()+6)
    bar:Hide()
    bar.filters={}
    local x=0
    for i,m in ipairs(S.marks) do
        if m[3] then
            local b=button(bar,x,0,77,31,"",markClick)
            local t=b:CreateTexture(nil,"ARTWORK")
            t:SetSize(29,29)
            t:SetPoint("CENTER")
            mark(t,i)
            b.currency,b.hint=m[1],m[1]
            bar.filters[#bar.filters+1]=b
            x=x+79
        end
    end
    bar.best=button(bar,476,0,106,31,"Vendor BIS",function()
        S.top=not S.top
        S.resetView()
        if State.Get("bisChecklistMode") then State.SetCustomizeMode(false) end
        redraw()
    end)
end

function S.layout(bottom,scroll)
    if not bar or not scroll then return end
    local on=State.Get("vendorFilterMode")
    if not on then S.top=false end
    if not scroll.baseHeight then scroll.baseHeight=scroll:GetHeight() end
    scroll:SetHeight(scroll.baseHeight-44)
    show(bar,on)
    toggle(bar.best,S.top)
    for _,b in ipairs(bar.filters) do toggle(b,S.filters[b.currency]) end
    show(S.open,options().enabled~=false)
    toggle(S.open,panel:IsShown())
    if bottom._vendor and bottom._vendor._isActive~=on then bottom._vendor:SetActive(on) end
    if dialog:IsShown() and (not dialog.pending or dialog.pending.context~=S.context) then dialog:Hide() end
    S.refresh()
end

function S.settingsChanged()
    for label,base in pairs(fonts) do applyFont(label,base) end
    if not panel then return end
    if options().enabled==false then
        panel:Hide()
        dialog:Hide()
    end
    show(S.open,options().enabled~=false)
    if S.db then redraw() end
end

function S.onInventory()
    if options().enabled~=false then S.rememberGear() end
    if panel and panel:GetParent():IsVisible() then
        if State.Get("vendorFilterMode") then redraw() else S.refresh() end
    end
end
