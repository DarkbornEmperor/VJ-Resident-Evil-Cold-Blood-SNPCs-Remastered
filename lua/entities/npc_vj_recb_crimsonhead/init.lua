AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/zombie_crimsonhead.mdl"
ENT.StartHealth = 325
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE", "CLASS_NEMESIS"}
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_recb_blood_red"
ENT.BloodDecal = "VJ_RECB_Blood_Red"
ENT.HullType = HULL_HUMAN
ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_SMALL_FLINCH
ENT.HasMeleeAttack = true
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamage = 30
ENT.HasDeathAnimation = true
ENT.DeathAnimationDecreaseLengthAmount = -1
ENT.DeathCorpseEntityClass = "prop_vj_animatable"
ENT.HasExtraMeleeAttackSounds = true
ENT.DisableFootStepSoundTimer = true
ENT.BreathSoundLevel = 75
ENT.MainSoundPitch = VJ.SET(95,105)
ENT.BreathSoundPitch = false
ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(40, 25, -50),
    FirstP_Bone = "Bip01 Head",
    FirstP_Offset = Vector(0, 0, 5)
}
ENT.SoundTbl_FootStep = {
    "vj_recb/zombie/footstep1.wav",
    "vj_recb/zombie/footstep2.wav",
    "vj_recb/zombie/footstep3.wav"
}
ENT.SoundTbl_MeleeAttackMiss = {
    "vj_recb/shared/claw_miss1.wav",
    "vj_recb/shared/claw_miss2.wav"
}
ENT.SoundTbl_Impact = {
    "vj_recb/shared/hit_flesh1.wav",
    "vj_recb/shared/hit_flesh2.wav",
    "vj_recb/shared/hit_flesh3.wav",
    "vj_recb/shared/hit_flesh4.wav"
}
-- Custom
ENT.CrimsonHead_HeadHealth = 20
ENT.CrimsonHead_ChestHealth = 30
ENT.CrimsonHead_RArmHealth = 15
ENT.CrimsonHead_LArmHealth = 15
ENT.CrimsonHead_LegHealth = 15
ENT.CrimsonHead_Head_Damaged = false
ENT.CrimsonHead_Chest_Damaged = false
ENT.CrimsonHead_RArm_Damaged = false
ENT.CrimsonHead_LArm_Damaged = false

