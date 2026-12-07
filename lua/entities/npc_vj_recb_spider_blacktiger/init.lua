include("entities/npc_vj_recb_spider_giant/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/black_tiger.mdl"
ENT.StartHealth = 800
ENT.VJ_ID_Boss = true
ENT.MeleeAttackDistance = 80
ENT.MeleeAttackDamageDistance = 160
ENT.HasSoundTrack = true
    ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(-40, 25, -25),
    FirstP_Bone = "Joint 15",
    FirstP_Offset = Vector(0, 0, 5)
}
ENT.SoundTbl_SoundTrack =
    "vj_recb/mapspawner/spidersrevenge.wav"

local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PreInit()
    if GetConVar("VJ_RECB_BossMusic"):GetInt() == 0 then
        self.HasSoundTrack = false
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local baseInit = ENT.Init
--
function ENT:Init()
    baseInit(self)
    self:SetCollisionBounds(Vector(60, 60, 70), Vector(-60, -60, 0))
    self:SetSurroundingBounds(Vector(100, 100, 150), Vector(-100, -100, 0))
end