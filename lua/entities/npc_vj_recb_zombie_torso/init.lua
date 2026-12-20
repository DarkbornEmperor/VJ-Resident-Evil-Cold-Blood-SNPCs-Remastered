AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/zombie_torso.mdl"
ENT.StartHealth = 250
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
ENT.MeleeAttackDamage = 25
ENT.MeleeAttackDistance = 25
ENT.MeleeAttackDamageDistance = 40
ENT.HasDeathAnimation = true
ENT.AnimTbl_Death = ACT_DIESIMPLE
ENT.DeathAnimationDecreaseLengthAmount = -1
ENT.DeathCorpseEntityClass = "prop_vj_animatable"
ENT.HasExtraMeleeAttackSounds = true
ENT.DisableFootStepSoundTimer = true
ENT.MainSoundPitch = VJ.SET(95,105)
ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(35, 25, -15),
    FirstP_Bone = "Bip01 Head",
    FirstP_Offset = Vector(10, 0, -30),
}
ENT.SoundTbl_FootStep = {
    "vj_recb/zombie/zom_crawl_leftarm.wav",
    "vj_recb/zombie/zom_crawl_rightarm.wav"
}
ENT.SoundTbl_MeleeAttackExtra = {
    "vj_recb/zombie/bite1.wav",
    "vj_recb/zombie/bite2.wav"
}
ENT.SoundTbl_Impact = {
    "vj_recb/shared/hit_flesh1.wav",
    "vj_recb/shared/hit_flesh2.wav",
    "vj_recb/shared/hit_flesh3.wav",
    "vj_recb/shared/hit_flesh4.wav"
}
-- Custom
ENT.Zombie_IsTorso = false
ENT.Zombie_NextBloodT = 0
ENT.Zombie_CurEnt = NULL
ENT.Zombie_CurEntMoveType = MOVETYPE_WALK