local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key, activator, caller, data)
    if key == "step" then
        self:PlayFootstepSound()
    /*elseif key == "step_getup" then
        VJ.EmitSound(self, "vj_recb/zombie/footstep" .. math_random(1,3) .. ".wav", 70, 100)*/
    elseif key == "melee" then
        self:ExecuteMeleeAttack()
    elseif key == "death_knee" then
        VJ.EmitSound(self,"vj_recb/zombie/zom_knee.wav",75,100)
    elseif key == "death" then
        VJ.EmitSound(self, "vj_recb/zombie/zom_bodyfall" .. math_random(1,2) .. ".wav", 75, 100)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    -- Getting up animation
    if VJ_CVAR_AI_ENABLED && math_random(1,3) == 1 then
        local anim = VJ.PICK({ACT_SIGNAL1, ACT_GET_UP_STAND})
        timer.Simple(0, function()
            if IsValid(self) then
                self:PlayAnim(anim, true, false)
                self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
            end
        end)
        timer.Simple(VJ.AnimDuration(self, anim), function()
            if IsValid(self) then
                self:SetState()
            end
        end)
    end
    self:ZombieVoices()
    self:CrimsonHead_Init()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CrimsonHead_Init()
    if self:GetModel() == "models/vj_recb/b2/zombie_crimsonhead.mdl" then self:SetBodygroup(0,1) end
    local zombieSkin = math_random(1,2)
    if zombieSkin == 1 then
        self:SetSkin(math_random(0,3))
    elseif zombieSkin == 2 then
        self:SetSkin(math_random(4,5))
        self:SetBodygroup(7, math_random(0,1))
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    local voice = math_random(1,2)
    if voice == 1 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/crimsonhead/crimhead_run.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/crimsonhead/crimhead_alert.wav"

        self.SoundTbl_BeforeMeleeAttack = {
            "vj_recb/zombie/crimsonhead/crimhead_attack1.wav",
            "vj_recb/zombie/crimsonhead/crimhead_attack2.wav"
        }
        self.SoundTbl_MeleeAttackExtra =
            "vj_recb/zombie/crimsonhead/crimhead_slash.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/crimsonhead/crimhead_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/crimsonhead/crimhead_die.wav"

    elseif voice == 2 then
        self.SoundTbl_Breath =
            "vj_recb/zombie/b2/crimsonhead/crimhead_run.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/b2/crimsonhead/crimhead_alert.wav"

        self.SoundTbl_BeforeMeleeAttack = {
            "vj_recb/zombie/b2/crimsonhead/crimhead_attack1.wav",
            "vj_recb/zombie/b2/crimsonhead/crimhead_attack2.wav"
        }
        self.SoundTbl_MeleeAttackExtra =
            "vj_recb/zombie/b2/crimsonhead/crimhead_slash.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/b2/crimsonhead/crimhead_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/b2/crimsonhead/crimhead_die.wav"
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MeleeAttackTraceDirection()
    return self:GetForward()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status == "PostDamage" then
        if GetConVar("VJ_RECB_Dismember"):GetInt() == 0 then return end
        local myHP = self:Health()
        local head = {1} -- Head
        local chest = {2} -- Chest
        local lArm = {4} -- Left Arm
        local rArm = {5} -- Right Arm
        if VJ.HasValue(head, hitgroup) && self:GetModel() != "models/vj_recb/b3/zombie_crimsonhead_researcher.mdl" then
            self.CrimsonHead_HeadHealth = self.CrimsonHead_HeadHealth - dmginfo:GetDamage()
            if !self.CrimsonHead_Head_Damaged && hitgroup == HITGROUP_HEAD && self.CrimsonHead_HeadHealth <= 0 && myHP > 0 then
                self.CrimsonHead_Head_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(chest, hitgroup) then
            self.CrimsonHead_ChestHealth = self.CrimsonHead_ChestHealth - dmginfo:GetDamage()
            if !self.CrimsonHead_Chest_Damaged && hitgroup == HITGROUP_CHEST && self.CrimsonHead_ChestHealth <= 0 && myHP > 0 then
                self.CrimsonHead_Chest_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(lArm, hitgroup) then
            self.CrimsonHead_LArmHealth = self.CrimsonHead_LArmHealth - dmginfo:GetDamage()
            if !self.CrimsonHead_LArm_Damaged && hitgroup == HITGROUP_LEFTARM && self.CrimsonHead_LArmHealth <= 0 && myHP > 0 then
                self.CrimsonHead_LArm_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(rArm, hitgroup) then
            self.CrimsonHead_RArmHealth = self.CrimsonHead_RArmHealth - dmginfo:GetDamage()
            if !self.CrimsonHead_RArm_Damaged && hitgroup == HITGROUP_RIGHTARM && self.CrimsonHead_RArmHealth <= 0 && myHP > 0 then
                self.CrimsonHead_RArm_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Dismember(hitgroup)
    local myBG = self:GetBodygroup(0)
    if hitgroup == HITGROUP_HEAD then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("head")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_neck_break.wav", 75, 100)
        self:SetBodygroup(0,2)
        self:SetBodygroup(1,2)
        self:SetBodygroup(7,0)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_CHEST then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("chest")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if myBG != 2 then self:SetBodygroup(0,0) end
        self:SetBodygroup(4,1)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_LEFTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("larm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if myBG != 2 then self:SetBodygroup(0,0) end
        self:SetBodygroup(6,1)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_RIGHTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rarm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if myBG != 2 then self:SetBodygroup(0,0) end
        self:SetBodygroup(5,1)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_LEFTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("lleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        if myBG != 2 then self:SetBodygroup(0,0) end
        self:SetBodygroup(3,1)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_RIGHTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        if myBG != 2 then self:SetBodygroup(0,0) end
        self:SetBodygroup(2,1)
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local deathHead = {ACT_DIE_HEADSHOT, ACT_DIE_GUTSHOT}
local deathDef = {ACT_DIESIMPLE, ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIEVIOLENT, ACT_DIE_CHESTSHOT, ACT_DIE_GUTSHOT, ACT_DIE_BACKSHOT}
--
function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "DeathAnim" then
        if hitgroup == HITGROUP_HEAD then
            self.AnimTbl_Death = deathHead
        else
            self.AnimTbl_Death = deathDef
        end
        if self.MovementType == VJ_MOVETYPE_STATIONARY then
            self:DoChangeMovementType(VJ_MOVETYPE_GROUND)
        end
    elseif status == "Init" then
        VJ_RECB_DeathCode(self)
        VJ_RECB_StaticCorpseCheck(self)
        if GetConVar("VJ_RECB_Gib"):GetInt() == 0 then return end
        if dmginfo:GetDamageForce():Length() < 800 then return end
        if hitgroup == HITGROUP_HEAD then
            self.HasDeathSounds = false
            ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("head")).Pos, self:GetAngles())
            VJ.EmitSound(self, "vj_recb/zombie/zom_headburst.wav", 75, 100)
            if self:GetModel() == "models/vj_recb/b3/zombie_crimsonhead_researcher.mdl" then
                self:SetBodygroup(1,1)
            else
                self:SetBodygroup(0,0)
                self:SetBodygroup(7,0)
                self:SetBodygroup(1,3)
            end
            if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end

        elseif hitgroup == HITGROUP_CHEST then
            if !self.CrimsonHead_Chest_Damaged then
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_LEFTARM then
            if !self.CrimsonHead_LArm_Damaged then
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_RIGHTARM then
            if !self.CrimsonHead_RArm_Damaged then
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_LEFTLEG then
            if !self.Crippled then
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_RIGHTLEG then
            if !self.Crippled then
                self:Dismember(hitgroup)
            end

            /*if self.HasGibOnDeathEffects then
                local bloodEffect = ents.Create("info_particle_system")
                bloodEffect:SetKeyValue("effect_name", "blood_advisor_pierce_spray")
                bloodEffect:SetPos(self:GetAttachment(self:LookupAttachment("head")).Pos)
                bloodEffect:SetAngles(self:GetAttachment(self:LookupAttachment("head")).Ang)
                bloodEffect:SetParent(self)
                bloodEffect:Fire("SetParentAttachment", "head")
                bloodEffect:Spawn()
                bloodEffect:Activate()
                bloodEffect:Fire("Start", nil, 0)
                bloodEffect:Fire("Kill", nil, 5)
            end*/
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnCreateDeathCorpse(dmginfo, hitgroup, corpse)
    VJ_RECB_ApplyCorpse(self, corpse)
end