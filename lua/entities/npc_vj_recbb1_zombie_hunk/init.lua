include("entities/npc_vj_recbb1_zombie_male/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/zombie_hunk.mdl"
ENT.AnimTbl_MeleeAttack = ACT_MELEE_ATTACK1
ENT.MeleeAttackDistance = 30
ENT.MeleeAttackDamageDistance = 60
ENT.MeleeAttackPlayerSpeed = false
ENT.HasMeleeAttackKnockBack = false
ENT.SoundTbl_MeleeAttackExtra = {
    "vj_recb/zombie/crimsonhead/crimhead_slash.wav",
    "vj_recb/zombie/crimsonhead/crimhead_slash.wav"
}
ENT.SoundTbl_MeleeAttackMiss = {
    "vj_recb/shared/claw_miss1.wav",
    "vj_recb/shared/claw_miss2.wav"
}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    self.SoundTbl_Idle =
        "vj_recb/zombie/b1/male/merc/zom_idle.wav"

    self.SoundTbl_Alert =
        "vj_recb/zombie/b1/male/merc/zom_idle.wav"

    self.SoundTbl_BeforeMeleeAttack =
        "vj_recb/zombie/b1/male/merc/zom_attack.wav"

    self.SoundTbl_Pain =
        "vj_recb/zombie/b1/male/merc/zom_pain.wav"

    self.SoundTbl_Death =
        "vj_recb/zombie/b1/male/merc/zom_die.wav"
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init() return end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttack(status, enemy) return end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttackExecute(status, ent, isProp) return end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo, hitgroup, status) return end