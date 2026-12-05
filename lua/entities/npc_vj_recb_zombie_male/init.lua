AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/zombie.mdl"
ENT.StartHealth = 250
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE", "CLASS_NEMESIS"}
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.BloodParticle = "vj_recb_blood_red"
ENT.BloodDecal = "VJ_RECB_Blood_Red"
ENT.HullType = HULL_HUMAN
ENT.CanFlinch = true
ENT.AnimTbl_Flinch = ACT_SMALL_FLINCH
ENT.HasMeleeAttack = true
ENT.TimeUntilMeleeAttackDamage = false
ENT.MeleeAttackDistance = 25
ENT.MeleeAttackDamageDistance = 40
ENT.HasDeathAnimation = true
ENT.DeathAnimationDecreaseLengthAmount = -1
ENT.DeathCorpseEntityClass = "prop_vj_animatable"
ENT.HasExtraMeleeAttackSounds = true
ENT.DisableFootStepSoundTimer = true
ENT.MainSoundPitch = VJ.SET(95,105)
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
ENT.SoundTbl_Impact = {
    "vj_recb/shared/hit_flesh1.wav",
    "vj_recb/shared/hit_flesh2.wav",
    "vj_recb/shared/hit_flesh3.wav",
    "vj_recb/shared/hit_flesh4.wav"
}
-- Custom
ENT.Zombie_IsBeta = false
ENT.Zombie_CanBeKnocked = true
ENT.Zombie_Grappled = false
ENT.Zombie_HasBeenKnocked = false
ENT.Zombie_Crippled = false
ENT.Zombie_CanTorsoGib = false
ENT.Zombie_TorsoGibbed = false
ENT.Zombie_TorsoClass = false
ENT.Zombie_TorsoModel = false
ENT.Zombie_HeadHealth = 20
ENT.Zombie_ChestHealth = 30
ENT.Zombie_RArmHealth = 15
ENT.Zombie_LArmHealth = 15
ENT.Zombie_LegHealth = 15
ENT.Zombie_Head_Damaged = false
ENT.Zombie_Chest_Damaged = false
ENT.Zombie_RArm_Damaged = false
ENT.Zombie_LArm_Damaged = false
ENT.Zombie_HeadBG = false
ENT.Zombie_HeadBGGib = false
ENT.Zombie_ChestBG = false
ENT.Zombie_LArmBG = false
ENT.Zombie_RArmBG = false
ENT.Zombie_LLegBG = false
ENT.Zombie_LLegBG = false
ENT.Zombie_NextKnockTimeT = 0
ENT.Zombie_CurEnt = NULL
ENT.Zombie_CurEntMoveType = MOVETYPE_WALK

local ACT_HOP;

