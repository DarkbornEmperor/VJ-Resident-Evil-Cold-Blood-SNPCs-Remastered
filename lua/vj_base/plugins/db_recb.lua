/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
local bit_bor = bit.bor

VJ.AddPlugin("Resident Evil: Cold Blood SNPCs", "NPC")

VJ.AddCategoryInfo("Resident Evil: Cold Blood", {Icon = "vj_recb/icons/recb.png"})
local spawnCategory = "Resident Evil: Cold Blood"

-- Beta 1
local subCategory = "Beta 1"
VJ.AddNPC("Cerberus (B1)", "npc_vj_recbb1_cerberus", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Hunter (B1)", "npc_vj_recbb1_hunter", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Spider (Black Tiger) (B1)", "npc_vj_recbb1_spider_blacktiger", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Female) (B1)", "npc_vj_recbb1_zombie_female", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (CSS Operative)", "npc_vj_recbb1_zombie_hunk", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Male) (B1)", "npc_vj_recbb1_zombie_male", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Torso) (B1)", "npc_vj_recbb1_zombie_torso", spawnCategory, {SubCategory = subCategory})

-- Beta 2
subCategory = "Beta 2"
VJ.AddNPC("Ant", "npc_vj_recb_ant", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Cerberus", "npc_vj_recb_cerberus", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Crawler", "npc_vj_recb_crawler", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Crimson Head", "npc_vj_recb_crimsonhead", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Crow", "npc_vj_recb_crow", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Flyclaw", "npc_vj_recb_flyclaw", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Hunter", "npc_vj_recb_hunter", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Licker", "npc_vj_recb_licker", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Neptune", "npc_vj_recb_neptune", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Proto-Tyrant", "npc_vj_recb_prototyrant", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Snake", "npc_vj_recb_snake", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Spider (Baby)", "npc_vj_recb_spider_baby", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Spider (Black Tiger)", "npc_vj_recb_spider_blacktiger", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Spider (Giant)", "npc_vj_recb_spider_giant", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Tyrant-103", "npc_vj_recb_tyrant", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Female)", "npc_vj_recb_zombie_female", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Male)", "npc_vj_recb_zombie_male", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Soldier)", "npc_vj_recb_zombie_soldier", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Torso)", "npc_vj_recb_zombie_torso", spawnCategory, {SubCategory = subCategory})

-- Beta 3
subCategory = "Beta 3"
VJ.AddNPC("Cerberus (B3)", "npc_vj_recbb3_cerberus", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Crimson Head (Researcher)", "npc_vj_recb_crimsonhead_resear", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Hunter (B3)", "npc_vj_recbb3_hunter", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Pursuer", "npc_vj_recb_pursuer", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Spider (Small)", "npc_vj_recb_spider_small", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Priest)", "npc_vj_recb_zombie_priest", spawnCategory, {SubCategory = subCategory})
VJ.AddNPC("Zombie (Researcher)", "npc_vj_recb_zombie_resear", spawnCategory, {SubCategory = subCategory})

-- Spawners and Random
VJ.AddNPC("Random Zombie", "sent_vj_recb_zom", spawnCategory)
VJ.AddNPC("Random Zombie Spawner", "sent_vj_recb_zom_sp", spawnCategory)
VJ.AddNPC("Random Zombie Spawner (Single)", "sent_vj_recb_zom_sinsp", spawnCategory)
VJ.AddNPC("Random Monster", "sent_vj_recb_mon", spawnCategory)
VJ.AddNPC("Random Monster Spawner", "sent_vj_recb_mon_sp", spawnCategory)
VJ.AddNPC("Random Monster Spawner (Single)", "sent_vj_recb_mon_sinsp", spawnCategory)
VJ.AddNPC("Monster Map Spawner", "sent_vj_recb_mapspawner", spawnCategory)

