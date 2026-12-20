-- Cracking Clay (Terracotta Cavalry): loses val% of its current health at each round start (at least 1). Like the decay of the Egyptian servants.
local Base = require("battleEvent/battleEvent")
local G = require("aom-shenzhou:combat/aomChiLib")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onRoundStart(server, battle, unit)
	if not unit:isAlive() or unit:isGhost() then return end
	local hp = math.max(1, math.floor(unit:getAvailableHealth() * (self.val or 15) / 100))
	G.anim(server, battle, { unit }, G.FX.rot, true)
	local name = G.name(unit)      -- 2026-12-13 (QA14): take the name before the damage (singular or plural by the count before the damage)
	local d = G.hurt(server, battle, { { u = unit, hp = hp } })
	if G.real(server) then      -- 2026-12-13 (QA14): no refresh and no battle log during AI simulation
		server:refreshBattleUnits(battle)
		if d > 0 then G.log(server, battle, 17, { name }, { d }) end
	end
end
return Script