local CurTime = CurTime
local math_random = math.random
local math_rand = math.Rand
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key, activator, caller, data)
    if key == "step" then
        self:PlayFootstepSound()
    /*elseif key == "step_getup" then
        VJ.EmitSound(self, "vj_recb/zombie/footstep" .. math_random(1,3) .. ".wav", 70, 100)*/
    elseif key == "melee" then
        self.MeleeAttackDamageDistance = 40
        self:ExecuteMeleeAttack()
    elseif key == "vomit" then
        self.MeleeAttackDamageDistance = 60
        self:ExecuteMeleeAttack()
        VJ.EmitSound(self, "vj_recb/zombie/vomit.wav", 75, 100)
        ParticleEffect("vj_recb_vomit", self:GetAttachment(self:LookupAttachment("mouth")).Pos, self:GetAngles())
    elseif key == "death_knee" then
        VJ.EmitSound(self, "vj_recb/zombie/zom_knee.wav", 75, 100)
    elseif key == "death" then
        VJ.EmitSound(self, "vj_recb/zombie/zom_bodyfall" .. math_random(1,2) .. ".wav", 75, 100)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    -- Getting up animation
    if VJ_CVAR_AI_ENABLED && math_random(1,3) == 1 then
        local anim = VJ.PICK({ACT_STAND, ACT_SIGNAL1, ACT_HOP, ACT_GET_UP_STAND})
        timer.Simple(0, function()
            if IsValid(self) then
                if VJ.AnimExists(self, ACT_STAND) then
                    self:PlayAnim(anim, true, false)
                else
                    self:PlayAnim(ACT_SIGNAL1, true, false)
                end
                self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
            end
        end)
        timer.Simple(VJ.AnimDuration(self, (VJ.AnimExists(self, ACT_STAND) && anim) or ACT_SIGNAL1), function()
            if IsValid(self) then
                self:SetState()
            end
        end)
    end
    local myMDL = self:GetModel()
    if myMDL == "models/vj_recb/b2/zombie.mdl" or myMDL == "models/vj_recb/b3/zombie_researcher.mdl" then
        if myMDL == "models/vj_recb/b2/zombie.mdl" then
            self.Zombie_CanTorsoGib = true
            self.Zombie_TorsoClass = "npc_vj_recb_zombie_torso"
        end
        self.Zombie_HeadBG = 1
        self.Zombie_HeadBGGib = 3
        self.Zombie_ChestBG = 4
        self.Zombie_LArmBG = 6
        self.Zombie_RArmBG = 5
        self.Zombie_LLegBG = 3
        self.Zombie_RLegBG = 2
    elseif myMDL == "models/vj_recb/b2/zombie_female.mdl" then
        self.Zombie_HeadBG = 1
        self.Zombie_HeadBGGib = 1
        self.Zombie_ChestBG = false
        self.Zombie_LArmBG = 5
        self.Zombie_RArmBG = 4
        self.Zombie_LLegBG = 3
        self.Zombie_RLegBG = 2
    elseif myMDL == "models/vj_recb/b2/zombie_soldier.mdl" then
        self.Zombie_HeadBG = 1
        self.Zombie_HeadBGGib = 5
        self.Zombie_ChestBG = false
        self.Zombie_LArmBG = 6
        self.Zombie_RArmBG = 5
        self.Zombie_LLegBG = 4
        self.Zombie_RLegBG = 3
    elseif myMDL == "models/vj_recb/b1/zombie.mdl" then
        self.Zombie_IsBeta = true
        self.Zombie_CanTorsoGib = true
        self.Zombie_TorsoClass = "npc_vj_recbb1_zombie_torso"
        self.Zombie_HeadBG = 0
        self.Zombie_HeadBGGib = 1
    elseif myMDL == "models/vj_recb/b1/zombie_female.mdl" then
        self.Zombie_IsBeta = true
        self.Zombie_HeadBG = 0
        self.Zombie_HeadBGGib = 1
    elseif myMDL == "models/vj_recb/b1/zombie_hunk.mdl" then
        self.Zombie_IsBeta = true
    end

    ACT_HOP = util.GetActivityIDByName("ACT_HOP")

    self:ZombieVoices()
    self:Zombie_Init()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Zombie_Init()
    //self:SetBodygroup(0,1)
    local zombieSkin = math_random(1,2)
    if zombieSkin == 1 then
        self:SetSkin(math_random(0,3))
    elseif zombieSkin == 2 && math_random(1,3) == 1 then
        self:SetSkin(math_random(4,5))
        self:SetBodygroup(7, math_random(0,1))
    end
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
local crawlAnims = {ACT_WALK_HURT, ACT_RUN_HURT}
--
function ENT:TranslateActivity(act)
    if act == ACT_IDLE && self.Zombie_HasBeenKnocked then
        return ACT_IDLE_RELAXED
    end
    if self.Zombie_Crippled then
        if act == ACT_IDLE then
            return ACT_IDLE_HURT
        elseif act == ACT_WALK or act == ACT_RUN then
            return self:ResolveAnimation(crawlAnims)
        end
    end
    return self.BaseClass.TranslateActivity(self, act)
