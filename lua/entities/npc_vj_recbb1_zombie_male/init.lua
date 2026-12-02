include("entities/npc_vj_recb_zombie_male/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/zombie.mdl"
ENT.SoundTbl_FootStep = {
    "vj_recb/zombie/b1/footstep1.wav",
    "vj_recb/zombie/b1/footstep2.wav",
    "vj_recb/zombie/b1/footstep3.wav",
    "vj_recb/zombie/b1/footstep4.wav"
}
-- Custom
ENT.Zombie_CanBeKnocked = false

local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init()
    self:SetSkin(math_random(0,5))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    local voice = math_random(1,6)
    if voice == 1 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male1/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male1/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male1/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male1/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male1/zom_die.wav"

    elseif voice == 2 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male2/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male2/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male2/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male2/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male2/zom_die.wav"

    elseif voice == 3 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male3/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male3/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male3/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male3/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male3/zom_die.wav"

    elseif voice == 4 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male4/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male4/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male4/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male4/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male4/zom_die.wav"

    elseif voice == 5 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male5/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male5/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male5/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male5/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male5/zom_die.wav"

    elseif voice == 6 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/b1/male/male6/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b1/male/male6/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/b1/male/male6/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b1/male/male6/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b1/male/male6/zom_die.wav"
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local meleeBite = {"vj_recb/zombie/bite1.wav", "vj_recb/zombie/bite2.wav"}
--
function ENT:OnMeleeAttack(status, enemy)
    if status == "Init" then
        self.AnimTbl_MeleeAttack = ACT_MELEE_ATTACK1
        self.MeleeAttackDamageType = DMG_SLASH
        self.MeleeAttackDamage = 25
        self.HasMeleeAttackKnockBack = true
        self.MeleeAttackPlayerSpeed = true
        self.SoundTbl_MeleeAttackExtra = meleeBite
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo, hitgroup, status) return end