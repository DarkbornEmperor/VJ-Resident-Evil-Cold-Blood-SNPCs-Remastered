/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "obj_vj_projectile_base"
ENT.PrintName = "Spider Spit"
ENT.Author = "Darkborn"
ENT.Contact = "http://steamcommunity.com/groups/vrejgaming"
ENT.Category = "Resident Evil: Cold Blood"

ENT.VJ_ID_Danger = true

if CLIENT then
    VJ.AddKillIcon("obj_vj_recb_spider_spit", ENT.PrintName, VJ.KILLICON_PROJECTILE)
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if !SERVER then return end

ENT.Model = "models/vj_base/projectiles/spit_acid_medium.mdl"
ENT.ProjectileType = VJ.PROJ_TYPE_GRAVITY
ENT.DoesDirectDamage = false
ENT.DoesRadiusDamage = true
ENT.RadiusDamageRadius = 30
ENT.RadiusDamage = 15
ENT.RadiusDamageUseRealisticRadius = true
ENT.RadiusDamageType = DMG_POISON
ENT.SoundTbl_OnCollide = "vj_recb/spider/spidershot.wav"
ENT.CollisionDecal = "VJ_RECB_Spider_Spit"

local math_rand = math.Rand
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    self:SetNoDraw(true)
    self.Scale = math_rand(2,3.15)
    local spitSpr = ents.Create("env_sprite")
    spitSpr:SetKeyValue("model", "vj_recb/sprites/spiderspit.vmt")
    spitSpr:SetKeyValue("rendercolor", "255 255 255")
    spitSpr:SetKeyValue("GlowProxySize", "1.0")
    spitSpr:SetKeyValue("HDRColorScale", "1.0")
    spitSpr:SetKeyValue("renderfx", "0")
    spitSpr:SetKeyValue("rendermode", "2")
    spitSpr:SetKeyValue("renderamt", "255")
    spitSpr:SetKeyValue("disablereceiveshadows", "0")
    spitSpr:SetKeyValue("mindxlevel", "0")
    spitSpr:SetKeyValue("maxdxlevel", "0")
    spitSpr:SetKeyValue("framerate", "15.0")
    spitSpr:SetKeyValue("spawnflags", "0")
    spitSpr:SetKeyValue("scale", tostring(self.Scale))
    spitSpr:SetPos(self:GetPos())
    spitSpr:Spawn()
    spitSpr:SetParent(self)
    self:DeleteOnRemove(spitSpr)
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDestroy(data, phys)
    ParticleEffect("vj_recb_spider_spit", (IsValid(data) && data.HitPos) or self:GetPos(), self:GetAngles())
end