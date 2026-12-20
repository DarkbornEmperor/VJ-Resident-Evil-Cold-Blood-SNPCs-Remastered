AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_recb/b1/babyspider.mdl"
ENT.StartHealth = 5
ENT.VJ_NPC_Class = {"CLASS_ZOMBIE", "CLASS_NEMESIS"}
ENT.CanOpenDoors = false
ENT.Behavior = VJ_BEHAVIOR_PASSIVE_NATURE
ENT.BloodColor = VJ.BLOOD_COLOR_YELLOW
ENT.BloodParticle = "vj_recb_blood_yellow"
ENT.BloodDecal = "VJ_RECB_Blood_Yellow"
ENT.HullType = HULL_TINY
ENT.CanTurnWhileMoving = false
ENT.HasMeleeAttack = false
ENT.DisableFootStepSoundTimer = true
ENT.MainSoundPitch = VJ.SET(95,105)
ENT.ControllerParams = {
    CameraMode = 1,
    ThirdP_Offset = Vector(40, 20, -50),
    FirstP_Bone = "Joint 18",
    FirstP_Offset = Vector(0, 0, 5)
}
ENT.SoundTbl_Impact = {
    "vj_recb/shared/hit_flesh1.wav",
    "vj_recb/shared/hit_flesh2.wav",
    "vj_recb/shared/hit_flesh3.wav",
    "vj_recb/shared/hit_flesh4.wav"
}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
    self:SetCollisionBounds(Vector(2, 2, 2), Vector(-2, -2, 0))
    self:SetSurroundingBounds(Vector(80, 80, 150), Vector(-80, -80, 0))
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
function ENT:CustomOnTouch(ent)
    if ent.VJ_ID_Living && !self.GodMode then
        self:TakeDamage(self:Health() + 1, ent, ent)
        VJ.EmitSound(self, "vj_recb/spider/mini_spider_crush.wav", 75, 100)
    end
end