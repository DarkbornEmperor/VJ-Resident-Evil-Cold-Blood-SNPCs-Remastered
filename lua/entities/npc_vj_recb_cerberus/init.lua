AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/cerberus.mdl"
ENT.StartHealth = 110
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE", "CLASS_NEMESIS"}
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_recb_blood_red"
ENT.BloodDecal = "VJ_RECB_Blood_Red"
ENT.HullType = HULL_HUMAN
ENT.CanTurnWhileMoving = false
ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_SMALL_FLINCH
ENT.HasMeleeAttack = true
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDamage = 30
ENT.MeleeAttackDistance = 25
ENT.HasLeapAttack = true
ENT.AnimTbl_LeapAttack = "jump_window"
ENT.NextLeapAttackTime = 8
ENT.LeapAttackDamageDistance = 50
ENT.LeapAttackDamage = 15
ENT.TimeUntilLeapAttackDamage = 0.4
ENT.LeapAttackExtraTimers = {0.6, 0.8, 1}
ENT.LeapAttackStopOnHit = true
ENT.GibOnDeathFilter = false
ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = ACT_DIESIMPLE
ENT.DeathAnimationDecreaseLengthAmount = -1
ENT.DeathCorpseEntityClass = "prop_vj_animatable"
ENT.HasExtraMeleeAttackSounds = true
ENT.DisableFootStepSoundTimer = true
ENT.MainSoundPitch = VJ.SET(95,105)
ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(30, 25, -30),
    FirstP_Bone = "Bone08",
    FirstP_Offset = Vector(0, 0, 5)
}
ENT.SoundTbl_FootStep = {
    "vj_recb/cerberus/cer_run.wav",
    "vj_recb/cerberus/cer_run2.wav"
}
ENT.SoundTbl_MeleeAttackExtra =
    "vj_recb/cerberus/Bite.wav"

ENT.SoundTbl_MeleeAttackMiss = {
    "vj_recb/shared/claw_miss1.wav",
    "vj_recb/shared/claw_miss2.wav"
}
ENT.SoundTbl_LeapAttackDamage =
    "vj_recb/cerberus/Bite.wav"

ENT.SoundTbl_LeapAttackDamageMiss = {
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
ENT.Cerberus_Sleeping = false
ENT.Cerberus_NextSleepT = 0

local CurTime = CurTime
local math_random = math.random
local math_rand = math.Rand
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key, activator, caller, data)
    if key == "step" then
        self:PlayFootstepSound()
    elseif key == "melee" then
        self:ExecuteMeleeAttack()
    elseif key == "death" then
        VJ.EmitSound(self, "vj_recb/cerberus/cer_bodyfall.wav", 75, 100)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Cerberus_Init()
    self.SoundTbl_Idle =
        "vj_recb/cerberus/cer_growl.wav"

    self.SoundTbl_CombatIdle = {
        "vj_recb/cerberus/cer_bark.wav",
        "vj_recb/cerberus/cer_growl.wav"
    }
    self.SoundTbl_BeforeMeleeAttack =
        "vj_recb/cerberus/cer_bite.wav"

    self.SoundTbl_LeapAttackJump =
        "vj_recb/cerberus/cer_jump.wav"

    self.SoundTbl_CallForHelp =
        "vj_recb/cerberus/cer_howl.wav"

    self.SoundTbl_Pain = {
        "vj_recb/cerberus/cer_pain.wav",
        "vj_recb/cerberus/cer_pain2.wav"
    }
    self.SoundTbl_Death =
        "vj_recb/cerberus/cer_die.wav"
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    local curTime = CurTime()
    self.Cerberus_NextSleepT = curTime + math.Rand(0, 15)
    self:SetCollisionBounds(Vector(15, 15, 40), Vector(-15, -15, 0))
    self:SetSurroundingBounds(Vector(80, 80, 150), Vector(-80, -80, 0))
    self:Cerberus_Init()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_Initialize(ply, controlEnt)
    controlEnt.VJC_Player_DrawHUD = false
    function controlEnt:OnThink()
        local myNPC = self:GetNPC()
        local myCamMode = self:GetCameraMode()
        myNPC:SetArrivalSpeed(9999)
        self.VJC_NPC_CanTurn = myCamMode == 2
        self.VJC_BullseyeTracking = (myNPC:IsMoving() && myCamMode == 1) or myCamMode == 2
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:TranslateActivity(act)
    -- Sleeping
    if act == ACT_IDLE && self.Cerberus_Sleeping then
        return ACT_CROUCHIDLE
    end
    return self.BaseClass.TranslateActivity(self, act)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnThinkActive()
    if GetConVar("VJ_RECB_CerberusSleep"):GetInt() == 0 or self.VJ_Controlled or self:GetModel() == "models/vj_recb/b3/dog.mdl" then return end
    -- Sleep system
    local curTime = CurTime()
    if !self.Alerted && !IsValid(self.EnemyData.Target) && !self:IsMoving() && curTime > self.Cerberus_NextSleepT && !self.Cerberus_Sleeping && !self:IsBusy() then
        local sleepTime = math_rand(15,30) -- How long it should sleep
        self.Cerberus_Sleeping = true
        self:PlayAnim(ACT_CROUCH, true, false)
        self:SetState(VJ_STATE_ONLY_ANIMATION, sleepTime)
        timer.Simple(sleepTime, function() -- Reset after sleepTime expires
            if IsValid(self) && self.Cerberus_Sleeping then
                curTime = CurTime()
                self.Cerberus_Sleeping = false
                self:PlayAnim(ACT_STAND, true, false)
                self.Cerberus_NextSleepT = curTime + math_rand(15,45)
            end
        end)
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAlert(ent)
    if self.Cerberus_Sleeping then -- Wake up if sleeping and play a special alert animation
        local curTime = CurTime()
        if self:GetState() == VJ_STATE_ONLY_ANIMATION then self:SetState() end
        self.Cerberus_Sleeping = false
        self:PlayAnim(ACT_STAND, true, false)
        self.Cerberus_NextSleepT = curTime + 20
        if !VJ.AnimExists(self, ACT_SIGNAL1) then return end
    elseif math_random(1,2) == 1 then
        self:PlayAnim(ACT_SIGNAL1, true, false, true)
        self.SoundTbl_Alert = "vj_recb/cerberus/cer_alert.wav"
    else
        self:PlayAnim(ACT_SIGNAL2, true, false, true)
        self.SoundTbl_Alert = "vj_recb/cerberus/cer_growl.wav"
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnCallForHelp(ally)
    if self:IsBusy() or self.Cerberus_Sleeping or !VJ.AnimExists(self, ACT_SIGNAL2) then return end
    self:PlayAnim(ACT_SIGNAL2, true, false, true)
