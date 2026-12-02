include("entities/npc_vj_recbb1_zombie_male/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/zombie_female.mdl"
local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    self.SoundTbl_Idle =
        "vj_recb/zombie/b1/female/zof_idle.wav"

    self.SoundTbl_Alert =
        "vj_recb/zombie/b1/female/zof_idle.wav"

    self.SoundTbl_BeforeMeleeAttack =
        "vj_recb/zombie/b1/female/zof_attack.wav"

    self.SoundTbl_Pain =
        "vj_recb/zombie/b1/female/zof_pain.wav"

    self.SoundTbl_Death =
        "vj_recb/zombie/b1/female/zof_die.wav"
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init()
    self:SetSkin(math_random(0,2))
end