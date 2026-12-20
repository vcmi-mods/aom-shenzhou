-- Burning (put by G.ignite, hidden): takes val fire damage at each round start; the bonus removes itself when the rounds run out. Stacks immune to fire do not burn.
local Base = require("battleEvent/battleEvent")
local G = require("aom-shenzhou:combat/aomChiLib")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onRoundStart(server, battle, unit)
	if not unit:isAlive() or unit:isGhost() or G.immune(unit, "fire") then return end
	local hp = self.val or 0
	if hp <= 0 then return end
	G.anim(server, battle, { unit }, G.FX.fire, true)
	local name = G.name(unit)      -- 2026-12-13 (QA14): take the name before the damage (singular or plural by the count before the damage)
	local d = G.hurt(server, battle, { { u = unit, hp = hp } })
	if G.real(server) then      -- 2026-12-13 (QA14): no refresh and no battle log during AI simulation
		server:refreshBattleUnits(battle)
		if d > 0 then G.log(server, battle, 5, { name }, { d }) end
	end
end
return Script
