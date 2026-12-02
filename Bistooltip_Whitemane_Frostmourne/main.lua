-- Bistooltip_Whitemane_Frostmourne/main.lua
-- Server diff for Whitemane: Frostmourne. Generated 2026-09-08 from:
--   * EmblemData.lua custom currencies (Emblem of Ascension / Ascension II /
--     Echo of the Titans) — moved OUT of core per spec W6 (core = clean WotLK)
--   * private offline Whitemane extraction (2026-09-08):
--     37 rank-1 legendary insertions, including reviewed T9 tank/Feral and
--     T8/T9 Hunter upgrades,
--     expressed as DB-independent InsertBiSSlotRank ("rank 1 = legendary"),
--     so they survive ranking updates and database switches
--   * typo fix (owner Q2): EmblemData [15000] emitted as 150005
-- Vendor location labels: pending owner scans (D6) — VENDOR lines carry
-- currency costs only, no location needed.
-- Pure Lua 5.1; loads after Bistooltip (hard ## Dependencies).

local P = "Bistooltip_Whitemane_Frostmourne"

-- Guard: without the core addon (missing/disabled) stay silent instead of
-- erroring on every line. ## Dependencies normally prevents this load order.
if not BisTooltip then
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffff0000" .. P .. ":|r Bistooltip core missing or disabled - plugin inactive")
    end
    return
end
BisTooltip:InsertBiSSlotRank("Death knight", "Blood tank", "T9", "Weapon", 1, 132001, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Druid", "Balance", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Druid", "Balance", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Druid", "Feral dps", "T8", "Weapon", 1, 128858, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Druid", "Feral dps", "T9", "Weapon", 1, 315010, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Beast mastery", "T7", "Ranged", 1, 150005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Marksmanship", "T7", "Ranged", 1, 150005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Survival", "T7", "Ranged", 1, 150005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Beast mastery", "T8", "Ranged", 1, 150090, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Marksmanship", "T8", "Ranged", 1, 150090, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Survival", "T8", "Ranged", 1, 150090, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Beast mastery", "T9", "Ranged", 1, 315005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Marksmanship", "T9", "Ranged", 1, 315005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Hunter", "Survival", "T9", "Ranged", 1, 315005, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Arcane", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Arcane", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Fire", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Fire", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Fire FFB", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Fire FFB", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Frost", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Mage", "Frost", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Paladin", "Retribution", "T7", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Paladin", "Retribution", "T8", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Paladin", "Retribution", "T9", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Paladin", "Protection", "T9", "Weapon", 1, 132003, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Priest", "Shadow", "T7", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Priest", "Shadow", "T8", "Weapon", 1, 130023, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Shaman", "Enhancement", "T8", "Weapon", 1, 131004, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Shaman", "Enhancement", "T9", "Weapon", 1, 131004, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Arms", "T7", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Arms", "T8", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Arms", "T9", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Fury", "T7", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Fury", "T8", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Fury", "T9", "Weapon", 1, 130031, P) -- legendary rank-1
BisTooltip:InsertBiSSlotRank("Warrior", "Protection", "T9", "Weapon", 1, 132003, P) -- legendary rank-1

-- Legacy custom-currency offers. Commented entries still need a vendor scan.
-- BisTooltip:AddAcquisition(40329, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45111, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45112, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45132, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45133, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45134, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45135, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45136, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45137, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45139, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45148, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45158, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45228, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45241, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45242, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45243, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45244, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45245, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45247, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45250, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45251, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45262, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45271, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
BisTooltip:AddAcquisition(45286, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45293, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45294, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45295, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45296, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45297, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45300, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45308, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
-- BisTooltip:AddAcquisition(45319, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45326, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45334, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45442, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45443, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45444, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45445, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45446, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
BisTooltip:AddAcquisition(45447, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45448, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45449, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
-- BisTooltip:AddAcquisition(45451, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
BisTooltip:AddAcquisition(45456, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
-- BisTooltip:AddAcquisition(45457, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 52 } } }, P)
-- BisTooltip:AddAcquisition(45459, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45460, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45461, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45462, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45466, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45469, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45470, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45471, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45472, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45473, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45474, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45481, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45484, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45485, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45486, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45487, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45488, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45490, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45494, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45495, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45496, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45497, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45502, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45516, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 52 } } }, P)
-- BisTooltip:AddAcquisition(45517, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45518, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45519, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45520, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45533, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 52 } } }, P)
-- BisTooltip:AddAcquisition(45534, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45535, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45536, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45537, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45540, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45542, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45570, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 52 } } }, P)
-- BisTooltip:AddAcquisition(45587, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45594, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45599, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45609, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45610, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45611, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45612, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45613, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 52 } } }, P)
-- BisTooltip:AddAcquisition(45615, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45616, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45617, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45619, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45620, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 44 } } }, P)
-- BisTooltip:AddAcquisition(45633, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45639, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45642, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 19 } } }, P)
-- BisTooltip:AddAcquisition(45654, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 25 } } }, P)
-- BisTooltip:AddAcquisition(45657, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 19 } } }, P)
-- BisTooltip:AddAcquisition(45663, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
-- BisTooltip:AddAcquisition(45665, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 32 } } }, P)
BisTooltip:AddAcquisition(45703, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45867, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45868, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45869, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45870, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45871, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45876, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45877, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45886, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45887, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45888, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45928, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45929, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45930, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45931, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45933, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45943, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45945, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45946, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45947, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45982, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45988, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45989, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45990, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(45993, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
-- BisTooltip:AddAcquisition(46017, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 150 } } }, P)
BisTooltip:AddAcquisition(46021, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46032, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46033, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46034, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46035, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46036, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46037, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46038, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46039, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46040, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46041, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46042, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46043, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46044, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46045, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46046, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46047, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46048, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46049, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46050, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46051, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46067, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46068, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46095, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46096, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
BisTooltip:AddAcquisition(46097, { kind = "VENDOR", cost = { { currency = "Echo of the Titans", amount = 12 } } }, P)
-- BisTooltip:AddAcquisition(128858, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 150 } } }, P)
-- BisTooltip:AddAcquisition(130023, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 80 } } }, P)
-- BisTooltip:AddAcquisition(130031, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 80 } } }, P)
-- BisTooltip:AddAcquisition(131004, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 150 } } }, P)
-- BisTooltip:AddAcquisition(131008, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 1 } } }, P)
-- BisTooltip:AddAcquisition(131010, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 2 } } }, P)
-- BisTooltip:AddAcquisition(150005, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 80 } } }, P)
BisTooltip:AddAcquisition(150005, { kind = "DROP", source = "NAXXRAMAS_25N_KEL_THUZAD" }, P)
-- BisTooltip:AddAcquisition(150090, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 80 } } }, P)
-- BisTooltip:AddAcquisition(315005, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension III", amount = 80 } } }, P)
-- BisTooltip:AddAcquisition(315010, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension II", amount = 80 } } }, P)


-- Owner policy: reviewed vendor offers replace older vendor prices,
-- while DROP/TOKEN/MARK/CUSTOM methods remain. Keep the core API unchanged.
local function ReplaceVendorAcquisitions(itemID, offers)
    local entries = {}
    for _, entry in ipairs(BisTooltip_ItemAcquisition[itemID] or {}) do
        if entry.kind ~= "VENDOR" then entries[#entries + 1] = entry end
    end
    for _, offer in ipairs(offers) do entries[#entries + 1] = offer end
    BisTooltip:SetAcquisition(itemID, entries, P)
end
-- Remaining Magistrix Lambriesse entries from the 2026-09-19 scan.
ReplaceVendorAcquisitions(40636, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 2200 } } } }) -- Legplates of the Lost Vanquisher -- item:40752
ReplaceVendorAcquisitions(40639, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Mantle of the Lost Vanquisher -- item:40752

-- Bistooltip_Scanner EXPORT | vendors: 1 | 2026-10-05
-- Magister Brasael / Dalaran / 2026-10-05 / 43 by Bistooltip_Scanner
ReplaceVendorAcquisitions(39728, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Totem of Misery -- item:40753
ReplaceVendorAcquisitions(39757, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of Worship -- item:40753
ReplaceVendorAcquisitions(40191, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of Radiance -- item:40753
ReplaceVendorAcquisitions(40207, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Sigil of Awareness -- item:40753
ReplaceVendorAcquisitions(40267, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Totem of Hex -- item:40753
ReplaceVendorAcquisitions(40268, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of Tolerance -- item:40753
ReplaceVendorAcquisitions(40321, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of the Shooting Star -- item:40753
ReplaceVendorAcquisitions(40322, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Totem of Dueling -- item:40753
ReplaceVendorAcquisitions(40337, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of Resurgence -- item:40753
ReplaceVendorAcquisitions(40342, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of Awakening -- item:40753
ReplaceVendorAcquisitions(40717, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Ring of Invincibility -- item:40753
ReplaceVendorAcquisitions(40718, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Signet of the Impregnable Fortress -- item:40753
ReplaceVendorAcquisitions(40719, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Band of Channeled Magic -- item:40753
ReplaceVendorAcquisitions(40720, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Renewal of Life -- item:40753
ReplaceVendorAcquisitions(40721, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Hammerhead Sharkskin Cloak -- item:40753
ReplaceVendorAcquisitions(40722, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Platinum Mesh Cloak -- item:40753
ReplaceVendorAcquisitions(40723, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Disguise of the Kumiho -- item:40753
ReplaceVendorAcquisitions(40724, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Cloak of Kea Feathers -- item:40753
ReplaceVendorAcquisitions(40733, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Wristbands of the Sentinel Huntress -- item:40753
ReplaceVendorAcquisitions(40734, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Bracers of Dalaran's Parapets -- item:40753
ReplaceVendorAcquisitions(40735, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Zartson's Jungle Vambraces -- item:40753
ReplaceVendorAcquisitions(40736, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Armguard of the Tower Archer -- item:40753
ReplaceVendorAcquisitions(40737, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Pigmented Clan Bindings -- item:40753
ReplaceVendorAcquisitions(40738, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Wristwraps of the Cutthroat -- item:40753
ReplaceVendorAcquisitions(40739, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Bands of the Great Tree -- item:40753
ReplaceVendorAcquisitions(40740, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Wraps of the Astral Traveler -- item:40753
ReplaceVendorAcquisitions(40741, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Cuffs of the Shadow Ascendant -- item:40753
ReplaceVendorAcquisitions(40743, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Kyzoc's Ground Stompers -- item:40753
ReplaceVendorAcquisitions(40745, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Sabatons of Rapid Recovery -- item:40753
ReplaceVendorAcquisitions(40746, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Pack-Ice Striders -- item:40753
ReplaceVendorAcquisitions(40747, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Treads of Coastal Wandering -- item:40753
ReplaceVendorAcquisitions(40748, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Boots of Captain Ellis -- item:40753
ReplaceVendorAcquisitions(40749, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Rainey's Chewed Boots -- item:40753
ReplaceVendorAcquisitions(40750, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Xintor's Expeditionary Boots -- item:40753
ReplaceVendorAcquisitions(40751, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Slippers of the Holy Light -- item:40753
ReplaceVendorAcquisitions(40635, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Legplates of the Lost Protector -- item:40753
ReplaceVendorAcquisitions(40638, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Mantle of the Lost Protector -- item:40753
ReplaceVendorAcquisitions(40742, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Bladed Steelboots -- item:40753
ReplaceVendorAcquisitions(43950, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } }) -- Kirin Tor Commendation Badge
ReplaceVendorAcquisitions(44710, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } }) -- Wyrmrest Commendation Badge
ReplaceVendorAcquisitions(44711, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } }) -- Argent Crusade Commendation Badge
ReplaceVendorAcquisitions(44713, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } }) -- Ebon Blade Commendation Badge
ReplaceVendorAcquisitions(49702, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } }) -- Sons of Hodir Commendation Badge

-- Magistrix Lambriesse / Dalaran / 2026-10-05
-- Protector scanned; owner confirmed identical chest/gloves prices for all classes.
ReplaceVendorAcquisitions(40610, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 2200 } } } }) -- Chestguard of the Lost Conqueror -- item:40752
ReplaceVendorAcquisitions(40611, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 2200 } } } }) -- Chestguard of the Lost Protector -- item:40752
ReplaceVendorAcquisitions(40613, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Gloves of the Lost Conqueror -- item:40752
ReplaceVendorAcquisitions(40614, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Gloves of the Lost Protector -- item:40752

-- Bistooltip_Scanner EXPORT | vendors: 1 | 2026-10-05
-- Zom Bocom / Dalaran / 2026-10-05 / 121 by Bistooltip_Scanner
ReplaceVendorAcquisitions(42557, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42511, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42356, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42221, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42295, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42212, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42206, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42294, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42523, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42382, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(44416, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42344, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42297, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42535, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42213, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42446, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42574, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42575, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42576, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42219, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42220, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42611, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42612, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42445, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42215, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42517, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42296, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40778, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(44415, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42444, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42448, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42595, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42594, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42593, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42343, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42224, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42618, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42217, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42556, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42216, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42218, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42447, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42529, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42568, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42223, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(42222, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40856, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40836, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40816, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40797, { { kind = "VENDOR", cost = { { currency = "Mark of Savagery", amount = 1 } } } }) -- item:1000001
ReplaceVendorAcquisitions(40783, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40819, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40840, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40801, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40859, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40877, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40878, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42122, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42123, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40887, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42020, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42021, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42022, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42023, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42024, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42025, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42026, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42055, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42056, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42057, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42058, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42059, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42060, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42061, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42110, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42112, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42207, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42241, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42259, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42274, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42284, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42345, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42351, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42558, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42563, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42569, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42226, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42231, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42247, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42254, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42264, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42269, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42279, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42289, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42524, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42530, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42536, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42316, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42321, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42326, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42331, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42359, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42383, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42484, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42489, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42494, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42501, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42512, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42518, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(44417, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(44418, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42449, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42577, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42582, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42587, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42596, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42601, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42606, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42613, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42619, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42851, { { kind = "VENDOR", cost = { { currency = "Honor Points", amount = 700 } } } })

-- Bistooltip_Scanner EXPORT | vendors: 1 | 2026-10-05
-- Nargle Lashcord / Dalaran / 2026-10-05 / 74 by Bistooltip_Scanner
ReplaceVendorAcquisitions(40786, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40823, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40844, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2200 } } } })
ReplaceVendorAcquisitions(40804, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40862, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40880, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42128, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42129, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42130, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42131, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(42132, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1650 } } } })
ReplaceVendorAcquisitions(40879, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(40888, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42027, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42028, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42029, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42030, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42031, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42032, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42033, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42062, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42063, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42064, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42065, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42066, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42067, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42068, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42114, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42115, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 1250 } } } })
ReplaceVendorAcquisitions(42208, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42242, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42260, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42275, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42285, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42346, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42352, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 2450 } } } })
ReplaceVendorAcquisitions(42227, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42232, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42248, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42255, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42265, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42270, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42280, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42290, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42525, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42531, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42537, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42559, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42564, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42570, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 950 } } } })
ReplaceVendorAcquisitions(42317, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42322, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42327, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42332, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42362, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42384, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42485, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42490, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42495, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(44419, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(44420, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 3400 } } } })
ReplaceVendorAcquisitions(42450, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42502, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42513, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42519, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42578, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42583, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42588, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42597, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42602, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42607, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42614, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42620, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })
ReplaceVendorAcquisitions(42852, { { kind = "VENDOR", cost = { { currency = "Arena Points", amount = 700 } } } })

-- Bistooltip_Scanner EXPORT | vendors: 1 | 2026-09-19
-- Magister Sarien / Dalaran / 2026-09-19 / 28 by Bistooltip_Scanner
ReplaceVendorAcquisitions(37111, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Soul Preserver -- item:40752
ReplaceVendorAcquisitions(40612, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 2200 } } } }) -- Chestguard of the Lost Vanquisher -- item:40752
ReplaceVendorAcquisitions(40615, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Gloves of the Lost Vanquisher -- item:40752
ReplaceVendorAcquisitions(40678, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1250 } } } }) -- Pendant of the Outcast Hero -- item:40752
ReplaceVendorAcquisitions(40679, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1250 } } } }) -- Chained Military Gorget -- item:40752
ReplaceVendorAcquisitions(40680, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1250 } } } }) -- Encircling Burnished Gold Chains -- item:40752
ReplaceVendorAcquisitions(40681, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1250 } } } }) -- Lattice Choker of Light -- item:40752
ReplaceVendorAcquisitions(40682, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Sundial of the Exiled -- item:40752
ReplaceVendorAcquisitions(40683, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Valor Medal of the First War -- item:40752
ReplaceVendorAcquisitions(40684, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Mirror of Truth -- item:40752
ReplaceVendorAcquisitions(40685, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- The Egg of Mortal Essence -- item:40752
ReplaceVendorAcquisitions(40688, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Verdungo's Barbarian Cord -- item:40752
ReplaceVendorAcquisitions(40689, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Waistguard of Living Iron -- item:40752
ReplaceVendorAcquisitions(40691, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Magroth's Meditative Cincture -- item:40752
ReplaceVendorAcquisitions(40692, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Vereesa's Silver Chain Belt -- item:40752
ReplaceVendorAcquisitions(40693, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Beadwork Belt of Shamanic Vision -- item:40752
ReplaceVendorAcquisitions(40694, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Jorach's Crocolisk Skin Belt -- item:40752
ReplaceVendorAcquisitions(40695, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Vine Belt of the Woodland Dryad -- item:40752
ReplaceVendorAcquisitions(40696, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Plush Sash of Guzbah -- item:40752
ReplaceVendorAcquisitions(40697, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 1650 } } } }) -- Elegant Temple Gardens' Girdle -- item:40752
ReplaceVendorAcquisitions(40698, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Ward of the Violet Citadel -- item:40752
ReplaceVendorAcquisitions(40699, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Handbook of Obscure Remedies -- item:40752
ReplaceVendorAcquisitions(40700, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Protective Barricade of the Light -- item:40752
ReplaceVendorAcquisitions(40701, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Crygil's Discarded Plate Panel -- item:40752
ReplaceVendorAcquisitions(40702, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Rolfsen's Ripper -- item:40752
ReplaceVendorAcquisitions(40703, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Grasscutter -- item:40752
ReplaceVendorAcquisitions(40704, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 950 } } } }) -- Pride -- item:40752
ReplaceVendorAcquisitions(40716, { { kind = "VENDOR", cost = { { currency = "Justice", amount = 700 } } } }) -- Lillehoff's Winged Blades -- item:40752

-- Bistooltip_Scanner EXPORT | vendors: 1 | 2026-09-19
-- Magister Brasael / Dalaran / 2026-09-19 / 47 by Bistooltip_Scanner
ReplaceVendorAcquisitions(41649, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Deadly Gladiator's Leather Tunic -- item:40753
ReplaceVendorAcquisitions(41654, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Deadly Gladiator's Leather Legguards -- item:40753
ReplaceVendorAcquisitions(41671, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Deadly Gladiator's Leather Helm -- item:40753
ReplaceVendorAcquisitions(41682, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Deadly Gladiator's Leather Spaulders -- item:40753
ReplaceVendorAcquisitions(41766, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Deadly Gladiator's Leather Gloves -- item:40753
ReplaceVendorAcquisitions(45114, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Steamcaller's Totem -- item:40753
ReplaceVendorAcquisitions(45144, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Sigil of Deflection -- item:40753
ReplaceVendorAcquisitions(45145, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of the Sacred Shield -- item:40753
ReplaceVendorAcquisitions(45169, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Totem of the Dancing Flame -- item:40753
ReplaceVendorAcquisitions(45254, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Sigil of the Vengeful Heart -- item:40753
ReplaceVendorAcquisitions(45255, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Thunderfall Totem -- item:40753
ReplaceVendorAcquisitions(45270, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of the Crying Wind -- item:40753
ReplaceVendorAcquisitions(45436, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of the Resolute -- item:40753
ReplaceVendorAcquisitions(45509, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of the Corruptor -- item:40753
ReplaceVendorAcquisitions(45510, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Libram of Discord -- item:40753
ReplaceVendorAcquisitions(45634, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Breastplate of the Wayward Vanquisher -- item:40753
ReplaceVendorAcquisitions(45640, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Crown of the Wayward Vanquisher -- item:40753
ReplaceVendorAcquisitions(45819, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Spiked Battleguard Choker -- item:40753
ReplaceVendorAcquisitions(45820, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Broach of the Wailing Night -- item:40753
ReplaceVendorAcquisitions(45821, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Shard of the Crystal Forest -- item:40753
ReplaceVendorAcquisitions(45822, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Evoker's Charm -- item:40753
ReplaceVendorAcquisitions(45823, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1250 } } } }) -- Frozen Tear of Elune -- item:40753
ReplaceVendorAcquisitions(45824, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Belt of the Singing Blade -- item:40753
ReplaceVendorAcquisitions(45825, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Shieldwarder Girdle -- item:40753
ReplaceVendorAcquisitions(45826, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Girdle of Unyielding Trust -- item:40753
ReplaceVendorAcquisitions(45827, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Belt of the Ardent Marksman -- item:40753
ReplaceVendorAcquisitions(45828, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Windchill Binding -- item:40753
ReplaceVendorAcquisitions(45829, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Belt of the Twilight Assassin -- item:40753
ReplaceVendorAcquisitions(45830, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Belt of the Living Thicket -- item:40753
ReplaceVendorAcquisitions(45831, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Sash of Potent Incantations -- item:40753
ReplaceVendorAcquisitions(45833, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Bladebreaker Gauntlets -- item:40753
ReplaceVendorAcquisitions(45834, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Gauntlets of the Royal Watch -- item:40753
ReplaceVendorAcquisitions(45835, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Gauntlets of Serene Blessing -- item:40753
ReplaceVendorAcquisitions(45836, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Gloves of Unerring Aim -- item:40753
ReplaceVendorAcquisitions(45837, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Gloves of Augury -- item:40753
ReplaceVendorAcquisitions(45838, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Gloves of the Blind Stalker -- item:40753
ReplaceVendorAcquisitions(45839, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Grips of the Secret Grove -- item:40753
ReplaceVendorAcquisitions(45840, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 1650 } } } }) -- Touch of the Occult -- item:40753
ReplaceVendorAcquisitions(45841, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Legplates of the Violet Champion -- item:40753
ReplaceVendorAcquisitions(45842, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Wyrmguard Legplates -- item:40753
ReplaceVendorAcquisitions(45843, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Legguards of the Peaceful Covenant -- item:40753
ReplaceVendorAcquisitions(45844, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Leggings of the Tireless Sentry -- item:40753
ReplaceVendorAcquisitions(45845, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Leggings of the Weary Mystic -- item:40753
ReplaceVendorAcquisitions(45846, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Leggings of Wavering Shadow -- item:40753
ReplaceVendorAcquisitions(45847, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Wildstrider Legguards -- item:40753
ReplaceVendorAcquisitions(45848, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 2200 } } } }) -- Legwraps of the Master Conjurer -- item:40753
ReplaceVendorAcquisitions(46138, { { kind = "VENDOR", cost = { { currency = "Valor", amount = 700 } } } }) -- Idol of the Flourishing Life -- item:40753




-- Ascension vendor scans from Dalaran (2026-12-02).
-- Apply after older vendor overrides to retain verified alternate prices.

-- Magistrix Vergilius
BisTooltip:AddAcquisition(39701, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Dawnwalkers -- item:131008
BisTooltip:AddAcquisition(39702, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Arachnoid Gold Band -- item:131008
BisTooltip:AddAcquisition(39703, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Rescinding Grips -- item:131008
BisTooltip:AddAcquisition(39704, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Pauldrons of Unnatural Death -- item:131008
BisTooltip:AddAcquisition(39706, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Sabatons of Sudden Reprisal -- item:131008
BisTooltip:AddAcquisition(39712, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Gemmed Wand of the Nerubians -- item:131008
BisTooltip:AddAcquisition(39714, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Webbed Death -- item:131008
BisTooltip:AddAcquisition(39716, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Shield of Assimilation -- item:131008
BisTooltip:AddAcquisition(39717, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Inexorable Sabatons -- item:131008
BisTooltip:AddAcquisition(39718, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Corpse Scarab Handguards -- item:131008
BisTooltip:AddAcquisition(39719, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of the Locusts -- item:131008
BisTooltip:AddAcquisition(39720, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Leggings of Atrophy -- item:131008
BisTooltip:AddAcquisition(39721, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Sash of the Parlor -- item:131008
BisTooltip:AddAcquisition(39722, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Swarm Bindings -- item:131008
BisTooltip:AddAcquisition(39723, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Fire-Scorched Greathelm -- item:131008
BisTooltip:AddAcquisition(39724, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cult's Chestguard -- item:131008
BisTooltip:AddAcquisition(39725, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Epaulets of the Grieving Servant -- item:131008
BisTooltip:AddAcquisition(39726, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Callous-Hearted Gauntlets -- item:131008
BisTooltip:AddAcquisition(39727, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Dislocating Handguards -- item:131008
BisTooltip:AddAcquisition(39728, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Totem of Misery -- item:131008
BisTooltip:AddAcquisition(39729, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bracers of the Tyrant -- item:131008
BisTooltip:AddAcquisition(39730, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Widow's Fury -- item:131008
BisTooltip:AddAcquisition(39731, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Punctilious Bindings -- item:131008
BisTooltip:AddAcquisition(39732, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Faerlina's Madness -- item:131008
BisTooltip:AddAcquisition(39733, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of Token Respect -- item:131008
BisTooltip:AddAcquisition(39734, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Atonement Greaves -- item:131008
BisTooltip:AddAcquisition(39735, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Belt of False Dignity -- item:131008
BisTooltip:AddAcquisition(39756, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Tunic of Prejudice -- item:131008
BisTooltip:AddAcquisition(39757, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Idol of Worship -- item:131008
BisTooltip:AddAcquisition(39758, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- The Jawbone -- item:131008
BisTooltip:AddAcquisition(39759, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Ablative Chitin Girdle -- item:131008
BisTooltip:AddAcquisition(39760, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Helm of Diminished Pride -- item:131008
BisTooltip:AddAcquisition(39761, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Infectious Skitterer Leggings -- item:131008
BisTooltip:AddAcquisition(39762, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Torn Web Wrapping -- item:131008
BisTooltip:AddAcquisition(39763, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Wraith Strike -- item:131008
BisTooltip:AddAcquisition(39764, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bindings of the Hapless Prey -- item:131008
BisTooltip:AddAcquisition(39765, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Sinner's Bindings -- item:131008
BisTooltip:AddAcquisition(39766, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Matriarch's Spawn -- item:131008
BisTooltip:AddAcquisition(39767, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Undiminished Battleplate -- item:131008
BisTooltip:AddAcquisition(39768, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cowl of the Perished -- item:131008
BisTooltip:AddAcquisition(40060, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Distorted Limbs -- item:131008
BisTooltip:AddAcquisition(40061, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Quivering Tunic -- item:131008
BisTooltip:AddAcquisition(40062, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Digested Silken Robes -- item:131008
BisTooltip:AddAcquisition(40063, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of Shattered Kinship -- item:131008
BisTooltip:AddAcquisition(40064, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Thunderstorm Amulet -- item:131008
BisTooltip:AddAcquisition(40065, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Fool's Trial -- item:131008
BisTooltip:AddAcquisition(40069, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Heritage -- item:131008
BisTooltip:AddAcquisition(40071, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Chains of Adoration -- item:131008
BisTooltip:AddAcquisition(40074, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Strong-Handed Ring -- item:131008
BisTooltip:AddAcquisition(40075, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Ruthlessness -- item:131008
BisTooltip:AddAcquisition(40080, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Lost Jewel -- item:131008
BisTooltip:AddAcquisition(40107, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Sand-Worn Band -- item:131008
BisTooltip:AddAcquisition(40108, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Seized Beauty -- item:131008
BisTooltip:AddAcquisition(40184, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Crippled Treads -- item:131008
BisTooltip:AddAcquisition(40185, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Shoulderguards of Opportunity -- item:131008
BisTooltip:AddAcquisition(40186, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Thrusting Bands -- item:131008
BisTooltip:AddAcquisition(40187, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Poignant Sabatons -- item:131008
BisTooltip:AddAcquisition(40188, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gauntlets of the Disobedient -- item:131008
BisTooltip:AddAcquisition(40189, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Angry Dread -- item:131008
BisTooltip:AddAcquisition(40190, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Spinning Fate -- item:131008
BisTooltip:AddAcquisition(40191, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Libram of Radiance -- item:131008
BisTooltip:AddAcquisition(40192, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Accursed Spine -- item:131008
BisTooltip:AddAcquisition(40193, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Tunic of Masked Suffering -- item:131008
BisTooltip:AddAcquisition(40194, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Blanketing Robes of Snow -- item:131008
BisTooltip:AddAcquisition(40196, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legguards of the Undisturbed -- item:131008
BisTooltip:AddAcquisition(40197, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of the Fallen Wizard -- item:131008
BisTooltip:AddAcquisition(40198, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bands of Impurity -- item:131008
BisTooltip:AddAcquisition(40200, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Belt of Potent Chanting -- item:131008
BisTooltip:AddAcquisition(40201, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Leggings of Colossal Strides -- item:131008
BisTooltip:AddAcquisition(40203, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Breastplate of Tormented Rage -- item:131008
BisTooltip:AddAcquisition(40204, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legguards of the Apostle -- item:131008
BisTooltip:AddAcquisition(40205, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Stalk-Skin Belt -- item:131008
BisTooltip:AddAcquisition(40206, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Iron-Spring Jumpers -- item:131008
BisTooltip:AddAcquisition(40207, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Sigil of Awareness -- item:131008
BisTooltip:AddAcquisition(40208, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cryptfiend's Bite -- item:131008
BisTooltip:AddAcquisition(40209, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bindings of the Decrepit -- item:131008
BisTooltip:AddAcquisition(40210, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Chestguard of Bitter Charms -- item:131008
BisTooltip:AddAcquisition(40233, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- The Undeath Carrier -- item:131008
BisTooltip:AddAcquisition(40234, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Heigan's Putrid Vestments -- item:131008
BisTooltip:AddAcquisition(40235, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Helm of Pilgrimage -- item:131008
BisTooltip:AddAcquisition(40236, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Serene Echoes -- item:131008
BisTooltip:AddAcquisition(40237, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Eruption-Scarred Boots -- item:131008
BisTooltip:AddAcquisition(40238, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of the Dancing Bear -- item:131008
BisTooltip:AddAcquisition(40239, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- The Hand of Nerub -- item:131008
BisTooltip:AddAcquisition(40240, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Greaves of Turbulence -- item:131008
BisTooltip:AddAcquisition(40241, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Girdle of Unity -- item:131008
BisTooltip:AddAcquisition(40242, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Grotesque Handgrips -- item:131008
BisTooltip:AddAcquisition(40243, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Footwraps of Vile Deceit -- item:131008
BisTooltip:AddAcquisition(40244, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- The Impossible Dream -- item:131008
BisTooltip:AddAcquisition(40245, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Fading Glow -- item:131008
BisTooltip:AddAcquisition(40246, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Boots of Impetuous Ideals -- item:131008
BisTooltip:AddAcquisition(40247, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cowl of Innocent Delight -- item:131008
BisTooltip:AddAcquisition(40249, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Vest of Vitality -- item:131008
BisTooltip:AddAcquisition(40250, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Aged Winter Cloak -- item:131008
BisTooltip:AddAcquisition(40251, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Shroud of Luminosity -- item:131008
BisTooltip:AddAcquisition(40252, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Cloak of the Shadowed Sun -- item:131008
BisTooltip:AddAcquisition(40253, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Shawl of the Old Maid -- item:131008
BisTooltip:AddAcquisition(40254, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Cloak of Averted Crisis -- item:131008
BisTooltip:AddAcquisition(40255, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Dying Curse -- item:131008
BisTooltip:AddAcquisition(40256, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Grim Toll -- item:131008
BisTooltip:AddAcquisition(40257, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Defender's Code -- item:131008
BisTooltip:AddAcquisition(40258, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Forethought Talisman -- item:131008
BisTooltip:AddAcquisition(40259, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Waistguard of Divine Grace -- item:131008
BisTooltip:AddAcquisition(40260, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Belt of the Tortured -- item:131008
BisTooltip:AddAcquisition(40261, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Crude Discolored Battlegrips -- item:131008
BisTooltip:AddAcquisition(40262, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of Calculated Risk -- item:131008
BisTooltip:AddAcquisition(40263, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Fleshless Girdle -- item:131008
BisTooltip:AddAcquisition(40264, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Split Greathammer -- item:131008
BisTooltip:AddAcquisition(40265, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Arrowsong -- item:131008
BisTooltip:AddAcquisition(40266, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Hero's Surrender -- item:131008
BisTooltip:AddAcquisition(40267, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Totem of Hex -- item:131008
BisTooltip:AddAcquisition(40268, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Libram of Tolerance -- item:131008
BisTooltip:AddAcquisition(40269, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Boots of Persuasion -- item:131008
BisTooltip:AddAcquisition(40270, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Boots of Septic Wounds -- item:131008
BisTooltip:AddAcquisition(40271, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Sash of Solitude -- item:131008
BisTooltip:AddAcquisition(40272, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Girdle of the Gambit -- item:131008
BisTooltip:AddAcquisition(40273, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Surplus Limb -- item:131008
BisTooltip:AddAcquisition(40274, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bracers of Liberation -- item:131008
BisTooltip:AddAcquisition(40275, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Depraved Linked Belt -- item:131008
BisTooltip:AddAcquisition(40277, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Tunic of Indulgence -- item:131008
BisTooltip:AddAcquisition(40278, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Girdle of Chivalry -- item:131008
BisTooltip:AddAcquisition(40279, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Chestguard of the Exhausted -- item:131008
BisTooltip:AddAcquisition(40280, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Origin of Nightmares -- item:131008
BisTooltip:AddAcquisition(40281, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Twilight Mist -- item:131008
BisTooltip:AddAcquisition(40282, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Slime Stream Bands -- item:131008
BisTooltip:AddAcquisition(40283, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Fallout Impervious Tunic -- item:131008
BisTooltip:AddAcquisition(40284, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Plague Igniter -- item:131008
BisTooltip:AddAcquisition(40285, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Desecrated Past -- item:131008
BisTooltip:AddAcquisition(40286, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of the Corrupted -- item:131008
BisTooltip:AddAcquisition(40287, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cowl of Vanity -- item:131008
BisTooltip:AddAcquisition(40288, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Spaulders of Incoherence -- item:131008
BisTooltip:AddAcquisition(40289, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Sympathetic Amice -- item:131008
BisTooltip:AddAcquisition(40294, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Riveted Abomination Leggings -- item:131008
BisTooltip:AddAcquisition(40296, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Cover of Silence -- item:131008
BisTooltip:AddAcquisition(40297, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Sabatons of Endurance -- item:131008
BisTooltip:AddAcquisition(40298, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Faceguard of the Succumbed -- item:131008
BisTooltip:AddAcquisition(40299, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Pauldrons of the Abandoned -- item:131008
BisTooltip:AddAcquisition(40300, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Spire of Sunset -- item:131008
BisTooltip:AddAcquisition(40301, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Cincture of Polarity -- item:131008
BisTooltip:AddAcquisition(40302, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Benefactor's Gauntlets -- item:131008
BisTooltip:AddAcquisition(40303, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Wraps of the Persecuted -- item:131008
BisTooltip:AddAcquisition(40304, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Headpiece of Fungal Bloom -- item:131008
BisTooltip:AddAcquisition(40305, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Spaulders of Egotism -- item:131008
BisTooltip:AddAcquisition(40306, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bracers of the Unholy Knight -- item:131008
BisTooltip:AddAcquisition(40315, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Shoulderpads of Secret Arts -- item:131008
BisTooltip:AddAcquisition(40316, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gauntlets of Guiding Touch -- item:131008
BisTooltip:AddAcquisition(40317, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Girdle of Razuvious -- item:131008
BisTooltip:AddAcquisition(40318, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legplates of Double Strikes -- item:131008
BisTooltip:AddAcquisition(40319, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Chestpiece of Suspicion -- item:131008
BisTooltip:AddAcquisition(40320, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Faithful Steel Sabatons -- item:131008
BisTooltip:AddAcquisition(40321, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Idol of the Shooting Star -- item:131008
BisTooltip:AddAcquisition(40322, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Totem of Dueling -- item:131008
BisTooltip:AddAcquisition(40323, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Esteemed Bindings -- item:131008
BisTooltip:AddAcquisition(40324, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bands of Mutual Respect -- item:131008
BisTooltip:AddAcquisition(40325, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bindings of the Expansive Mind -- item:131008
BisTooltip:AddAcquisition(40326, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Boots of Forlorn Wishes -- item:131008
BisTooltip:AddAcquisition(40327, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Girdle of Recuperation -- item:131008
BisTooltip:AddAcquisition(40330, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Bracers of Unrelenting Attack -- item:131008
BisTooltip:AddAcquisition(40331, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Leggings of Failed Escape -- item:131008
BisTooltip:AddAcquisition(40332, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Abetment Bracers -- item:131008
BisTooltip:AddAcquisition(40334, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Burdened Shoulderplates -- item:131008
BisTooltip:AddAcquisition(40343, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Armageddon -- item:131008
BisTooltip:AddAcquisition(40344, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Helm of the Grave -- item:131008
BisTooltip:AddAcquisition(40345, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Broken Promise -- item:131008
BisTooltip:AddAcquisition(40346, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Final Voyage -- item:131008
BisTooltip:AddAcquisition(40347, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Zeliek's Gauntlets -- item:131008
BisTooltip:AddAcquisition(40348, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Damnation -- item:131008
BisTooltip:AddAcquisition(40349, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of Peaceful Death -- item:131008
BisTooltip:AddAcquisition(40350, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 12 } } }, P) -- Urn of Lost Memories -- item:131008
BisTooltip:AddAcquisition(40351, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of the Fatigued Sage -- item:131008
BisTooltip:AddAcquisition(40352, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Leggings of Voracious Shadows -- item:131008
BisTooltip:AddAcquisition(40362, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of Fast Reactions -- item:131008
BisTooltip:AddAcquisition(40363, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Bone-Inlaid Legguards -- item:131008
BisTooltip:AddAcquisition(40365, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Breastplate of Frozen Pain -- item:131008
BisTooltip:AddAcquisition(40366, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Platehelm of the Great Wyrm -- item:131008
BisTooltip:AddAcquisition(40367, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Boots of the Great Construct -- item:131008
BisTooltip:AddAcquisition(40368, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Murder -- item:131008
BisTooltip:AddAcquisition(40369, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Icy Blast Amulet -- item:131008
BisTooltip:AddAcquisition(40370, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Gatekeeper -- item:131008
BisTooltip:AddAcquisition(40371, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Bandit's Insignia -- item:131008
BisTooltip:AddAcquisition(40372, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Rune of Repulsion -- item:131008
BisTooltip:AddAcquisition(40373, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Extract of Necromantic Power -- item:131008
BisTooltip:AddAcquisition(40374, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Cosmic Lights -- item:131008
BisTooltip:AddAcquisition(40375, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Ring of Decaying Beauty -- item:131008
BisTooltip:AddAcquisition(40376, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legwraps of the Defeated Dragon -- item:131008
BisTooltip:AddAcquisition(40377, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Noble Birthright Pauldrons -- item:131008
BisTooltip:AddAcquisition(40378, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Ceaseless Pity -- item:131008
BisTooltip:AddAcquisition(40379, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legguards of the Boneyard -- item:131008
BisTooltip:AddAcquisition(40380, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gloves of Grandeur -- item:131008
BisTooltip:AddAcquisition(40381, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Sympathy -- item:131008
BisTooltip:AddAcquisition(40382, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Soul of the Dead -- item:131008
BisTooltip:AddAcquisition(40383, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Calamity's Grasp -- item:131008
BisTooltip:AddAcquisition(40384, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Betrayer of Humanity -- item:131008
BisTooltip:AddAcquisition(40385, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Envoy of Mortality -- item:131008
BisTooltip:AddAcquisition(40386, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Sinister Revenge -- item:131008
BisTooltip:AddAcquisition(40387, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Boundless Ambition -- item:131008
BisTooltip:AddAcquisition(40388, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Journey's End -- item:131008
BisTooltip:AddAcquisition(40395, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Torch of Holy Fire -- item:131008
BisTooltip:AddAcquisition(40396, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- The Turning Tide -- item:131008
BisTooltip:AddAcquisition(40398, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Leggings of Mortal Arrogance -- item:131008
BisTooltip:AddAcquisition(40399, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Signet of Manifested Pain -- item:131008
BisTooltip:AddAcquisition(40400, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Wall of Terror -- item:131008
BisTooltip:AddAcquisition(40401, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Voice of Reason -- item:131008
BisTooltip:AddAcquisition(40402, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Last Laugh -- item:131008
BisTooltip:AddAcquisition(40403, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Drape of the Deadly Foe -- item:131008
BisTooltip:AddAcquisition(40405, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Cape of the Unworthy Wizard -- item:131008
BisTooltip:AddAcquisition(40410, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Shadow of the Ghoul -- item:131008
BisTooltip:AddAcquisition(40431, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Fury of the Five Flights -- item:131008
BisTooltip:AddAcquisition(40432, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Illustration of the Dragon Soul -- item:131008
BisTooltip:AddAcquisition(40433, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 15 } } }, P) -- Wyrmrest Band -- item:131008
BisTooltip:AddAcquisition(40437, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Concealment Shoulderpads -- item:131008
BisTooltip:AddAcquisition(40438, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Council Chamber Epaulets -- item:131008
BisTooltip:AddAcquisition(40439, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of the Eternal Sentinel -- item:131008
BisTooltip:AddAcquisition(40446, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Dragon Brood Legguards -- item:131008
BisTooltip:AddAcquisition(40451, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Hyaline Helm of the Sniper -- item:131008
BisTooltip:AddAcquisition(40453, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Chestplate of the Great Aspects -- item:131008
BisTooltip:AddAcquisition(40455, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Staff of Restraint -- item:131008
BisTooltip:AddAcquisition(40531, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Mark of Norgannon -- item:131008
BisTooltip:AddAcquisition(40532, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Living Ice Crystals -- item:131008
BisTooltip:AddAcquisition(40539, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Chestguard of the Recluse -- item:131008
BisTooltip:AddAcquisition(40541, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Frosted Adroit Handguards -- item:131008
BisTooltip:AddAcquisition(40543, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Blue Aspect Helm -- item:131008
BisTooltip:AddAcquisition(40549, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Boots of the Renewed Flight -- item:131008
BisTooltip:AddAcquisition(40555, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Mantle of Dissemination -- item:131008
BisTooltip:AddAcquisition(40558, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Arcanic Tramplers -- item:131008
BisTooltip:AddAcquisition(40560, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Leggings of the Wanton Spellcaster -- item:131008
BisTooltip:AddAcquisition(40561, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Leash of Heedless Magic -- item:131008
BisTooltip:AddAcquisition(40562, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Hood of Rationality -- item:131008
BisTooltip:AddAcquisition(40564, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Winter Spectacle Gloves -- item:131008
BisTooltip:AddAcquisition(40566, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Unravelling Strands of Sanity -- item:131008
BisTooltip:AddAcquisition(40588, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Tunic of the Artifact Guardian -- item:131008
BisTooltip:AddAcquisition(40589, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Legplates of Sovereignty -- item:131008
BisTooltip:AddAcquisition(40590, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Elevated Lair Pauldrons -- item:131008
BisTooltip:AddAcquisition(40591, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Melancholy Sabatons -- item:131008
BisTooltip:AddAcquisition(40592, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Boots of Healing Energies -- item:131008
BisTooltip:AddAcquisition(40594, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Spaulders of Catatonia -- item:131008
BisTooltip:AddAcquisition(40602, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Robes of Mutation -- item:131008
BisTooltip:AddAcquisition(40626, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Breastplate of the Lost Protector -- item:131008
BisTooltip:AddAcquisition(40629, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Gauntlets of the Lost Protector -- item:131008
BisTooltip:AddAcquisition(40632, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Crown of the Lost Protector -- item:131008
BisTooltip:AddAcquisition(40635, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Legplates of the Lost Protector -- item:131008
BisTooltip:AddAcquisition(40638, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Mantle of the Lost Protector -- item:131008
BisTooltip:AddAcquisition(44000, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- Dragonstorm Breastplate -- item:131008
BisTooltip:AddAcquisition(44002, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 25 } } }, P) -- The Sanctum's Flowing Vestments -- item:131008
BisTooltip:AddAcquisition(44003, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Upstanding Spaulders -- item:131008
BisTooltip:AddAcquisition(44004, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 19 } } }, P) -- Bountiful Gauntlets -- item:131008
BisTooltip:AddAcquisition(44005, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Pennant Cloak -- item:131008
BisTooltip:AddAcquisition(44006, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Obsidian Greathelm -- item:131008
BisTooltip:AddAcquisition(44007, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Headpiece of Reconciliation -- item:131008
BisTooltip:AddAcquisition(44008, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Unsullied Cuffs -- item:131008
BisTooltip:AddAcquisition(44011, { kind = "VENDOR", cost = { { currency = "Emblem of Ascension", amount = 38 } } }, P) -- Leggings of the Honored -- item:131008

-- Magistrix Ghostel
BisTooltip:AddAcquisition(1500000, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Telestra's Journal -- item:1401732
BisTooltip:AddAcquisition(1500003, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Arcane-Shielded Helm -- item:1401732
BisTooltip:AddAcquisition(1500006, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Bands of Channeled Energy -- item:1401732
BisTooltip:AddAcquisition(1500009, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Spaulders of the Careless Thief -- item:1401732
BisTooltip:AddAcquisition(1500012, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Amulet of Dazzling Light -- item:1401732
BisTooltip:AddAcquisition(1500015, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Hauberk of the Arcane Wraith -- item:1401732
BisTooltip:AddAcquisition(1500018, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Helm of Anomalus -- item:1401732
BisTooltip:AddAcquisition(1500021, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Rift Striders -- item:1401732
BisTooltip:AddAcquisition(1500024, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Band of Frosted Thorns -- item:1401732
BisTooltip:AddAcquisition(1500027, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Girdle of Ice -- item:1401732
BisTooltip:AddAcquisition(1500030, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gloves of the Crystal Gardener -- item:1401732
BisTooltip:AddAcquisition(1500033, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Frozen Forest Kilt -- item:1401732
BisTooltip:AddAcquisition(1500036, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Bulwark of the Noble Protector -- item:1401732
BisTooltip:AddAcquisition(1500039, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Crystal-Infused Tunic -- item:1401732
BisTooltip:AddAcquisition(1500042, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Sphere of Red Dragon's Blood -- item:1401732
BisTooltip:AddAcquisition(1500045, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Dragon Slayer's Sabatons -- item:1401732
BisTooltip:AddAcquisition(1500060, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Wand of the San'layn -- item:1401732
BisTooltip:AddAcquisition(1500063, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Strategist's Belt -- item:1401732
BisTooltip:AddAcquisition(1500066, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Infantry Assault Blade -- item:1401732
BisTooltip:AddAcquisition(1500069, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Battlemap Hide Helm -- item:1401732
BisTooltip:AddAcquisition(1500072, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Dagger of Betrayal -- item:1401732
BisTooltip:AddAcquisition(1500075, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Helmet of the Constructor -- item:1401732
BisTooltip:AddAcquisition(1500078, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Bindings of the Tunneler -- item:1401732
BisTooltip:AddAcquisition(1500081, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Dalronn's Jerkin -- item:1401732
BisTooltip:AddAcquisition(1500084, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Unsmashable Heavy Band -- item:1401732
BisTooltip:AddAcquisition(1500087, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Plunderer's Helmet -- item:1401732
BisTooltip:AddAcquisition(1500090, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Breeches of the Caller -- item:1401732
BisTooltip:AddAcquisition(1500093, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Enraged Feral Staff -- item:1401732
BisTooltip:AddAcquisition(1500108, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Band of Enchanted Growth -- item:1401732
BisTooltip:AddAcquisition(1500111, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Facade Shield of Glyphs -- item:1401732
BisTooltip:AddAcquisition(1500114, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Golden Limb Bands -- item:1401732
BisTooltip:AddAcquisition(1500117, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Stone-Worn Footwraps -- item:1401732
BisTooltip:AddAcquisition(1500120, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Custodian's Chestpiece -- item:1401732
BisTooltip:AddAcquisition(1500123, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Essence of Gossamer -- item:1401732
BisTooltip:AddAcquisition(1500126, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Hollowed Mandible Legplates -- item:1401732
BisTooltip:AddAcquisition(1500129, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Egg Sac Robes -- item:1401732
BisTooltip:AddAcquisition(1500132, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Grotto Mist Gloves -- item:1401732
BisTooltip:AddAcquisition(1500135, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Ring of the Traitor King -- item:1401732
BisTooltip:AddAcquisition(1500138, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Crypt Lord's Deft Blade -- item:1401732
BisTooltip:AddAcquisition(1500141, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Insect Vestments -- item:1401732
BisTooltip:AddAcquisition(1500144, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Chitin Shell Greathelm -- item:1401732
BisTooltip:AddAcquisition(1500159, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- The Interrogator -- item:1401732
BisTooltip:AddAcquisition(1500162, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Scaled Armor of Drakos -- item:1401732
BisTooltip:AddAcquisition(1500165, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Band of Torture -- item:1401732
BisTooltip:AddAcquisition(1500168, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Drakewing Raiments -- item:1401732
BisTooltip:AddAcquisition(1500171, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Cloudstrider's Waraxe -- item:1401732
BisTooltip:AddAcquisition(1500174, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gloves of Radiant Light -- item:1401732
BisTooltip:AddAcquisition(1500177, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Azure Ringmail Leggings -- item:1401732
BisTooltip:AddAcquisition(1500180, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Legplates of the Oculus Guardian -- item:1401732
BisTooltip:AddAcquisition(1500183, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Pendulum of Telluric Currents -- item:1401732
BisTooltip:AddAcquisition(1500186, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Catalytic Bands -- item:1401732
BisTooltip:AddAcquisition(1500189, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Sash of Phantasmal Images -- item:1401732
BisTooltip:AddAcquisition(1500192, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Ancient Dragon Spirit Cape -- item:1401732
BisTooltip:AddAcquisition(1500195, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ley-Guardian's Legguards -- item:1401732
BisTooltip:AddAcquisition(1500198, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Mask of the Watcher -- item:1401732
BisTooltip:AddAcquisition(1500201, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Crown of Unbridled Magic -- item:1401732
BisTooltip:AddAcquisition(1500216, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Echoing Stompers -- item:1401732
BisTooltip:AddAcquisition(1500219, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Silent Spectator Shoulderpads -- item:1401732
BisTooltip:AddAcquisition(1500222, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Sorrowgrave's Breeches -- item:1401732
BisTooltip:AddAcquisition(1500225, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Cuffs of the Trussed Hall -- item:1401732
BisTooltip:AddAcquisition(1500228, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Ring of the Frenzied Wolvar -- item:1401732
BisTooltip:AddAcquisition(1500231, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Massive Spaulders of the Jormungar -- item:1401732
BisTooltip:AddAcquisition(1500234, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ravenous Leggings of the Furbolg -- item:1401732
BisTooltip:AddAcquisition(1500237, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Ferocious Pauldrons of the Rhino -- item:1401732
BisTooltip:AddAcquisition(1500240, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Netherbreath Spellblade -- item:1401732
BisTooltip:AddAcquisition(1500243, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Skadi's Iron Belt -- item:1401732
BisTooltip:AddAcquisition(1500246, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Staff of Wayward Principles -- item:1401732
BisTooltip:AddAcquisition(1500249, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Crenelation Leggings -- item:1401732
BisTooltip:AddAcquisition(1500252, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Meteorite Whetstone -- item:1401732
BisTooltip:AddAcquisition(1500255, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ornamented Plate Regalia -- item:1401732
BisTooltip:AddAcquisition(1500258, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Gold Amulet of Kings -- item:1401732
BisTooltip:AddAcquisition(1500261, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Mantle of Discarded Ways -- item:1401732
BisTooltip:AddAcquisition(1500276, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Nerubian Shield Ring -- item:1401732
BisTooltip:AddAcquisition(1500279, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Brood Plague Helmet -- item:1401732
BisTooltip:AddAcquisition(1500282, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Sprinting Shoulderpads -- item:1401732
BisTooltip:AddAcquisition(1500285, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Elder Headpiece -- item:1401732
BisTooltip:AddAcquisition(1500288, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Necklace of Taldaram -- item:1401732
BisTooltip:AddAcquisition(1500291, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Bonegrinder Breastplate -- item:1401732
BisTooltip:AddAcquisition(1500294, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Flame Sphere Bindings -- item:1401732
BisTooltip:AddAcquisition(1500297, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gauntlets of the Plundering Geist -- item:1401732
BisTooltip:AddAcquisition(1500300, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Titanium Compound Bow -- item:1401732
BisTooltip:AddAcquisition(1500303, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Kilt of the Forgotten One -- item:1401732
BisTooltip:AddAcquisition(1500306, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Staff of Sinister Claws -- item:1401732
BisTooltip:AddAcquisition(1500309, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Greaves of Ancient Evil -- item:1401732
BisTooltip:AddAcquisition(1500324, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Wand of Sseratus -- item:1401732
BisTooltip:AddAcquisition(1500327, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Snake Den Spaulders -- item:1401732
BisTooltip:AddAcquisition(1500330, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Slad'ran's Coiled Cord -- item:1401732
BisTooltip:AddAcquisition(1500333, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Slithering Slippers -- item:1401732
BisTooltip:AddAcquisition(1500336, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Shroud of Moorabi -- item:1401732
BisTooltip:AddAcquisition(1500339, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Fist of the Deity -- item:1401732
BisTooltip:AddAcquisition(1500342, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Mojo Frenzy Greaves -- item:1401732
BisTooltip:AddAcquisition(1500345, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ground Tremor Helm -- item:1401732
BisTooltip:AddAcquisition(1500348, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Bracers of the Divine Elemental -- item:1401732
BisTooltip:AddAcquisition(1500351, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Pauldrons of the Colossus -- item:1401732
BisTooltip:AddAcquisition(1500354, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Helm of Cheated Fate -- item:1401732
BisTooltip:AddAcquisition(1500357, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Living Mojo Belt -- item:1401732
BisTooltip:AddAcquisition(1500360, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Offering of Sacrifice -- item:1401732
BisTooltip:AddAcquisition(1500363, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Grips of the Beast God -- item:1401732
BisTooltip:AddAcquisition(1500366, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Boots of Transformation -- item:1401732
BisTooltip:AddAcquisition(1500369, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Arcane Flame Altar-Garb -- item:1401732
BisTooltip:AddAcquisition(1500384, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Shardling Legguards -- item:1401732
BisTooltip:AddAcquisition(1500387, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- The Prospector's Prize -- item:1401732
BisTooltip:AddAcquisition(1500390, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Spaulders of Krystallus -- item:1401732
BisTooltip:AddAcquisition(1500393, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Sword of Justice -- item:1401732
BisTooltip:AddAcquisition(1500396, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Sabatons of the Ages -- item:1401732
BisTooltip:AddAcquisition(1500399, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Mantle of the Tribunal -- item:1401732
BisTooltip:AddAcquisition(1500402, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Raging Construct Bands -- item:1401732
BisTooltip:AddAcquisition(1500405, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Spark of Life -- item:1401732
BisTooltip:AddAcquisition(1500408, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Sun-Emblazoned Chestplate -- item:1401732
BisTooltip:AddAcquisition(1500411, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Forge Ember -- item:1401732
BisTooltip:AddAcquisition(1500414, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Boots of the Whirling Mist -- item:1401732
BisTooltip:AddAcquisition(1500429, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Legplates of Steel Implants -- item:1401732
BisTooltip:AddAcquisition(1500432, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Bile-Cured Gloves -- item:1401732
BisTooltip:AddAcquisition(1500435, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Spaulders of the Abomination -- item:1401732
BisTooltip:AddAcquisition(1500438, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Belt of Unified Souls -- item:1401732
BisTooltip:AddAcquisition(1500441, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gavel of the Fleshcrafter -- item:1401732
BisTooltip:AddAcquisition(1500444, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Bindings of Dark Will -- item:1401732
BisTooltip:AddAcquisition(1500447, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Necromancer's Amulet -- item:1401732
BisTooltip:AddAcquisition(1500450, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Forgotten Shadow Hood -- item:1401732
BisTooltip:AddAcquisition(1500453, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Mobius Band -- item:1401732
BisTooltip:AddAcquisition(1500456, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Cracked Epoch Grasps -- item:1401732
BisTooltip:AddAcquisition(1500459, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gloves of Distorted Time -- item:1401732
BisTooltip:AddAcquisition(1500462, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Legplates of the Infinite Drakonid -- item:1401732
BisTooltip:AddAcquisition(1500465, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Pendant of the Nathrezim -- item:1401732
BisTooltip:AddAcquisition(1500468, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Pauldrons of Destiny -- item:1401732
BisTooltip:AddAcquisition(1500471, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Mantle of Deceit -- item:1401732
BisTooltip:AddAcquisition(1500474, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Pierce's Pistol -- item:1401732
BisTooltip:AddAcquisition(1500489, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Terrace Defence Boots -- item:1401732
BisTooltip:AddAcquisition(1500492, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Batrider's Cord -- item:1401732
BisTooltip:AddAcquisition(1500495, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Cowl of the Dire Troll -- item:1401732
BisTooltip:AddAcquisition(1500498, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Legs of Physical Regeneration -- item:1401732
BisTooltip:AddAcquisition(1500501, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Cursed Lich Blade -- item:1401732
BisTooltip:AddAcquisition(1500504, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Breastplate of Undeath -- item:1401732
BisTooltip:AddAcquisition(1500507, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Incisor Fragment -- item:1401732
BisTooltip:AddAcquisition(1500510, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Handler's Arm Strap -- item:1401732
BisTooltip:AddAcquisition(1500513, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Savage Wound Wrap -- item:1401732
BisTooltip:AddAcquisition(1500516, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- King Dred's Helm -- item:1401732
BisTooltip:AddAcquisition(1500519, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Cloak of the Enemy -- item:1401732
BisTooltip:AddAcquisition(1500522, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Grips of Sculptured Icicles -- item:1401732
BisTooltip:AddAcquisition(1500525, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Cleric's Linen Shoes -- item:1401732
BisTooltip:AddAcquisition(1500528, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Opposed Stasis Leggings -- item:1401732
BisTooltip:AddAcquisition(1500531, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Spectral Seal of the Prophet -- item:1401732
BisTooltip:AddAcquisition(1500534, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Mojo Masked Crusher -- item:1401732
BisTooltip:AddAcquisition(1500537, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Talisman of Troll Divinity -- item:1401732
BisTooltip:AddAcquisition(1500540, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ziggurat Imprinted Chestguard -- item:1401732
BisTooltip:AddAcquisition(1500555, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Iron Dwarf Smith Pauldrons -- item:1401732
BisTooltip:AddAcquisition(1500558, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Patroller's War-Kilt -- item:1401732
BisTooltip:AddAcquisition(1500561, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Traditionally Dyed Handguards -- item:1401732
BisTooltip:AddAcquisition(1500564, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- The General's Steel Girdle -- item:1401732
BisTooltip:AddAcquisition(1500567, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Shroud of Reverberation -- item:1401732
BisTooltip:AddAcquisition(1500570, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Slag Footguards -- item:1401732
BisTooltip:AddAcquisition(1500573, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Belt of Vivacity -- item:1401732
BisTooltip:AddAcquisition(1500576, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Giant-Hair Woven Gloves -- item:1401732
BisTooltip:AddAcquisition(1500579, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Winged Talisman -- item:1401732
BisTooltip:AddAcquisition(1500582, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Cord of Swirling Winds -- item:1401732
BisTooltip:AddAcquisition(1500585, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Charged-Bolt Grips -- item:1401732
BisTooltip:AddAcquisition(1500588, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Skywall Striders -- item:1401732
BisTooltip:AddAcquisition(1500591, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Lightning Giant Staff -- item:1401732
BisTooltip:AddAcquisition(1500594, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Planetary Helm -- item:1401732
BisTooltip:AddAcquisition(1500597, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Flowing Sash of Order -- item:1401732
BisTooltip:AddAcquisition(1500600, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Ornate Woolen Stola -- item:1401732
BisTooltip:AddAcquisition(1500615, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Necklace of Arcane Spheres -- item:1401732
BisTooltip:AddAcquisition(1500618, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gauntlets of the Water Revenant -- item:1401732
BisTooltip:AddAcquisition(1500621, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Footwraps of Teleportation -- item:1401732
BisTooltip:AddAcquisition(1500624, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Girdle of the Ethereal -- item:1401732
BisTooltip:AddAcquisition(1500627, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Globule Signet -- item:1401732
BisTooltip:AddAcquisition(1500630, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Twin-Headed Boots -- item:1401732
BisTooltip:AddAcquisition(1500633, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- The Key -- item:1401732
BisTooltip:AddAcquisition(1500636, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Lavanthor's Talisman -- item:1401732
BisTooltip:AddAcquisition(1500639, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Mark of the War Prisoner -- item:1401732
BisTooltip:AddAcquisition(1500642, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gauntlets of Capture -- item:1401732
BisTooltip:AddAcquisition(1500645, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Spaulders of the Violet Hold -- item:1401732
BisTooltip:AddAcquisition(1500648, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Cyanigosa's Leggings -- item:1401732
BisTooltip:AddAcquisition(1500660, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Lightning-Charged Gloves -- item:1401732
BisTooltip:AddAcquisition(1500663, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Maiden's Girdle -- item:1401732
BisTooltip:AddAcquisition(1500666, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Woeful Band -- item:1401732
BisTooltip:AddAcquisition(1500669, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Hammer of Grief -- item:1401732
BisTooltip:AddAcquisition(1500678, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Faceguard of the Hammer Clan -- item:1401732
BisTooltip:AddAcquisition(1500681, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Edge of Oblivion -- item:1401732
BisTooltip:AddAcquisition(1500684, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Shadowseeker's Pendant -- item:1401732
BisTooltip:AddAcquisition(1500687, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Subterranean Waterfall Shroud -- item:1401732
BisTooltip:AddAcquisition(1500690, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Amanitar Skullbow -- item:1401732
BisTooltip:AddAcquisition(1500693, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Amulet of the Spell Flinger -- item:1401732
BisTooltip:AddAcquisition(1500696, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Legguards of Swarming Attacks -- item:1401732
BisTooltip:AddAcquisition(1500699, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Silken Bridge Handwraps -- item:1401732
BisTooltip:AddAcquisition(1500702, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Engraved Chestplate of Eck -- item:1401732
BisTooltip:AddAcquisition(1500705, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Helmet of the Shrine -- item:1401732
BisTooltip:AddAcquisition(1500708, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Gorloc Muddy Footwraps -- item:1401732
BisTooltip:AddAcquisition(1500711, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Leggings of the Ruins Dweller -- item:1401732
BisTooltip:AddAcquisition(1500714, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Water-Drenched Robe -- item:1401732
BisTooltip:AddAcquisition(1500717, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- The Obliterator Greaves -- item:1401732
BisTooltip:AddAcquisition(1500720, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Shroud of Darkness -- item:1401732
BisTooltip:AddAcquisition(1500723, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Zuramat's Necklace -- item:1401732
BisTooltip:AddAcquisition(1500726, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Sabatons of Erekem -- item:1401732
BisTooltip:AddAcquisition(1500729, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Cloak of the Gushing Wound -- item:1401732
BisTooltip:AddAcquisition(1500732, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 15 } } }, P) -- Stormstrike Mace -- item:1401732
BisTooltip:AddAcquisition(1500735, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Solitaire of Reflecting Beams -- item:1401732
BisTooltip:AddAcquisition(1500738, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Saliva Corroded Pike -- item:1401732
BisTooltip:AddAcquisition(1500741, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 20 } } }, P) -- Moragg's Chestguard -- item:1401732
BisTooltip:AddAcquisition(1500850, { kind = "VENDOR", cost = { { currency = "Ascended Crest", amount = 12 } } }, P) -- Temple Crystal Fragment -- item:1401732

-- Bistooltip_Scanner EXPORT | LEGENDARY WEAPONS
-- Planned BiS update: 23 annotated item IDs, not acquisition evidence.
-- Preserve the notes below; enable only after sources/prices and rank targets
-- are confirmed. These observations must not erase existing runtime sources.
-- Verified method-only routes from the owner's 2026-09-19 handoff. Specific
-- quest IDs/bosses are still pending; these are not merchant prices.
BisTooltip:AddAcquisition(130025, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(130026, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(132001, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(132003, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(217741, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(130023, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(130031, { kind = "ACTIVITY", label = "Whitemane quest (details pending)" }, P)
BisTooltip:AddAcquisition(131001, { kind = "ACTIVITY", label = "Whitemane drop (boss pending)" }, P)
BisTooltip:AddAcquisition(131002, { kind = "ACTIVITY", label = "Whitemane drop (boss pending)" }, P)
BisTooltip:AddAcquisition(128858, { kind = "ACTIVITY", label = "Whitemane drop (boss pending)" }, P)

-- PLANNED (not a source): BisTooltip:SetAcquisition(128858, { { kind = "VENDOR", cost = {  } } }) -- Embersoul, Scythe of the Cat God -- EMPTY-COST ext=nil nCost=nil | ilvl 245 [BIS T8 feral]
-- PLANNED (not a source): BisTooltip:SetAcquisition(130023, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil | mage   BIS T7-T8 ilvl 232
-- PLANNED (not a source): BisTooltip:SetAcquisition(315003, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil | mage T9 BIS ilvl 258
-- PLANNED (not a source): BisTooltip:SetAcquisition(130025, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil | priest BIS T7-T8 ilvl 232
-- PLANNED (not a source): BisTooltip:SetAcquisition(315015, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil  |priest BIS T9 ilvl 258
-- PLANNED (not a source): BisTooltip:SetAcquisition(130026, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil | druid  BIS T7-T8 ilvl 232
-- PLANNED (not a source): BisTooltip:SetAcquisition(315016, { { kind = "VENDOR", cost = {  } } }) -- Atiesh, Greatstaff of the Guardian -- EMPTY-COST ext=nil nCost=nil | druid BIS T9 ilvl 258



-- PLANNED (not a source): BisTooltip:SetAcquisition(131001, { { kind = "VENDOR", cost = {  } } }) -- Warglaive of Azzinoth -- EMPTY-COST ext=nil nCost=nil - rogue T8 BIS
-- PLANNED (not a source): BisTooltip:SetAcquisition(131002, { { kind = "VENDOR", cost = {  } } }) -- Warglaive of Azzinoth -- EMPTY-COST ext=nil nCost=nil - rogue T8 BIS

-- PLANNED (not a source): BisTooltip:SetAcquisition(130031, { { kind = "VENDOR", cost = {  } } }) -- Armata Strigoi -- EMPTY-COST ext=nil nCost=nil | BIS T7-T8 warrior / paladin
-- PLANNED (not a source): BisTooltip:SetAcquisition(315004, { { kind = "VENDOR", cost = {  } } }) -- Armata Strigoi -- EMPTY-COST ext=nil nCost=nil | BIS T9 warrior / paladin | BIS T10 offhand warrior fury

-- PLANNED (not a source): BisTooltip:SetAcquisition(131004, { { kind = "VENDOR", cost = {  } } }) -- Doomhammer -- EMPTY-COST ext=nil nCost=nil | BIS T8
-- PLANNED (not a source): BisTooltip:SetAcquisition(315008, { { kind = "VENDOR", cost = {  } } }) -- Doomhammer -- EMPTY-COST ext=nil nCost=nil  | BIS T9 upgraded

-- PLANNED (not a source): BisTooltip:SetAcquisition(315006, { { kind = "VENDOR", cost = {  } } }) -- Nightwing  | 258 ilvl staff - mage druid warlock priest  [W8 for dev info development Nightwing or  Atiesh, Greatstaff of the Guardian ilvl 258]

-- PLANNED (not a source): BisTooltip:SetAcquisition(46017, { { kind = "VENDOR", cost = {  } } }) -- Val'anyr, Hammer of Ancient Kings -- EMPTY-COST ext=nil nCost=nil | BIS T8
-- PLANNED (not a source): BisTooltip:SetAcquisition(315009, { { kind = "VENDOR", cost = {  } } }) -- Val'anyr, Hammer of Ancient Kings -- EMPTY-COST ext=nil nCost=nil | BIS T9-T10

if DEFAULT_CHAT_FRAME then
    DEFAULT_CHAT_FRAME:AddMessage("Whitemane Frostmourne loaded")
end


-- PLANNED (not a source): BisTooltip:SetAcquisition(217741, { { kind = "VENDOR", cost = {  } } }) -- Fury of the Sunwell -- EMPTY-COST ext=nil nCost=nil | BIS T10 shield
