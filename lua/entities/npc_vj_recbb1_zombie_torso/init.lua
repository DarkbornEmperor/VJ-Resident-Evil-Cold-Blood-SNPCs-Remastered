include("entities/npc_vj_recb_zombie_torso/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/zombie_torso.mdl"
local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init()
    self:SetSkin(math_random(0,5))
    self.SoundTbl_FootStep = {
        "vj_recb/zombie/zom_crawl_leftarm.wav",
        "vj_recb/zombie/zom_crawl_rightarm.wav"
    }
    self.SoundTbl_MeleeAttackExtra = {
        "vj_recb/zombie/bite1.wav",
        "vj_recb/zombie/bite2.wav"
    }
    self.SoundTbl_Impact = {
        "vj_recb/shared/hit_flesh1.wav",
        "vj_recb/shared/hit_flesh2.wav",
        "vj_recb/shared/hit_flesh3.wav",
        "vj_recb/shared/hit_flesh4.wav"
    }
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
function ENT:OnMeleeAttackExecute(status, ent, isProp)
   if status == "PreDamage" then
        if self:IsOnFire() then ent:Ignite(math_rand(3,5)) end
        if !isProp && self:GetSequence() == self:LookupSequence("attack2") then
            if ent.IsVJBaseSNPC && VJ.PICK(ent.BloodParticle) then ParticleEffectAttach(VJ.PICK(ent.BloodParticle), PATTACH_POINT_FOLLOW, self, self:LookupAttachment("mouth"))
            elseif ent.VJ_ID_Living && !ent.IsVJBaseSNPC then ParticleEffectAttach("blood_impact_red_01", PATTACH_POINT_FOLLOW, self, self:LookupAttachment("mouth")) end
        end
        if self:GetSequence() == self:LookupSequence("attack2") then
            if !ent.RECB_Grappled then
                ent.RECB_Grappled = true
                if self.RECB_CurEnt != ent then -- If the grabbed enemy is a new enemy then reset the enemy values
                    self:ResetGrapple()
                    self.RECB_CurEntMoveType = ent:GetMoveType()
                end
                self.RECB_CurEnt = ent
                if ent:IsPlayer() or (ent.IsVJBaseSNPC && ent.MovementType == VJ_MOVETYPE_GROUND && !ent.VJ_ID_Boss && !ent.IsVJBaseSNPC_Tank) or (ent:IsNPC() or ent:IsNextBot() && !ent.IsVJBaseSNPC && ent:GetMoveType(MOVETYPE_STEP)) then
                    self:Grapple()
                end
            end
        end
    elseif status == "Miss" then
        if self.Crippled or self:GetSequence() == self:LookupSequence("vomit") then return end
        self.AttackAnimTime = 0
        self:StopAttacks(false)
        self:PlayAnim("flinch", true, false)
    end
end