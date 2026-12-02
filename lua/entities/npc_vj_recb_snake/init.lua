AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/snake.mdl"
ENT.StartHealth = 30
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE", "CLASS_NEMESIS"}
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_recb_blood_red"
ENT.BloodDecal = "VJ_RECB_Blood_Red"
ENT.HullType = HULL_TINY
ENT.HasMeleeAttack = true
ENT.MeleeAttackDamageType = DMG_POISON
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamage = 10
ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = ACT_DIESIMPLE
ENT.DeathAnimationDecreaseLengthAmount = -1
ENT.DeathCorpseEntityClass = "prop_vj_animatable"
ENT.HasExtraMeleeAttackSounds = true
ENT.DisableFootStepSoundTimer = true
ENT.MainSoundPitch = 100
ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(40, 20, -50),
    FirstP_Bone = "Bone 25",
    FirstP_Offset = Vector(0, 0, 5)
}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key, activator, caller, data)
    if key == "step" then
        self:PlayFootstepSound()
    elseif key == "melee" then
        self:ExecuteMeleeAttack()
    elseif key == "death" then
        VJ.EmitSound(self, "vj_recb/snake/snake_fall.wav", 75, 100)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Snake_Init()
    self.SoundTbl_BeforeMeleeAttack =
        "vj_recb/snake/snake_attack.wav"

    self.SoundTbl_MeleeAttackExtra =
        "vj_recb/snake/snake_bite.wav"

    self.SoundTbl_MeleeAttackMiss = {
        "vj_recb/shared/claw_miss1.wav",
        "vj_recb/shared/claw_miss2.wav"
    }
    self.SoundTbl_Death =
        "vj_recb/snake/snake_die.wav"

    self.SoundTbl_Impact = {
        "vj_recb/shared/hit_flesh1.wav",
        "vj_recb/shared/hit_flesh2.wav",
        "vj_recb/shared/hit_flesh3.wav",
        "vj_recb/shared/hit_flesh4.wav"
    }
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    self:SetCollisionBounds(Vector(10, 10, 5), Vector(-10, -10, 0))
    self:Snake_Init()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MeleeAttackTraceDirection()
    return self:GetForward()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" then
        VJ_RECB_DeathCode(self)
        VJ_RECB_StaticCorpseCheck(self)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnCreateDeathCorpse(dmginfo, hitgroup, corpse)
    corpse:SetMoveType(MOVETYPE_STEP)
    VJ_RECB_ApplyCorpse(self, corpse)
end