local CurTime = CurTime
local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key, activator, caller, data)
    if key == "step" then
        self:PlayFootstepSound()
    elseif key == "melee" then
        self:ExecuteMeleeAttack()
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    self:SetCollisionBounds(Vector(13, 13, 25), Vector(-13, -13, 0))
    self:SetSurroundingBounds(Vector(80, 80, 150), Vector(-80, -80, 0))
    self:ZombieVoices()
    self:Zombie_Init()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init()
    if self.Zombie_IsTorso then return end
    self:SetBodygroup(0, math_random(0,1))
    self:SetSkin(math_random(0,5))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ZombieVoices()
    local voice = math_random(1,11)
    if voice == 1 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male1/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male1/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male1/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male1/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male1/zom_die.wav"

    elseif voice == 2 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male2/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male2/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male2/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male2/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male2/zom_die.wav"

    elseif voice == 3 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male3/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male3/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male3/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male3/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male3/zom_die.wav"

    elseif voice == 4 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male4/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male4/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male4/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male4/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male4/zom_die.wav"

    elseif voice == 5 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male5/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male5/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male5/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male5/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male5/zom_die.wav"

    elseif voice == 6 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male6/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male6/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male6/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male6/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male6/zom_die.wav"

    elseif voice == 7 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male7/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male7/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male7/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male7/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male7/zom_die.wav"

    elseif voice == 8 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male8/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male8/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male8/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male8/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male8/zom_die.wav"

    elseif voice == 9 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male9/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male9/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male9/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male9/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male9/zom_die.wav"

    elseif voice == 10 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male10/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male10/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male10/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male10/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male10/zom_die.wav"

    elseif voice == 11 then
        self.SoundTbl_Idle =
            "vj_recb/zombie/male/male11/zom_idle.wav"

        self.SoundTbl_Alert =
            "vj_recb/zombie/male/male11/zom_idle.wav"

        self.SoundTbl_BeforeMeleeAttack =
            "vj_recb/zombie/male/male11/zom_attack.wav"

        self.SoundTbl_Pain =
            "vj_recb/zombie/male/male11/zom_pain.wav"

        self.SoundTbl_Death =
            "vj_recb/zombie/male/male11/zom_die.wav"
    end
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
local vecZ50 = Vector(0, 0, -50)
--
function ENT:OnThinkActive()
    local curTime = CurTime()
    if self:IsMoving() && curTime > self.Zombie_NextBloodT then
        local myCenterPos = self:GetPos() + self:OBBCenter()
        local tr = util.TraceLine({start = myCenterPos, endpos = myCenterPos + vecZ50, filter = self})
        local hitPos = tr.HitPos
        local hitNorm = tr.HitNormal
        util.Decal("VJ_RECB_Blood_Red", hitPos + hitNorm, hitPos - hitNorm, self)
        self.Zombie_NextBloodT = curTime + 1
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttackExecute(status, ent, isProp)
   if status == "PreDamage" then
        local curAct = self:GetSequenceActivity(self:GetIdealSequence())
        if self:IsOnFire() then ent:Ignite(math_rand(3,5)) end
        if !isProp && curAct == ACT_MELEE_ATTACK1 then
            local att = self:GetAttachment(self:LookupAttachment("mouth")).Pos
            local myAng = self:GetAngles()
            local bloodParticle = VJ.PICK(ent.BloodParticle)
            if ent.IsVJBaseSNPC && bloodParticle then ParticleEffect(bloodParticle, att, myAng)
            elseif ent.VJ_ID_Living && !ent.IsVJBaseSNPC then ParticleEffect("blood_impact_red_01", att, myAng) end
        end
        if curAct == ACT_MELEE_ATTACK1 then
            if !ent.Zombie_Grappled then
                ent.Zombie_Grappled = true
                if self.Zombie_CurEnt != ent then -- If the grabbed enemy is a new enemy then reset the enemy values
                    self:ResetGrapple()
                    self.Zombie_CurEntMoveType = ent:GetMoveType()
                end
                self.Zombie_CurEnt = ent
                if ent:IsPlayer() or (ent.IsVJBaseSNPC && ent.MovementType == VJ_MOVETYPE_GROUND && !ent.VJ_ID_Boss && !ent.IsVJBaseSNPC_Tank) or (ent:IsNPC() or ent:IsNextBot() && !ent.IsVJBaseSNPC && ent:GetMoveType(MOVETYPE_STEP)) then
                    self:Grapple()
                end
            end
        end
    elseif status == "Miss" then
        self.AttackAnimTime = 0
        self:StopAttacks(false)
        self:PlayAnim(ACT_MELEE_ATTACK_SWING, true, false)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MeleeAttackTraceDirection()
    return self:GetForward()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Grapple()
    local curEnt = self.Zombie_CurEnt
    local ang = self:GetAngles()
    if curEnt.IsVJBaseSNPC then
        curEnt:StopMoving()
        curEnt:SetMoveType(MOVETYPE_NONE)
        curEnt:SetState(VJ_STATE_ONLY_ANIMATION)
        curEnt:ForceSetEnemy(self, true, true)
        curEnt:SetTurnTarget(self, 1)
    end
    if curEnt:IsPlayer() then
        local angleDir = self:EyePos() - curEnt:GetShootPos()
        curEnt:SetMoveType(MOVETYPE_NONE)
        curEnt:SetEyeAngles(angleDir:Angle())
    end
    if (curEnt:IsNPC() or curEnt:IsNextBot()) && !curEnt.IsVJBaseSNPC then
        if !curEnt:IsNextBot() then curEnt:StopMoving() end
        curEnt:SetMoveType(MOVETYPE_NONE)
        curEnt:SetAngles(Angle(ang.x, (self:GetPos() - curEnt:GetPos()):Angle().y, ang.z))
    end
    timer.Create("VJ_RECB_Grapple" .. curEnt:EntIndex(), 0.1, 0, function()
        local curTime = CurTime()
        curEnt = self.Zombie_CurEnt
        if IsValid(curEnt) && self.AttackAnimTime < curTime then
            self:ResetGrapple()
            timer.Remove("VJ_RECB_Grapple" .. curEnt:EntIndex())
        end
    end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetGrapple()
    local curEnt = self.Zombie_CurEnt
    if !IsValid(curEnt) then return end
    curEnt.Zombie_Grappled = false
    //PrintMessage(HUD_PRINTCENTER, "LET ME GO!")
    if curEnt.IsVJBaseSNPC then
        curEnt:SetState()
    end
    curEnt:SetMoveType(self.Zombie_CurEntMoveType) -- Reset the enemy's move type
    curEnt = NULL
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MeleeAttackKnockbackVelocity(ent)
    return self:GetForward() * -150 + self:GetUp() * 10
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
    VJ_RECB_ApplyCorpse(self, corpse)
end