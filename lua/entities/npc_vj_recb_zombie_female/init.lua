include("entities/npc_vj_recb_zombie_male/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b2/zombie_female.mdl"
local CurTime = CurTime
local math_random = math.random
local math_rand = math.Rand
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo, hitgroup, status)
    local curTime = CurTime()
    local animTime = VJ.AnimDuration(self, self:GetSequenceName(self:GetSequence()))
    if status == "PostDamage" && self.CanBeKnocked && !self.HasBeenKnocked && math_random(1,16) == 1 && curTime > self.NextKnockTimeT && !self.Crippled && self:Health() > 0 then
        self:PlayAnim("knocked_to_floor", true, false)
        self.MovementType = VJ_MOVETYPE_STATIONARY
        self.CanTurnWhileStationary = false
        self.HasPoseParameterLooking = false
        self.CallForHelp = false
        self.HasBeenKnocked = true
        self.CanBeKnocked = false
        self:AddFlags(FL_NOTARGET)
        self.HasIdleSounds = false
        self.HasBreathSound = false
        self.EnemyDetection = false
        self.HasMeleeAttack = false

        timer.Simple(math_random(GetConVar("VJ_RECB_Zombie_GetUpTime1"):GetInt(), GetConVar("VJ_RECB_Zombie_GetUpTime2"):GetInt()), function()
            if IsValid(self) && !self.Dead then
                if !self.Crippled then
                    self:PlayAnim("floor_getup", true, false)
                    animTime = VJ.AnimDuration(self, "floor_getup")
                elseif self.Crippled then
                    self:PlayAnim("crawl_attack", true, false)
                    self:SetCollisionBounds(Vector(13, 13, 25), Vector(-13, -13, 0))
                    animTime = VJ.AnimDuration(self, "crawl_attack")
                end
                self.HasPoseParameterLooking = true
                self.CallForHelp = true
                self.HasBeenKnocked = false
                self:RemoveFlags(FL_NOTARGET)
                self.HasIdleSounds = true
                self.HasBreathSound = true
                self.NextKnockTimeT = CurTime() + math_rand(5,10)
            end
            timer.Simple(animTime, function()
                if IsValid(self) && !self.Dead then
                    self:DoChangeMovementType(VJ_MOVETYPE_GROUND)
                    self.EnemyDetection = true
                    self.HasMeleeAttack = true
                end
            end)
        end)
    elseif status == "PostDamage" then
        if GetConVar("VJ_RECB_Dismember"):GetInt() == 0 then return end
        if !self.Crippled then
            local legs = {6,7}
            if VJ.HasValue(legs, hitgroup) then
                self.LegHealth = self.LegHealth - dmginfo:GetDamage()
                if self.LegHealth <= 0 && self:Health() > 0 then
                    self.Crippled = true
                    if hitgroup == HITGROUP_LEFTLEG or hitgroup == HITGROUP_RIGHTLEG then
                        self:Dismember(dmginfo, hitgroup)
                    end
                    self:PlayAnim("legless_fall", true, false)
                    self:Cripple()
                end
            end
        end
        local lArm = {4} -- Left Arm
        local rArm = {5} -- Right Arm
        if VJ.HasValue(lArm, hitgroup) then
            self.LArmHealth = self.LArmHealth - dmginfo:GetDamage()
            if !self.LArm_Damaged && hitgroup == HITGROUP_LEFTARM && self.LArmHealth <= 0 && self:Health() > 0 then
                self.LArm_Damaged = true
                self:Dismember(hitgroup)
            end
        elseif VJ.HasValue(rArm, hitgroup) then
            self.RArmHealth = self.RArmHealth - dmginfo:GetDamage()
            if !self.RArm_Damaged && hitgroup == HITGROUP_RIGHTARM && self.RArmHealth <= 0 && self:Health() > 0 then
                self.RArm_Damaged = true
                self:Dismember(hitgroup)
            end
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Dismember(hitgroup)
    if hitgroup == HITGROUP_LEFTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("larm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        self:SetBodygroup(5,1)
        self:RemoveAllDecals()
    elseif hitgroup == HITGROUP_RIGHTARM then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rarm")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_armlost.wav", 75, 100)
        self:SetBodygroup(4,1)
        self:RemoveAllDecals()
    elseif hitgroup == HITGROUP_LEFTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("lleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        self:SetBodygroup(3,1)
        self:RemoveAllDecals()
    elseif hitgroup == HITGROUP_RIGHTLEG then
        ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("rleg")).Pos, self:GetAngles())
        VJ.EmitSound(self, "vj_recb/zombie/zom_leglost.wav", 75, 100)
        self:SetBodygroup(2,1)
        self:RemoveAllDecals()
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDeath(dmginfo, hitgroup, status)
    if status == "Init" then
        VJ_RECB_DeathCode(self)
        if GetConVar("VJ_RECB_Gib"):GetInt() == 0 then return end
        if dmginfo:GetDamageForce():Length() < 800 then return end
        if hitgroup == HITGROUP_HEAD then
            self.HasDeathSounds = false
            ParticleEffect("vj_recb_blood_red_large", self:GetAttachment(self:LookupAttachment("head")).Pos, self:GetAngles())
            VJ.EmitSound(self, "vj_recb/zombie/zom_headburst.wav", 75, 100)
            self:SetBodygroup(1,1)
            self:RemoveAllDecals()
        elseif hitgroup == HITGROUP_LEFTARM && !self.LArm_Damaged then
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_RIGHTARM && !self.RArm_Damaged then
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_LEFTLEG && !self.Crippled then
            self:Dismember(hitgroup)
        elseif hitgroup == HITGROUP_RIGHTLEG && !self.Crippled then
            self:Dismember(hitgroup)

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
    elseif status == "DeathAnim" then
        if hitgroup == HITGROUP_HEAD then
            self.AnimTbl_Death = {ACT_DIE_HEADSHOT, ACT_DIE_GUTSHOT}
         else
            self.AnimTbl_Death = {ACT_DIESIMPLE, ACT_DIEBACKWARD, ACT_DIEFORWARD, ACT_DIEVIOLENT, ACT_DIE_CHESTSHOT, ACT_DIE_GUTSHOT, ACT_DIE_BACKSHOT}
        end
        if self.Crippled then
            self.AnimTbl_Death = "vjseq_crawl_die"
        elseif self.HasBeenKnocked then
            self.AnimTbl_Death = "floor_death"
        end
    end
end