-- Precache Models
/*util.PrecacheModel("models/vj_recb/ant_boss.mdl")
util.PrecacheModel("models/vj_recb/babyspider.mdl")
util.PrecacheModel("models/vj_recb/black_tiger.mdl")
util.PrecacheModel("models/vj_recb/cerberus.mdl")
util.PrecacheModel("models/vj_recb/crawler.mdl")
util.PrecacheModel("models/vj_recb/crow.mdl")
util.PrecacheModel("models/vj_recb/flyclaw.mdl")
util.PrecacheModel("models/vj_recb/giantspider.mdl")
util.PrecacheModel("models/vj_recb/hunter.mdl")
util.PrecacheModel("models/vj_recb/licker.mdl")
util.PrecacheModel("models/vj_recb/neptune.mdl")
util.PrecacheModel("models/vj_recb/prototyrant.mdl")
util.PrecacheModel("models/vj_recb/snake.mdl")
util.PrecacheModel("models/vj_recb/tyrant_103.mdl")
util.PrecacheModel("models/vj_recb/zombie_male.mdl")
util.PrecacheModel("models/vj_recb/zombie_crimsonhead.mdl")
util.PrecacheModel("models/vj_recb/zombie_female.mdl")
util.PrecacheModel("models/vj_recb/zombie_soldier.mdl")
util.PrecacheModel("models/vj_recb/zombie_torso.mdl")
util.PrecacheModel("models/vj_recb/zombie_female_beta.mdl")
util.PrecacheModel("models/vj_recb/zombie_hunk.mdl")
util.PrecacheModel("models/vj_recb/zombie_male_beta.mdl")
util.PrecacheModel("models/vj_recb/zombie_torso_beta.mdl")
util.PrecacheModel("models/vj_recb/zombie_researcher.mdl")
util.PrecacheModel("models/vj_recb/zombie_priest.mdl")
util.PrecacheModel("models/vj_recb/zombie_crimsonhead_researcher.mdl")
util.PrecacheModel("models/vj_recb/giantspider_smaller.mdl")
util.PrecacheModel("models/vj_recb/dog.mdl")
util.PrecacheModel("models/vj_recb/hunter_2.mdl")
util.PrecacheModel("models/vj_recb/pursuer.mdl")*/

-- Decals
game.AddDecal("VJ_RECB_Blood_Red", {"vj_recb/decals/blood01", "vj_recb/decals/blood02", "vj_recb/decals/blood03", "vj_recb/decals/blood04", "vj_recb/decals/blood05", "vj_recb/decals/blood06", "vj_recb/decals/blood07", "vj_recb/decals/blood08"})
game.AddDecal("VJ_RECB_Blood_Yellow", {"vj_recb/decals/yblood01", "vj_recb/decals/yblood02", "vj_recb/decals/yblood03", "vj_recb/decals/yblood04", "vj_recb/decals/yblood05", "vj_recb/decals/yblood06"})
game.AddDecal("VJ_RECB_Spider_Spit", "vj_recb/decals/spit")

-- Particles
VJ.AddParticle("particles/vj_recb_particles.pcf", {
    "vj_recb_blood_red",
    "vj_recb_blood_red_large",
    "vj_recb_blood_boob_red",
    "vj_recb_blood_yellow",
    "vj_recb_blood_yellow_large",
    "vj_recb_blood_boob_yellow",
    "vj_recb_vomit",
    "vj_recb_spider_spit"
})

-- Main ConVars
VJ.AddConVar("VJ_RECB_BossMusic", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_Gib", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_Dismember", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_Zombie_GetUpTime1", 5, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_Zombie_GetUpTime2", 10, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_Knocked", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_CerberusSleep", 0, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))

-- Map Spawner ConVars
VJ.AddClientConVar("VJ_RECB_MapSpawner_Music", 1, "Music For Map Spawner")
VJ.AddClientConVar("VJ_RECB_MapSpawner_Ambience", 1, "Ambience For Map Spawner")
VJ.AddClientConVar("VJ_RECB_MapSpawner_MusicVolume", 50, "Adjust Music Volume For Map Spawner")
VJ.AddClientConVar("VJ_RECB_MapSpawner_AmbienceVolume", 30, "Adjust Ambience Volume For Map Spawner")
VJ.AddConVar("VJ_RECB_MapSpawner_Enabled", 1, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_MaxMon", 80, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_HordeCount", 35, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_SpawnMax", 2000, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_SpawnMin", 650, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_HordeChance", 100, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_HordeCooldownMin", 120, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_HordeCooldownMax", 180, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_DelayMin", 0.85, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))
VJ.AddConVar("VJ_RECB_MapSpawner_DelayMax", 3, bit_bor(FCVAR_ARCHIVE, FCVAR_NOTIFY))

