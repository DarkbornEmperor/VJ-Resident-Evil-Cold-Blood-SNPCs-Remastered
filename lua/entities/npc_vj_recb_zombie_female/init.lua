include("entities/npc_vj_recb_zombie_male/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/zombie_female.mdl"
local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    local voice = math_random(1,2)
    if voice == 1 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/female/female1/zof_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/female/female1/zof_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/female/female1/zof_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/female/female1/zof_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/female/female1/zof_die.wav"

    elseif voice == 2 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/female/female2/zof_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/female/female2/zof_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/female/female2/zof_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/female/female2/zof_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/female/female2/zof_die.wav"
    end
end