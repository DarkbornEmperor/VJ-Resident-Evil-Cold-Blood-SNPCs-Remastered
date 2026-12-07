include("entities/npc_vj_recb_spider_giant/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b3/giantspider_smaller.mdl"
ENT.StartHealth = 130
ENT.MeleeAttackDistance = 50
ENT.MeleeAttackDamageDistance = 70
---------------------------------------------------------------------------------------------------------------------------------------------
local baseInit = ENT.Init
--
function ENT:Init()
    baseInit(self)
    self:SetCollisionBounds(Vector(60, 60, 70), Vector(-60, -60, 0))
end