if CLIENT then
    -- Main Configure Menu
    hook.Add("PopulateToolMenu", "VJ_ADDTOMENU_RECB", function()
        spawnmenu.AddToolMenuOption("DrVrej", "SNPC Configures", "RECB - Main", "RECB - Main", "", "", function(panel)
            if !game.SinglePlayer() && !LocalPlayer():IsAdmin() then
                panel:Help("#vjbase.menu.general.admin.not")
                panel:Help("#vjbase.menu.general.admin.only")
                return
            end
            panel:Help("#vjbase.menu.general.admin.only")
            panel:Help("#vjbase.menu.general.npc.note.future")
            panel:AddControl("Button", {Text = "#vjbase.menu.general.reset.everything", Command = "VJ_RECB_BossMusic 1\nVJ_RECB_Gib 1\nVJ_RECB_Dismember 1\nVJ_RECB_Knocked 1\nVJ_RECB_CerberusSleep 1\nVJ_RECB_Zombie_GetUpTime1 5\nVJ_RECB_Zombie_GetUpTime2 10"})
            panel:Help("Server-Side Options:")
            panel:CheckBox("Enable Boss Music?", "VJ_RECB_BossMusic")
            panel:CheckBox("Enable Cerberus Sleeping?", "VJ_RECB_CerberusSleep")
            panel:CheckBox("Enable Zombies Being Knocked Down?", "VJ_RECB_Knocked")
            panel:CheckBox("Enable Zombie Dismemberment?", "VJ_RECB_Dismember")
            panel:CheckBox("Enable Gibbing?", "VJ_RECB_Gib")
            panel:NumSlider("Zombie Getup Time Rand #1", "VJ_RECB_Zombie_GetUpTime1", "5", "120")
            panel:NumSlider("Zombie Getup Time Rand #2", "VJ_RECB_Zombie_GetUpTime2", "5", "120")
            panel:ControlHelp("Time until infected Players/(S)NPCs resurrect.")
            panel:ControlHelp("Note: Rand #2 must be higher than Rand #1")
        end)
        -- Map Spawner Configure Menu
        spawnmenu.AddToolMenuOption("DrVrej", "SNPC Configures", "RECB - Map Spawner", "RECB - Map Spawner", "", "", function(panel)
            panel:AddControl("Button", {Text = "#vjbase.menu.general.reset.everything", Command = "VJ_RECB_MapSpawner_Music 1\nVJ_RECB_MapSpawner_Ambience 1\nVJ_RECB_MapSpawner_MusicVolume 50\nVJ_RECB_MapSpawner_AmbienceVolume 100"})
            panel:Help("Client-Side Options:")
            panel:CheckBox("Enable Music?", "VJ_RECB_MapSpawner_Music")
            panel:CheckBox("Enable Ambience?", "VJ_RECB_MapSpawner_Ambience")
            panel:NumSlider("Music Volume", "VJ_RECB_MapSpawner_MusicVolume", 1, 150, 1)
            panel:NumSlider("Ambience Volume", "VJ_RECB_MapSpawner_AmbienceVolume", 1, 150, 1)
            if !game.SinglePlayer() && !LocalPlayer():IsAdmin() then
                panel:Help("#vjbase.menu.general.admin.not")
                panel:Help("#vjbase.menu.general.admin.only")
                return
            end
            panel:Help("#vjbase.menu.general.admin.only")
            panel:Help("#vjbase.menu.general.npc.note.future")
            panel:AddControl("Button", {Text = "#vjbase.menu.general.reset.everything", Command = "VJ_RECB_MapSpawner_Enabled 1\nVJ_RECB_MapSpawner_MaxMon 80\nVJ_RECB_MapSpawner_HordeCount 35\nVJ_RECB_MapSpawner_SpawnMax 2000\nVJ_RECB_MapSpawner_SpawnMin 650\nVJ_RECB_MapSpawner_HordeChance 100\nVJ_RECB_MapSpawner_HordeCooldownMin 120\nVJ_RECB_MapSpawner_HordeCooldownMax 180\nVJ_RECB_MapSpawner_DelayMin 0.85\nVJ_RECB_MapSpawner_DelayMax 3"})
            panel:Help("Server-Side Options:")
            panel:CheckBox("Enable Map Spawner Processing?", "VJ_RECB_MapSpawner_Enabled")
            panel:NumSlider("Max Monsters", "VJ_RECB_MapSpawner_MaxMon", 1, 400, 0)
            panel:ControlHelp("Note: The max number will be divided for max horde.")
            panel:NumSlider("Max Horde", "VJ_RECB_MapSpawner_HordeCount", 0, 400, 0)
            panel:ControlHelp("Note: Setting it to 0 disables hordes.")
            panel:NumSlider("Horde Spawn Chance", "VJ_RECB_MapSpawner_HordeChance", 1, 500, 0)
            panel:ControlHelp("Ex: 1 = 100%, 100 = 1%.")
            panel:NumSlider("Min Distance", "VJ_RECB_MapSpawner_SpawnMin", 150, 30000, 0)
            panel:NumSlider("Max Distance", "VJ_RECB_MapSpawner_SpawnMax", 150, 30000, 0)
            panel:NumSlider("Min Spawn Time", "VJ_RECB_MapSpawner_DelayMin", 0.1, 15, 1)
            panel:NumSlider("Max Spawn Time", "VJ_RECB_MapSpawner_DelayMax", 0.1, 15, 1)
            panel:NumSlider("Min Horde Cooldown", "VJ_RECB_MapSpawner_HordeCooldownMin", 0.1, 800, 1)
            panel:NumSlider("Max Horde Cooldown", "VJ_RECB_MapSpawner_HordeCooldownMax", 0.1, 800, 1)
        end)
    end)
