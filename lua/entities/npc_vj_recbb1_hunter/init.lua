include("entities/npc_vj_recb_hunter/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/hunter.mdl"
ENT.TimeUntilLeapAttackDamage = 0.7
ENT.TimeUntilLeapAttackVelocity = 0.3
ENT.LeapAttackExtraTimers = false
ENT.SoundTbl_FootStep = {
    "vj_recb/hunter/b3/hu_run.wav",
    "vj_recb/hunter/b3/hu_walk.wav"
}
ENT.SoundTbl_MeleeAttackExtra =
    "vj_recb/hunter/b3/hu_slash.wav"

ENT.SoundTbl_MeleeAttackMiss =
    "vj_recb/hunter/b3/hu_miss.wav"

ENT.SoundTbl_LeapAttackDamage =
    "vj_recb/hunter/b3/hu_slash.wav"

ENT.SoundTbl_LeapAttackDamageMiss =
    "vj_recb/hunter/b3/hu_miss.wav"
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Hunter_Init()
    self.SoundTbl_LeapAttackJump =
        "vj_recb/hunter/b3/hu_jump.wav"

    self.SoundTbl_Pain =
        "vj_recb/hunter/b3/hu_pain.wav"

    self.SoundTbl_Death =
        "vj_recb/hunter/b3/hu_die.wav"
end