-- Sweet Rain (Rain Yinglong): at each round start every friendly living stack heals val x number of Yinglong (per stack, no resurrection) and fire on friendly stacks goes out (aomChiBurn).
local Base = require("battleEvent/battleEvent")
local G = require("aom-shenzhou:combat/aomChiLib")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onRoundStart(server, battle, unit)
	if not unit:isAlive() or unit:isGhost() then return end
	local amount = (self.val or 10) * unit:getCount()
	local healed, total = {}, 0
	for _, v in ipairs(battle:getUnitsIf(function(v) return v:isAlive() and not v:isGhost() and not v:isTurret() and v:getSide() == unit:getSide() end)) do
		if v:hasBonuses({ type = "AOM_CHI_BURNING" }) then G.unburn(server, battle, v) end
		if v:isLiving() then
			local hp = math.min(amount, v:getMaxHealth() - v:getFirstHPleft())
			if hp > 0 then
				local restored = server:healUnit(battle, v, hp, ENUM.HealLevel.heal, ENUM.HealPower.permanent) or 0      -- 2026-12-13 (QA14): use the amount actually restored by healUnit
				if restored > 0 then healed[#healed + 1] = v; total = total + restored end
			end
		end
	end
	if #healed == 0 then return end
	G.anim(server, battle, healed, G.FX.rain, true)
	if G.real(server) then      -- 2026-12-13 (QA14): no refresh and no battle log during AI simulation
		server:refreshBattleUnits(battle)
		G.log(server, battle, 11, {}, { #healed, total })
	end
end
return Script
