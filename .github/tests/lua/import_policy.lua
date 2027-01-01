-- From this worktree: lua5.1 .github/tests/lua/import_policy.lua <core-worktree>
local core=assert(arg[1],"core worktree path required")
local say=print
local printed,loaded={},{ }
print=function(message) printed[#printed+1]=tostring(message) end
DEFAULT_CHAT_FRAME={AddMessage=function(_,message) loaded[#loaded+1]=message end}
dofile(core.."/Bistooltip/SourceRegistry.lua")
dofile(core.."/Bistooltip/ItemAcquisition.lua")
dofile(core.."/Bistooltip/SourceFormatter.lua")
dofile(core.."/Bistooltip/PluginAPI.lua")
-- Rank application is covered by core's real-plugin matrix. Record the exact
-- declarations here so a wrong class/spec/phase/slot cannot hide behind it.
local insertions={}
BisTooltip.InsertBiSSlotRank=function(_,...) insertions[#insertions+1]={...} end
local baseline={}
for id,entries in pairs(BisTooltip_ItemAcquisition) do
  local nonvendor={}
  for _,entry in ipairs(entries) do
    if entry.kind~="VENDOR" then nonvendor[BisTooltip_FormatSource(entry)]=true end
  end
  baseline[id]=nonvendor
end
dofile("Bistooltip_Whitemane_Frostmourne/main.lua")
assert(#loaded==1 and loaded[1]=="Whitemane Frostmourne loaded",
  "plugin did not emit exactly one successful load message")
assert(#insertions==37,"expected 37 reviewed rank insertions, got "..#insertions)
local insertionKeys={}
for _,op in ipairs(insertions) do
  insertionKeys[table.concat({op[1],op[2],op[3],op[4],op[5],op[6]},"|")]=true
end
local function expectInsertion(className,spec,phase,slot,itemID)
  local key=table.concat({className,spec,phase,slot,1,itemID},"|")
  assert(insertionKeys[key],"missing rank insertion "..key)
end
expectInsertion("Druid","Feral dps","T9","Weapon",315010)
expectInsertion("Death knight","Blood tank","T9","Weapon",132001)
expectInsertion("Paladin","Protection","T9","Weapon",132003)
expectInsertion("Warrior","Protection","T9","Weapon",132003)
for _,spec in ipairs({"Beast mastery","Marksmanship","Survival"}) do
  expectInsertion("Hunter",spec,"T8","Ranged",150090)
  expectInsertion("Hunter",spec,"T9","Ranged",315005)
end
for _,message in ipairs(printed) do
  assert(not message:find("replaced core acquisition",1,true),
    "plugin emitted routine acquisition replacement spam")
end
local function check()
  local function hasVendor(itemID,currency,amount)
    for _,entry in ipairs(BisTooltip_ItemAcquisition[itemID] or {}) do
      if entry.kind=="VENDOR" then
        for _,cost in ipairs(entry.cost or {}) do
          if cost.currency==currency and cost.amount==amount then return true end
        end
      end
    end
    return false
  end
  local function hasRoute(itemID,kind,value)
    for _,entry in ipairs(BisTooltip_ItemAcquisition[itemID] or {}) do
      if entry.kind==kind and (entry.source==value or entry.label==value) then return true end
    end
    return false
  end
  assert(hasVendor(40455,"Emblem of Ascension",25),"missing staff offer from Magistrix Vergilius")
  assert(hasVendor(1500066,"Ascended Crest",15),"missing blade offer from Magistrix Ghostel")
  -- December 2 Dalaran scans plus previously confirmed class token prices.
  local reviewed={
    {"Emblem of Ascension",80,{150005,130031}},
    {"Justice",700,{39728,39757,40191,40207,40267,40268,40321,40322,40337,40342}},
    {"Justice",2200,{40635}},
    {"Justice",1650,{40638,40742,40743,40745,40746,40747,40748,40749,40750,40751}},
    {"Justice",1250,{40717,40718,40719,40720,40721,40722,40723,40724,
      40733,40734,40735,40736,40737,40738,40739,40740,40741}},
    {"Justice",3500,{42943,42946,42947,48718}},
    {"Justice",2725,{42991,42992}},
    {"Justice",2175,{42944,42945,42948,42949,42950,42951,42952,42984,42985,
      48677,48683,48685,48687,48689,48691,48716}},
    {"Valor",700,{45114,45144,45145,45169,45254,45255,45270,45436,45509,45510,46138}},
    {"Valor",2200,{45633,45639,45841,45842,45843,45844,45845,45846,45847,45848}},
    {"Valor",1250,{45819,45820,45821,45822,45823}},
    {"Valor",1650,{45824,45825,45826,45827,45828,45829,45830,45831,
      45833,45834,45835,45836,45837,45838,45839,45840}},
    {"Honor Points",1650,{43950,44710,44711,44713,49702}},
    {"Justice",2200,{40610,40611,40612}},
    {"Justice",1650,{40613,40614,40615}},
  }
  local pvp={
    {"Mark of Savagery",1,{42557,42511,42356,42221,42295,42212,42206,42294,42523,42382,44416,42344,42297,42535,42213,42446,42574,42575,42576,42219,42220,42611,42612,42445,42215,42517,42296,40778,44415,42444,42448,42595,42594,42593,42343,42224,42618,42217,42556,42216,42218,42447,42529,42568,42223,42222,40856,40836,40816,40797}},
    {"Honor Points",2200,{40783,40819,40840}},
    {"Honor Points",1650,{40801,40859,40877,40878,42122,42123}},
    {"Honor Points",1250,{40887,42020,42021,42022,42023,42024,42025,42026,42055,42056,42057,42058,42059,42060,42061,42110,42112}},
    {"Honor Points",2450,{42207,42241,42259,42274,42284,42345,42351,42558,42563,42569}},
    {"Honor Points",950,{42226,42231,42247,42254,42264,42269,42279,42289,42524,42530,42536}},
    {"Honor Points",3400,{42316,42321,42326,42331,42359,42383,42484,42489,42494,42501,42512,42518,44417,44418}},
    {"Honor Points",700,{42449,42577,42582,42587,42596,42601,42606,42613,42619,42851}},
    {"Arena Points",2200,{40786,40823,40844}},
    {"Arena Points",1650,{40804,40862,40880,42128,42129,42130,42131,42132}},
    {"Arena Points",1250,{40879,40888,42027,42028,42029,42030,42031,42032,42033,42062,42063,42064,42065,42066,42067,42068,42114,42115}},
    {"Arena Points",2450,{42208,42242,42260,42275,42285,42346,42352}},
    {"Arena Points",950,{42227,42232,42248,42255,42265,42270,42280,42290,42525,42531,42537,42559,42564,42570}},
    {"Arena Points",3400,{42317,42322,42327,42332,42362,42384,42485,42490,42495,44419,44420}},
    {"Arena Points",700,{42450,42502,42513,42519,42578,42583,42588,42597,42602,42607,42614,42620,42852}},
  }
  for _,group in ipairs(pvp) do reviewed[#reviewed+1]=group end
  for _,group in ipairs(reviewed) do
    for _,id in ipairs(group[3]) do
      assert(hasVendor(id,group[1],group[2]),"incorrect scanned vendor price for "..id)
      local amount,currency=BisTooltip_GetVendorCost(id)
      assert(amount==group[2] and currency==group[1],"incorrect displayed vendor cost for "..id)
      local vendors,seen=0,{}
      for _,entry in ipairs(BisTooltip_ItemAcquisition[id]) do
        if entry.kind=="VENDOR" then
          vendors=vendors+1
        end
        seen[BisTooltip_FormatSource(entry)]=true
      end
      assert(vendors==1,"obsolete vendor price retained for "..id)
      for source in pairs(baseline[id] or {}) do
        assert(seen[source],"non-vendor source lost for "..id..": "..source)
      end
    end
  end
  local dual={[1500123]=true,[1500636]=true,[1500639]=true}
  local priced=0
  for id,entries in pairs(BisTooltip_ItemAcquisition) do
    local imported=false
    for _,entry in ipairs(entries) do
      if entry.kind=="VENDOR" then
        for _,cost in ipairs(entry.cost) do
          if cost.currency=="Justice" or cost.currency=="Valor"
            or cost.currency=="Emblem of Ascension" or cost.currency=="Ascended Crest" then imported=true end
        end
      end
    end
    if imported then
      priced=priced+1
      local seen,vendors={},0
      for _,entry in ipairs(entries) do
        seen[BisTooltip_FormatSource(entry)]=true
        if entry.kind=="VENDOR" then
          vendors=vendors+1
        end
      end
      assert(vendors==(dual[id] and 2 or 1),"obsolete vendor price retained for "..id)
      for source in pairs(baseline[id] or {}) do
        assert(seen[source],"non-vendor source lost for "..id..": "..source)
      end
    end
  end
  assert(priced==586,"expected 586 reviewed Justice/Valor or Ascension offers, got "..priced)
  local scanned={["Emblem of Ascension"]=0,["Ascended Crest"]=0,["Echo of the Titans"]=0,["Echo of the Necropolis"]=0}
  for id,entries in pairs(BisTooltip_ItemAcquisition) do
    for _,entry in ipairs(entries) do
      assert(entry.kind~="VENDOR" or #entry.cost>0,"unverified empty vendor source for "..id)
      if entry.kind=="VENDOR" then
        for _,cost in ipairs(entry.cost) do
          assert(cost.currency~="Emblem of Ascension II" and cost.currency~="Emblem of Ascension III",
            "unverified Emblem source is active for "..id..": "..tostring(cost.currency))
          if scanned[cost.currency] then scanned[cost.currency]=scanned[cost.currency]+1 end
        end
      end
    end
  end
  assert(scanned["Emblem of Ascension"]==243,"expected 243 current Ascension offers")
  assert(scanned["Ascended Crest"]==200,"expected 200 scanned Ascended Crest offers")
  assert(hasRoute(132001,"ACTIVITY","Whitemane quest (details pending)"),"Sulfuras quest route missing")
  assert(hasRoute(132003,"ACTIVITY","Whitemane quest (details pending)"),"Thunderfury quest route missing")
  assert(hasRoute(150005,"DROP","NAXXRAMAS_25N_KEL_THUZAD"),"Stormcoil 25N Kel'Thuzad drop missing")
  assert(hasRoute(130031,"ACTIVITY","Whitemane quest (details pending)"),"Armata Strigoi quest route missing")
  assert(scanned["Echo of the Titans"]==68 and scanned["Echo of the Necropolis"]==45)
  for _,id in ipairs({46323,45946,45888,46322,46321,45943,46037,46068,45293,45871,46045,46046,46048,46320,45993,45867,46042,45456,45988,46095,46096,45300,45297,45295,45928,45982,45869,46044,46039,46049,46041,46050,45989,46032,46043,46034}) do
    assert(hasVendor(id,"Echo of the Titans",28),"wrong Echo price for "..id)
  end
  for _,id in ipairs({45930,46035,45931,45870,46067,45868,45286,45990,46021,45703,45449,45947,45887,45876,46033,45296,45945,46038,45929,46097,45886,45877,45933,45294,45448,45308,46036,46051,46047,45447,46040}) do
    assert(hasVendor(id,"Echo of the Titans",56),"wrong Echo price for "..id)
  end
  for _,id in ipairs({45087}) do
    assert(hasVendor(id,"Echo of the Titans",14),"wrong Echo price for "..id)
  end
  for _,id in ipairs({44660,44657,44659,44658,1500123,1500639,1500636}) do
    if dual[id] then assert(hasVendor(id,"Ascended Crest",15),"missing Crest alternative for "..id) end
    assert(hasVendor(id,"Echo of the Necropolis",32),"wrong Echo price for "..id)
  end
  for _,id in ipairs({150006}) do
    assert(hasVendor(id,"Echo of the Necropolis",50),"wrong Echo price for "..id)
  end
  for _,id in ipairs({43998,39470,39276,39258,40519,39423,39229,43988,39401,39468,39426,39404,39298,43993,39416,40491,40430,39233,40475,40426,40497,40526,40488,40427,40474,40489,39292,39389,39424,43989,39344,39392,39257,40623,40620,40617,39421}) do
    assert(hasVendor(id,"Echo of the Necropolis",16),"wrong Echo price for "..id)
  end
  local drops=0
  for _,entry in ipairs(BisTooltip_ItemAcquisition[46017]) do if entry.kind=="DROP" then drops=drops+1 end end
  assert(drops==14,"planned item overwrote Val'anyr drops")
end
check()
for round=1,4 do BisTooltip_ReplayOverlay(); check() end
say("Whitemane import policy: OK (37 ranks; 113 Echo prices, three dual offers; 107 standard scan entries; four replays)")