end
---------------------------------------------------------------------------------------------------------------------------------------------
local meleeBite = {"vj_recb/zombie/bite1.wav", "vj_recb/zombie/bite2.wav"}
--
function ENT:OnMeleeAttack(status, enemy)
    if status == "Init" then
        if self.Zombie_Crippled then
            self.AnimTbl_MeleeAttack = ACT_SPECIAL_ATTACK1
            self.SoundTbl_MeleeAttackExtra = meleeBite
            return
        end
        if math_random(1,3) == 1 then
            self.AnimTbl_MeleeAttack = ACT_MELEE_ATTACK2
            self.MeleeAttackDamageType = DMG_ACID
            self.MeleeAttackDamage = 20
            self.SoundTbl_MeleeAttackExtra = "vj_recb/zombie/vomit_floor.wav"
        else
            self.AnimTbl_MeleeAttack = ACT_MELEE_ATTACK1
            self.MeleeAttackDamageType = DMG_SLASH
            self.MeleeAttackDamage = 25
            self.SoundTbl_MeleeAttackExtra = meleeBite
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttackExecute(status, ent, isProp)
   if status == "PreDamage" then
        local curAct = self:GetSequenceActivity(self:GetIdealSequence())
        if self:IsOnFire() then ent:Ignite(math_rand(3,5)) end
        if !isProp && (curAct == ACT_MELEE_ATTACK1 or curAct == ACT_SPECIAL_ATTACK1) then
            local att = self:GetAttachment(self:LookupAttachment("mouth")).Pos
            local myAng = self:GetAngles()
            local bloodParticle = VJ.PICK(ent.BloodParticle)
            if ent.IsVJBaseSNPC && bloodParticle then ParticleEffect(bloodParticle, att, myAng)
            elseif ent.VJ_ID_Living && !ent.IsVJBaseSNPC then ParticleEffect("blood_impact_red_01", att, myAng) end
        end
        if curAct == ACT_MELEE_ATTACK1 or curAct == ACT_SPECIAL_ATTACK1 then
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
        if self.Zombie_Crippled or self:GetSequenceActivity(self:GetIdealSequence()) == ACT_MELEE_ATTACK2 or self:GetModel() == "models/vj_recb/b1/zombie_hunk.mdl" then return end
        self.AttackAnimTime = 0
        self:StopAttacks(false)
        self:PlayAnim((self.Zombie_IsBeta && ACT_SMALL_FLINCH) or ACT_MELEE_ATTACK_SWING, true, false)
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
function ENT:OnFlinch(dmginfo, hitgroup, status)
    if status == "Init" then
        return self.Zombie_Crippled or self:GetState() == VJ_STATE_ONLY_ANIMATION_NOATTACK -- If we are doing certain activities then DO NOT flinch!
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo, hitgroup, status)
    local curTime = CurTime()
    local animTime = VJ.AnimDuration(self, self:GetSequenceName(self:GetSequence()))
    if status == "PostDamage" then
        if self.Zombie_CanBeKnocked && !self.Zombie_HasBeenKnocked && math_random(1,14) == 1 && curTime > self.Zombie_NextKnockTimeT && !self.Zombie_Crippled && self:Health() > 0 then
            self:PlayAnim(ACT_ARM, true, false)
            self.HasPoseParameterLooking = false
            self.Zombie_HasBeenKnocked = true
            self.Zombie_CanBeKnocked = false
            self.HasIdleSounds = false
            self.EnemyDetection = false
            self:AddFlags(FL_NOTARGET)
            self:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)

            timer.Simple(math_rand(GetConVar("VJ_RECB_Zombie_GetUpTime1"):GetInt(), GetConVar("VJ_RECB_Zombie_GetUpTime2"):GetInt()), function()
                if IsValid(self) && !self.Dead then
                    if !self.Zombie_Crippled then
                        self:PlayAnim(ACT_HOP, true, false)
                        animTime = VJ.AnimDuration(self, ACT_HOP)
                    elseif self.Zombie_Crippled then
                        self:PlayAnim(ACT_SPECIAL_ATTACK1, true, false)
                        animTime = VJ.AnimDuration(self, ACT_SPECIAL_ATTACK1)
                    end
                    self.HasPoseParameterLooking = true
                    self.Zombie_HasBeenKnocked = false
                    self.Zombie_CanBeKnocked = true
                    self.HasIdleSounds = true
                    self.EnemyDetection = true
                    self:RemoveFlags(FL_NOTARGET)
                    self.Zombie_NextKnockTimeT = curTime + math_rand(5,10)
                    timer.Simple(animTime, function() if IsValid(self) then self:SetState() end end)
                end
            end)
        end
        if GetConVar("VJ_RECB_Dismember"):GetInt() == 0 then return end
        if !self.Zombie_Crippled then
            local legs = {6,7}
            if VJ.HasValue(legs, hitgroup) && self.Zombie_LLegBG != false && self.Zombie_RLegBG != false then
                self.Zombie_LegHealth = self.Zombie_LegHealth - dmginfo:GetDamage()
                if self.Zombie_LegHealth <= 0 && self:Health() > 0 then
                    self.Zombie_Crippled = true
                    if hitgroup == HITGROUP_LEFTLEG or hitgroup == HITGROUP_RIGHTLEG then
                        self:Dismember(hitgroup)
                    end
                    self:PlayAnim(ACT_FLINCH_PHYSICS, true, false)
                    self:Cripple()
                end
            end
        end
        local myHP = self:Health()
        local myMDL = self:GetModel()
        local head = {1} -- Head
        local chest = {2} -- Chest
        local lArm = {4} -- Left Arm
        local rArm = {5} -- Right Arm
        if VJ.HasValue(head, hitgroup) && self.Zombie_HeadBG != false && (myMDL == "models/vj_recb/b2/zombie.mdl" or myMDL == "models/vj_recb/b3/zombie_researcher.mdl") then
            self.Zombie_HeadHealth = self.Zombie_HeadHealth - dmginfo:GetDamage()
            if !self.Zombie_Head_Damaged && hitgroup == HITGROUP_HEAD && self.Zombie_HeadHealth <= 0 && myHP > 0 then
                self.Zombie_Head_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(chest, hitgroup) && self.Zombie_ChestBG != false then
            self.Zombie_ChestHealth = self.Zombie_ChestHealth - dmginfo:GetDamage()
            if !self.Zombie_Chest_Damaged && hitgroup == HITGROUP_CHEST && self.Zombie_ChestHealth <= 0 && myHP > 0 then
                self.Zombie_Chest_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(lArm, hitgroup) && self.Zombie_LArmBG != false then
            self.Zombie_LArmHealth = self.Zombie_LArmHealth - dmginfo:GetDamage()
            if !self.Zombie_LArm_Damaged && hitgroup == HITGROUP_LEFTARM && self.Zombie_LArmHealth <= 0 && myHP > 0 then
                self.Zombie_LArm_Damaged = true
                dmginfo:SetDamageCustom(VJ.DMG_FORCE_FLINCH)
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(rArm, hitgroup) && self.Zombie_RArmBG != false then
            self.Zombie_RArmHealth = self.Zombie_RArmHealth - dmginfo:GetDamage()
            if !self.Zombie_RArm_Damaged && hitgroup == HITGROUP_RIGHTARM && self.Zombie_RArmHealth <= 0 && myHP > 0 then
                self.Zombie_RArm_Damaged = true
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
        if !self.Zombie_IsBeta then
            self:SetBodygroup(0,2)
            self:SetBodygroup(self.Zombie_HeadBG, 2)
            self:SetBodygroup(7,0)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_CHEST then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("chest")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if !self.Zombie_IsBeta then
            if myBG != 2 then self:SetBodygroup(0,0) end
            self:SetBodygroup(self.Zombie_ChestBG, 1)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_LEFTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("larm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if !self.Zombie_IsBeta then
            if myBG != 2 then self:SetBodygroup(0,0) end
            self:SetBodygroup(self.Zombie_LArmBG, 1)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_RIGHTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rarm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        if !self.Zombie_IsBeta then
            if myBG != 2 then self:SetBodygroup(0,0) end
            self:SetBodygroup(self.Zombie_RArmBG, 1)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_LEFTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("lleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        if !self.Zombie_IsBeta then
            if myBG != 2 then self:SetBodygroup(0,0) end
            self:SetBodygroup(self.Zombie_LLegBG, 1)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    elseif hitgroup == HITGROUP_RIGHTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        if !self.Zombie_IsBeta then
            if myBG != 2 then self:SetBodygroup(0,0) end
            self:SetBodygroup(self.Zombie_RLegBG, 1)
        end
        if self.DeathAnimationCodeRan or !self.Dead then self:RemoveAllDecals() end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Cripple()
    self:SetHullType(HULL_TINY)
    self:SetCollisionBounds(Vector(13, 13, 25), Vector(-13, -13, 0))
    self.ControllerParams = {
        CameraMode = 1,
        ThirdP_Offset = Vector(30, 25, -15),
        FirstP_Bone = "Bip01 Head",
        FirstP_Offset = Vector(10, 0, -30)
    }
    self.SoundTbl_FootStep =
        "vj_recb/zombie/crawl.wav"
end
---------------------------------------------------------------------------------------------------------------------------------------------
local angDef = Angle()
local vecZ20 = Vector(0, 0, -20)
local deathHead = {ACT_DIE_HEADSHOT, ACT_DIE_GUTSHOT}
local deathBeta = {ACT_DIESIMPLE, ACT_DIEFORWARD, ACT_DIE_GUTSHOT}
local deathDef = {ACT_DIESIMPLE, ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIEVIOLENT, ACT_DIE_CHESTSHOT, ACT_DIE_GUTSHOT, ACT_DIE_BACKSHOT}
--
function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "DeathAnim" then
        if hitgroup == HITGROUP_HEAD then
            self.AnimTbl_Death = deathHead
        elseif self.Zombie_IsBeta then
            self.AnimTbl_Death = deathBeta
        else
            self.AnimTbl_Death = deathDef
        end
        if self.Zombie_Crippled then
            self.AnimTbl_Death = ACT_DIE_BACKSIDE
        elseif self.Zombie_HasBeenKnocked then
            self.AnimTbl_Death = ACT_DIE_FRONTSIDE
        end
    elseif status == "Init" then
        self:ResetGrapple()
        VJ_RECB_DeathCode(self)
        VJ_RECB_StaticCorpseCheck(self)
        if GetConVar("VJ_RECB_Gib"):GetInt() == 0 then return end
        if math_random(1,2) == 1 && self.Zombie_CanTorsoGib && !self.Zombie_TorsoGibbed && !self.Zombie_HasBeenKnocked && !self.Zombie_Crippled && (dmginfo:IsExplosionDamage() or (dmginfo:IsDamageType(DMG_SLASH) && dmginfo:GetDamageForce():Length() > 800)) then
            self.Zombie_TorsoGibbed = true
            self.HasDeathSounds = false
            self:SetBodygroup(0, (self.Zombie_IsBeta && 5) or 1)
            if !self.Zombie_IsBeta then
                self:SetBodygroup(self.Zombie_HeadBG, 3)
                self:SetBodygroup(self.Zombie_ChestBG, 1)
                self:SetBodygroup(self.Zombie_LArmBG, 1)
                self:SetBodygroup(self.Zombie_RArmBG, 1)
                self:SetBodygroup(7,0)
            end
            VJ.EmitSound(self, "vj_recb/zombie/zom_headburst.wav", 75, 100)
            if self.DeathAnimationCodeRan then self:RemoveAllDecals() end

            local att = self:GetAttachment(self:LookupAttachment("torso"))
            local myAng = self:GetAngles()
            ParticleEffect("vj_recb_blood_red_large", att.Pos, myAng)
            local torso = ents.Create(self.Zombie_TorsoClass)
            torso:SetSkin(self:GetSkin())
            torso:SetBodygroup(0,0)
            torso:SetPos(att.Pos + vecZ20)
            torso:SetAngles(myAng)
            torso.VJ_NPC_Class = self.VJ_NPC_Class
            torso.Zombie_IsTorso = true
            torso:Spawn()
            torso:SetGroundEntity(NULL)
            torso:SetLocalVelocity(self:GetVelocity() * dmginfo:GetDamageForce():Length())

            if self:IsOnFire() then
                torso:Ignite(math_random(8,10))
            end
            /*for i = 0, torso:GetNumBodyGroups() -1 do
                torso:SetBodygroup(i, self:GetBodygroup(i))
            end*/
            if VJ_CVAR_AI_ENABLED && VJ.AnimExists(self, ACT_SIGNAL1) then
                timer.Simple(0, function()
                    if IsValid(torso) then
                        torso:PlayAnim(ACT_SIGNAL1, true, false)
                        torso:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
                    end
                end)
                timer.Simple(VJ.AnimDuration(torso, ACT_SIGNAL1), function()
                    if IsValid(torso) then
                        torso:SetState()
                    end
                end)
            end
            undo.ReplaceEntity(self, torso)
            return
        end
        if dmginfo:GetDamageForce():Length() < 800 then return end
        if hitgroup == HITGROUP_HEAD && self.Zombie_HeadBGGib != false then
            self.HasDeathSounds = false
            ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("head")).Pos, self:GetAngles())
            VJ.EmitSound(self, "vj_recb/zombie/zom_headburst.wav", 75, 100)
            if !self.Zombie_IsBeta then
                if self:GetModel() == "models/vj_recb/b2/zombie_soldier.mdl" then
                    self:SetBodygroup(0,1)
                else
                    self:SetBodygroup(0,0)
                end
                self:SetBodygroup(7,0)
            end
            self:SetBodygroup(self.Zombie_HeadBG, self.Zombie_HeadBGGib)
            if self.DeathAnimationCodeRan then self:RemoveAllDecals() end

            local myMDL = self:GetModel()
        elseif hitgroup == HITGROUP_CHEST then
            if !self.Zombie_IsBeta && !self.Zombie_Chest_Damaged && self.Zombie_ChestBG != false then
                self:Dismember(hitgroup)
            elseif self.Zombie_IsBeta && myMDL != "models/vj_recb/b1/zombie_hunk.mdl" then
                self:SetBodygroup(0,4)
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_LEFTARM then
            if !self.Zombie_IsBeta && !self.Zombie_LArm_Damaged && self.Zombie_LArmBG != false then
                self:Dismember(hitgroup)
            elseif self.Zombie_IsBeta && myMDL != "models/vj_recb/b1/zombie_hunk.mdl" then
                self:SetBodygroup(0,6)
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_RIGHTARM then
            if !self.Zombie_IsBeta && !self.Zombie_RArm_Damaged && self.Zombie_RArmBG != false then
                self:Dismember(hitgroup)
            elseif self.Zombie_IsBeta && myMDL != "models/vj_recb/b1/zombie_hunk.mdl" then
                self:SetBodygroup(0,7)
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_LEFTLEG then
            if !self.Zombie_IsBeta && !self.Zombie_Crippled && self.Zombie_LLegBG != false then
                self:Dismember(hitgroup)
            elseif self.Zombie_IsBeta && myMDL != "models/vj_recb/b1/zombie_hunk.mdl" then
                self:SetBodygroup(0,3)
                self:Dismember(hitgroup)
            end
        elseif hitgroup == HITGROUP_RIGHTLEG then
            if !self.Zombie_IsBeta && !self.Zombie_Crippled && self.Zombie_RLegBG != false then
                self:Dismember(hitgroup)
            elseif self.Zombie_IsBeta && myMDL != "models/vj_recb/b1/zombie_hunk.mdl" then
                self:SetBodygroup(0,2)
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnRemove()
    self:ResetGrapple()
end