end

VJ_RECB_NODEPOS = {}
hook.Add("EntityRemoved", "VJ_RECB_AddNodes",function(ent)
    if ent:GetClass() == "info_node" then
        table.insert(VJ_RECB_NODEPOS, ent:GetPos())
    end
end)
---------------------------------------------------------------------------------------------------------------------------------------------
function VJ_RECB_DeathCode(ent)
    ent.HasBloodPool = false
    ent:AddFlags(FL_NOTARGET) -- So normal NPCs can stop shooting at the corpse
end
---------------------------------------------------------------------------------------------------------------------------------------------
function VJ_RECB_StaticCorpseCheck(ent)
    -- Failsafe if ai_disabled is set to 1, so make corpse despawn instead
    local hookAICheck = "VJ_RECB_AICheck" .. ent:EntIndex()
    hook.Add("Think", hookAICheck, function()
        if !VJ_CVAR_AI_ENABLED then
            ent.HasDeathCorpse = false
            ent.DeathAnimationDecreaseLengthAmount = 0
            ent.DeathCorpseEntityClass = false
            hook.Remove("Think", hookAICheck)
        end
    end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function VJ_RECB_ApplyCorpse(ent, corpse)
    if !VJ_CVAR_AI_ENABLED then corpse:Remove() return end
    local entMDL = ent:GetModel()
    corpse.VJ_RECB_Corpse = true
    //corpse.PhysgunDisabled = true
    corpse:ResetSequence((entMDL == "models/vj_recb/b3/dog.mdl" && "die_end") or ent:GetSequence())
    corpse:SetCycle((entMDL == "models/vj_recb/b3/dog.mdl" && 0) or 1)
    corpse:SetMoveType(ent:GetMoveType())
    corpse:SetCollisionGroup(ent.DeathCorpseCollisionType)
    local minBounds, maxBounds = ent:GetCollisionBounds()
    corpse:SetCollisionBounds(Vector(minBounds.x, maxBounds.y, 5), Vector(-minBounds.x, -maxBounds.y, 0))
    corpse:SetSurroundingBounds(Vector(minBounds.x * 100, maxBounds.y * 100, 5 * 100), Vector(-minBounds.x * 100, -maxBounds.y * 100, 0))

    if ent.BloodColor != "Red" then return end
    local bloodPool = ents.Create("prop_vj_animatable")
    bloodPool:SetModel("models/vj_recb/b3/blood.mdl")
    bloodPool:SetPos(corpse:GetPos())
    bloodPool:SetAngles(corpse:GetAngles())
    bloodPool:SetOwner(corpse)
    bloodPool:SetParent(corpse)
    bloodPool:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    bloodPool:Spawn()
    bloodPool:Activate()
    bloodPool:SetSolid(SOLID_NONE)
    corpse:DeleteOnRemove(bloodPool)
end