end
-----------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnResetEnemy()
    self.Cerberus_NextSleepT = CurTime() + math.Rand(15, 45)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MeleeAttackTraceDirection()
    return self:GetForward()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnLeapAttack(status, enemy)
    if status == "Jump" then
        return VJ.CalculateTrajectory(self, NULL, "Curve", self:GetPos() + self:OBBCenter(), self.EnemyData.Target:EyePos(), 1) + self:GetForward() * 80 - self:GetUp() * 30
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local deathHead = {ACT_DIE_HEADSHOT, ACT_DIE_GUTSHOT}
local deathDef = {ACT_DIESIMPLE, ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIEVIOLENT, ACT_DIE_CHESTSHOT, ACT_DIE_GUTSHOT, ACT_DIE_BACKSHOT}
--
function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" then
        VJ_RECB_DeathCode(self)
        VJ_RECB_StaticCorpseCheck(self)
    elseif status == "DeathAnim" && self:GetModel() == "models/vj_recb/b2/cerberus.mdl" then
        if hitgroup == HITGROUP_HEAD then
            self.AnimTbl_Death = deathHead
        else
            self.AnimTbl_Death = deathDef
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Dismember(hitgroup)
    local myBG = self:GetBodygroup(0)
    local myAng = self:GetAngles()
    if hitgroup == HITGROUP_LEFTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("larm")).Pos, myAng)
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
    elseif hitgroup == HITGROUP_RIGHTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rarm")).Pos, myAng)
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
    elseif hitgroup == HITGROUP_LEFTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("lleg")).Pos, myAng)
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
    elseif hitgroup == HITGROUP_RIGHTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rleg")).Pos, myAng)
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HandleGibOnDeath(dmginfo, hitgroup)
    if GetConVar("VJ_RECB_Gib"):GetInt() == 0 then return end
    if dmginfo:GetDamageForce():Length() < 800 then return end
    local myMDL = self:GetModel()
    if hitgroup == HITGROUP_HEAD && myMDL != "models/vj_recb/b1/cerberus.mdl" then
        self.HasDeathSounds = false
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("head")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_headburst.wav", 75, 100)
        if myMDL == "models/vj_recb/b3/dog.mdl" then
            self:SetBodygroup(1,1)
        else
            self:SetBodygroup(0,1)
        end
        self:RemoveAllDecals()
    end
    if myMDL == "models/vj_recb/b3/dog.mdl" then
        if hitgroup == HITGROUP_LEFTARM then
            self:RemoveAllDecals()
            self:SetBodygroup(2,1)
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_RIGHTARM then
            self:RemoveAllDecals()
            self:SetBodygroup(4,1)
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_LEFTLEG then
            self:RemoveAllDecals()
            self:SetBodygroup(3,1)
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_RIGHTLEG then
            self:RemoveAllDecals()
            self:SetBodygroup(5,1)
            self:Dismember(hitgroup)
        end
    end
    return true, {AllowAnim = true, AllowCorpse = true, AllowSound = false}
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnCreateDeathCorpse(dmginfo, hitgroup, corpse)
    VJ_RECB_ApplyCorpse(self, corpse)
end