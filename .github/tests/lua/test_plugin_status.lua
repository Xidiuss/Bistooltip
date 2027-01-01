local BisTooltip
local function load(enabled)
    BisTooltip = {}
    local getInfo = function(id)
        return id, id, '', enabled[id], true
    end
    local env=setmetatable({BisTooltip=BisTooltip,GetAddOnInfo=getInfo},{__index=_G})
    setfenv(assert(loadfile('Bistooltip/PluginAPI.lua')),env)()
end
local wh = 'Bistooltip_Whitemane_Frostmourne'
local w5 = 'Bistooltip_WOTLK5_S2'
load({})
assert(type(BisTooltip.BeginServerPlugin) == 'function', 'server plugin lifecycle missing')
assert(BisTooltip:GetServerPluginStatus() == 'inactive')
load({[wh]=true})
assert(BisTooltip:BeginServerPlugin(wh))
assert(BisTooltip:GetServerPluginStatus() == 'pending', 'must not show green before completion')
BisTooltip:CompleteServerPlugin(wh)
local state, name = BisTooltip:GetServerPluginStatus()
assert(state == 'active' and name == 'Whitemane: Frostmourne')
assert(not BisTooltip:BeginServerPlugin(w5), 'second plugin must be blocked')
assert(BisTooltip:GetServerPluginStatus() == 'conflict')
for _,flags in ipairs({{[wh]=true,[w5]=true}, {[wh]=1,[w5]=1}}) do
    for _,order in ipairs({{wh,w5},{w5,wh}}) do
        load(flags)
        assert(not BisTooltip:BeginServerPlugin(order[1]))
        assert(not BisTooltip:BeginServerPlugin(order[2]))
        assert(BisTooltip:GetServerPluginStatus() == 'conflict')
    end
end
load({[wh]=false,[w5]=true})
assert(BisTooltip:BeginServerPlugin(w5))
BisTooltip:CompleteServerPlugin(w5)
assert(BisTooltip:GetServerPluginStatus() == 'active')
load({[wh]=0,[w5]=1})
assert(BisTooltip:BeginServerPlugin(w5), 'numeric disabled flag must not conflict')
print('server plugin status: PASS')
