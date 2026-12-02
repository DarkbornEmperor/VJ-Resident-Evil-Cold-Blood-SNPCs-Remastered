/* Note: All credits go to Cpt. Hazama. I take no credit for this. */
AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Monster Map Spawner"
ENT.Author = "Darkborn"

if !SERVER then return end

local CurTime = CurTime
local table_insert = table.insert
local table_remove = table.remove
local math_random = math.random
local math_rand = math.Rand

ENT.Monster = {
    {class="npc_vj_recb_zombie_male", chance = 1},
    {class="npc_vj_recb_zombie_female", chance = 1},
    {class="npc_vj_recb_zombie_soldier", chance = 8},
    {class="npc_vj_recb_zombie_priest", chance = 2},
    {class="npc_vj_recb_zombie_resear", chance = 2},
    {class="npc_vj_recb_zombie_torso", chance = 5},
    {class="npc_vj_recb_crimsonhead", chance = 15},
    {class="npc_vj_recb_crimsonhead_resear", chance = 15},
    {class="npc_vj_recbb1_zombie_male", chance = 5},
    {class="npc_vj_recbb1_zombie_female", chance = 5},
    {class="npc_vj_recbb1_zombie_hunk", chance = 8},
    {class="npc_vj_recbb1_zombie_torso", chance = 5},
    {class="npc_vj_recb_cerberus", chance = 10},
    {class="npc_vj_recbb1_cerberus", chance = 10},
    {class="npc_vj_recbb3_cerberus", chance = 10},
    {class="npc_vj_recb_hunter", chance = 15},
    {class="npc_vj_recbb1_hunter", chance = 15},
    {class="npc_vj_recbb3_hunter", chance = 15},
    {class="npc_vj_recb_licker", chance = 15},
    {class="npc_vj_recb_spider_giant", chance = 25},
    {class="npc_vj_recb_spider_small", chance = 15},
    {class="npc_vj_recb_crawler", chance = 15},
    {class="npc_vj_recb_snake", chance = 10},
    {class="npc_vj_recb_ant", chance = 15},
    {class="npc_vj_recb_flyclaw", chance = 15},
    {class="npc_vj_recb_pursuer", chance = 15},
    {class="npc_vj_recb_crow", chance = 10}
}

ENT.Boss = {
    {class="npc_vj_recb_tyrant", max = 1},
    {class="npc_vj_recb_spider_blacktiger", max = 1},
    {class="npc_vj_recbb1_spider_blacktiger", max = 1},
    {class="npc_vj_recb_prototyrant", max = 1}
}

local ambient = {
    "vj_recb/mapspawner/recb_city-ambient.wav",
    "vj_recb/mapspawner/crow_caw.wav",
    "vj_recb/mapspawner/dog_howl1.wav",
    "vj_recb/mapspawner/dog_howl2.wav",
    "vj_recb/mapspawner/dog_howl3.wav",
    "vj_recb/mapspawner/lollercakes.wav",
    "vj_recb/mapspawner/zo_back01.wav",
    "vj_recb/mapspawner/zo_back02.wav",
    "vj_recb/mapspawner/zo_back03.wav",
    "vj_recb/mapspawner/zo_back04.wav",
    "vj_recb/mapspawner/zo_back05.wav",
    "vj_recb/mapspawner/zo_back06.wav",
    "vj_recb/mapspawner/zo_back07.wav"
}
local ambience = {
    "vj_recb/mapspawner/desperation_cityambience.wav",
    "vj_recb/mapspawner/recb_city-ambient.wav"
}
local music = {
    "vj_recb/mapspawner/mall_music.wav",
    "vj_recb/mapspawner/mansionmotel.wav",
    "vj_recb/mapspawner/raccoon_city.wav"
}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Initialize()
    local i = 0
    for _, v in ipairs(ents.GetAll()) do
        if v:GetClass() == "sent_vj_recb_mapspawner" then
            i = i + 1
            if i > 1 then PrintMessage(HUD_PRINTTALK, "WARNING: Only one Map Spawner is allowed on the map!") self.SkipOnRemove = true self:Remove() end
        end
    end

    self.nodePositions = {}
    self.navAreas = {}

    for _, pos in pairs(VJ_RECB_NODEPOS) do
        if pos then table_insert(self.nodePositions, {Position = pos, Time = 0}) end
    end

    for _, nav in pairs(navmesh.GetAllNavAreas()) do
        if nav then table_insert(self.navAreas, nav) end
    end

    local count = #self.nodePositions + #self.navAreas
    if count <= 50 then
        local msg = "WARNING: Low node/nav-area count detected! The Map Spawner may find it difficult to process with such low nodes/nav-areas. The Map Spawner will now remove itself."
        if count <= 0 then
            msg = "WARNING: No nodes or nav-mesh detected! The Map Spawner relies on nodes/nav-areas for many things. Without any, the Map Spawner will not work! The Map Spawner will now remove itself."
        end
        MsgN(msg)
        PrintMessage(HUD_PRINTTALK, msg)
        SafeRemoveEntity(self)
    end

    self:SetCollisionGroup(COLLISION_GROUP_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetPos(Vector())
    self:SetNoDraw(true)

    local curTime = CurTime()
    self.IsActivated = tobool(GetConVar("VJ_RECB_MapSpawner_Enabled"):GetInt())
    self.RECB_SpawnDistance = GetConVar("VJ_RECB_MapSpawner_SpawnMax"):GetInt()
    self.RECB_SpawnDistanceClose = GetConVar("VJ_RECB_MapSpawner_SpawnMin"):GetInt()
    self.RECB_HordeChance = GetConVar("VJ_RECB_MapSpawner_HordeChance"):GetInt()
    self.RECB_HordeCooldownMin = GetConVar("VJ_RECB_MapSpawner_HordeCooldownMin"):GetFloat()
    self.RECB_HordeCooldownMax = GetConVar("VJ_RECB_MapSpawner_HordeCooldownMax"):GetFloat()
    self.RECB_MaxMonster = GetConVar("VJ_RECB_MapSpawner_MaxMon"):GetInt()
    self.RECB_MaxHordeSpawn = GetConVar("VJ_RECB_MapSpawner_HordeCount"):GetInt()
    self.tbl_SpawnedNPCs = {}
    self.tbl_NPCsWithEnemies = {}
    self.tbl_SpawnedBossMonster = {}
    self.NextAICheckTime = curTime + 5
    self.NextMonsterSpawnTime = curTime + 1
    self.NextBossMonsterSpawnTime = curTime + math_random(10,20)
    self.NextHordeSpawnTime = curTime + math_rand(self.RECB_HordeCooldownMin, self.RECB_HordeCooldownMax)
    self.DidStartMusic = false
    self.HordeSpawnRate = 0.19
    self.MaxBossMonster = 2
    self.NextAmbientSoundT = curTime + math_rand(1,60)

    for _, v in ipairs(player.GetAll()) do
        if GetConVar("VJ_RECB_MapSpawner_Ambience"):GetInt() == 1 then
            self.RECB_Ambience = VJ.CreateSound(v, ambience, GetConVar("VJ_RECB_MapSpawner_AmbienceVolume"):GetFloat(), 100)
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckVisibility(pos, ent, mdl)
    local check = ents.Create("prop_vj_animatable")
    check:SetModel(mdl or "models/vj_recb/b2/zombie.mdl")
    check:SetPos(pos)
    check:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    check:Spawn()
    check:SetNoDraw(true)
    self:DeleteOnRemove(check)
    timer.Simple(0, function()
        if IsValid(check) then
            SafeRemoveEntity(check)
        end
    end)
    return ent:Visible(check)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindCenterNavPoint(ent)
    for _, v in RandomPairs(self.navAreas) do
        local testPos = v:GetCenter()
        local dist = testPos:Distance(ent:GetPos())
        if dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent) then
            return testPos
        end
    end
    return false
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindHiddenNavPoint(ent)
    for _, v in RandomPairs(self.navAreas) do
        local hidingSpots = v:GetHidingSpots()
        if !hidingSpots then continue end
        if #hidingSpots <= 0 then continue end
        local testPos = VJ.PICK(hidingSpots)
        local dist = testPos:Distance(ent:GetPos())
        if dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent) then
            return testPos
        end
    end
    return false
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindRandomNavPoint(ent)
    for _, v in RandomPairs(self.navAreas) do
        local testPos = v:GetRandomPoint()
        local dist = testPos:Distance(ent:GetPos())
        if dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent) then
            return testPos
        end
    end
    return false
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetClosestNavPosition(ent, getHidden)
    local pos = false
    local closestDist = 999999999
    for i, v in pairs(self.navAreas) do
        local hidingSpots = getHidden && v:GetHidingSpots() or true
        if !hidingSpots then continue end
        if istable(hidingSpots) && #hidingSpots <= 0 then continue end
        local testPos = getHidden && VJ.PICK(v:GetHidingSpots()) or v:GetRandomPoint()
        local dist = ent:GetPos():Distance(testPos)
        if dist < closestDist && (dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent)) then
            closestDist = dist
            pos = testPos
        end
    end
    return pos
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetClosestNodePosition(ent)
    local pos = false
    local closestDist = 999999999
    for i, v in pairs(self.nodePositions) do
        if !self:IsNodeUsable(i) then continue end
        local testPos = self:GetNodePosition(i)
        local dist = ent:GetPos():Distance(testPos)
        if dist < closestDist && (dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent)) then
            closestDist = dist
            pos = testPos
        end
    end
    return pos
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindRandomNodePosition(ent)
    for i, v in RandomPairs(self.nodePositions) do
        if !self:IsNodeUsable(i) then continue end
        local testPos = self:GetNodePosition(i)
        local dist = ent && testPos:Distance(ent:GetPos()) or 0
        if ent then
            return testPos
        else
            if dist <= self.RECB_SpawnDistance && dist >= self.RECB_SpawnDistanceClose && !self:CheckVisibility(testPos, ent) then
                return testPos
            end
        end
    end
    return false
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindSpawnPosition(getClosest, findHidden)
    local nodes = self.nodePositions
    local navareas = self.navAreas
    local useNav = (#nodes <= 0 && #navareas > 0) or (#navareas > 0 && #nodes > 0 && math_random(1,2) == 1) or false
    local pos = false
    if useNav then
        local getHidden = findHidden or math_random(1,3) == 1
        local testEnt = self:GetRandomEnemy()
        pos = getClosest && self:GetClosestNavPosition(testEnt, getHidden) or getHidden && self:FindHiddenNavPoint(testEnt) or self:FindRandomNavPoint(testEnt)
    else
        local testEnt = self:GetRandomEnemy()
        pos = getClosest && self:GetClosestNodePosition(testEnt) or self:FindRandomNodePosition(testEnt)
    end
    return pos
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetNodePosition(i)
    return self.nodePositions[i].Position
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsNodeUsable(i)
    local curTime = CurTime()
    return self.nodePositions[i].Time < curTime
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FindEnemy()
    local tbl = {}
    for _, v in pairs(ents.GetAll()) do
        if v.VJ_ID_Living && v:Health() > 0 && !v:IsFlagSet(FL_NOTARGET) && (v.VJ_NPC_Class && !VJ.HasValue(v.VJ_NPC_Class, "CLASS_ZOMBIE") && !VJ.HasValue(v.VJ_NPC_Class, "CLASS_NEMESIS") or true) then
            table_insert(tbl, v)
        end
    end
    return tbl
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetRandomEnemy()
    return VJ.PICK(self:FindEnemy())
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetClosestEnemy(pos)
    local ent = NULL
    local closestDist = 999999999
    for _, v in pairs(self:FindEnemy()) do
        local dist = v:GetPos():Distance(pos)
        if dist < closestDist then
            closestDist = dist
            ent = v
        end
    end
    return ent
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckEnemyDistance(ent, remove)
    remove = remove or true
    local closestDist = 999999999
    local visible = false
    for _, v in pairs(self:FindEnemy()) do
        local dist = v:GetPos():Distance(ent:GetPos())
        if dist < closestDist then
            closestDist = dist
        end
        if v:Visible(ent) then
            visible = true -- Visible to someone, don't bother removing
        end
    end
    if closestDist >= GetConVar("VJ_RECB_MapSpawner_SpawnMax"):GetInt() + 1000 && !visible && !remove then
        SafeRemoveEntity(ent)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
    self.IsActivated = GetConVar("VJ_RECB_MapSpawner_Enabled"):GetInt()
    if self.IsActivated then
        local curTime = CurTime()
        -- Manage ConVar data
        self.RECB_SpawnDistance = GetConVar("VJ_RECB_MapSpawner_SpawnMax"):GetInt()
        self.RECB_SpawnDistanceClose = GetConVar("VJ_RECB_MapSpawner_SpawnMin"):GetInt()
        self.RECB_HordeChance = GetConVar("VJ_RECB_MapSpawner_HordeChance"):GetInt()
        self.RECB_HordeCooldownMin = GetConVar("VJ_RECB_MapSpawner_HordeCooldownMin"):GetFloat()
        self.RECB_HordeCooldownMax = GetConVar("VJ_RECB_MapSpawner_HordeCooldownMax"):GetFloat()
        self.RECB_MaxMonster = GetConVar("VJ_RECB_MapSpawner_MaxMon"):GetInt()
        self.RECB_MaxHordeSpawn = GetConVar("VJ_RECB_MapSpawner_HordeCount"):GetInt()
        //self.AI_RefreshTime = GetConVar("VJ_RECB_MapSpawner_RefreshRate"):GetInt()

        if GetConVar("VJ_RECB_MapSpawner_Ambience"):GetInt() == 1 then
            if self.NextAmbientSoundT < curTime && math_random(1,30) == 1 then
                local pickAmbient = VJ.PICK(ambient)
                -- Ensure the map has a valid navmesh loaded
                if navmesh && navmesh.IsLoaded() then
                    local navAreas = navmesh.GetAllNavAreas()
                    if #navAreas > 0 then
                        -- Pick a random walkable area on the map
                        local randomArea = navAreas[math_random(#navAreas)]
                        local randomPos = randomArea:GetRandomPoint()

                        -- Play the sound at that specific position
                        local sdTarg = ents.Create("info_target")
                        sdTarg:SetPos(randomPos)
                        sdTarg:Spawn()
                        local ambientSd = CreateSound(sdTarg, pickAmbient)
                        if ambientSd then
                            ambientSd:SetSoundLevel(GetConVar("VJ_RECB_MapSpawner_AmbienceVolume"):GetFloat())
                            ambientSd:Play()
                            self.RECB_Ambient = ambientSd
                            timer.Simple(SoundDuration(pickAmbient), function() if IsValid(sdTarg) then sdTarg:Remove() end end)
                        end
                    end
                else
                    -- Fallback: If no navmesh exists, pick a random player and play it near them
                    local players = player.GetAll()
                    if #players > 0 then
                        local randomPlayer = players[math_random(#players)]
                        local randomPos = randomPlayer:GetPos() + Vector(math_random(-1500,1500), math_random(-1500,1500), math_random(0,200))
                        local sdTarg = ents.Create("info_target")
                        sdTarg:SetPos(randomPos)
                        sdTarg:Spawn()
                        local ambientSd = CreateSound(sdTarg, pickAmbient)
                        if ambientSd then
                            ambientSd:SetSoundLevel(GetConVar("VJ_RECB_MapSpawner_AmbienceVolume"):GetFloat())
                            ambientSd:Play()
                            self.RECB_Ambient = ambientSd
                            timer.Simple(SoundDuration(pickAmbient), function() if IsValid(sdTarg) then sdTarg:Remove() end end)
                        end
                    end
                end
                -- Queue the next sound
                self.NextAmbientSoundT = curTime + SoundDuration(pickAmbient) + math_rand(1,60)
            end
        end

        -- Checks for inactive AI, this code is quite bulky and might be able to be optimized better
        if curTime > self.NextAICheckTime then
            if #self.tbl_SpawnedNPCs > 0 then
                for i, v in ipairs(self.tbl_SpawnedNPCs) do
                    if IsValid(v) then
                        local enemy = v.EnemyData.Target
                        self:CheckEnemyDistance(v)
                        if IsValid(enemy) && !VJ.HasValue(self.tbl_NPCsWithEnemies, v) then
                            table_insert(self.tbl_NPCsWithEnemies, v)
                        elseif !IsValid(enemy) then
                            if VJ.HasValue(self.tbl_NPCsWithEnemies, v) then
                                table_remove(self.tbl_NPCsWithEnemies, i)
                            end
                        end
                    else
                        table_remove(self.tbl_SpawnedNPCs, i)
                    end
                    -- Handle stuck AI and remove them
                    if IsValid(v) then
                        local ene = v.EnemyData.Target
                        local vPos = v:GetPos()
                        local tr = util.TraceHull({
                            start = vPos,
                            endpos = vPos,
                            mins = v:OBBMins(),
                            maxs = v:OBBMaxs(),
                            filter = v,
                            mask = MASK_NPCSOLID
                        })
                        if (tr.HitWorld && (!v:IsMoving() or v:GetVelocity():Length() <= 0)) or (v:WaterLevel() == 3 && v.MovementType != VJ_MOVETYPE_AQUATIC && v.MovementType != VJ_MOVETYPE_AERIAL) or (IsValid(ene) && v:IsUnreachable(ene) && !v:Visible(ene)) then
                            //PrintMessage(HUD_PRINTCENTER, "Removing " .. VJ.GetName(v) .. ".")
                            SafeRemoveEntity(v)
                        end
                    end
                end
            end
            if #self.tbl_SpawnedBossMonster > 0 then
                for i, v in ipairs(self.tbl_SpawnedBossMonster) do
                    if IsValid(v) then
                        local enemy = v.EnemyData.Target
                        self:CheckEnemyDistance(v)
                        if IsValid(enemy) && !VJ.HasValue(self.tbl_NPCsWithEnemies, v) then
                            table_insert(self.tbl_NPCsWithEnemies, v)
                        elseif !IsValid(enemy) then
                            if VJ.HasValue(self.tbl_NPCsWithEnemies, v) then
                                table_remove(self.tbl_NPCsWithEnemies, i)
                            end
                        end
                    else
                        table_remove(self.tbl_SpawnedBossMonster, i)
                    end
                    -- Handle stuck AI and remove them
                    if IsValid(v) then
                        local ene = v.EnemyData.Target
                        local vPos = v:GetPos()
                        local tr = util.TraceHull({
                            start = vPos,
                            endpos = vPos,
                            mins = v:OBBMins(),
                            maxs = v:OBBMaxs(),
                            filter = v,
                            mask = MASK_NPCSOLID
                        })
                        if (tr.HitWorld && (!v:IsMoving() or v:GetVelocity():Length() <= 0)) or (v:WaterLevel() == 3 && v.MovementType != VJ_MOVETYPE_AQUATIC && v.MovementType != VJ_MOVETYPE_AERIAL) or (IsValid(ene) && v:IsUnreachable(ene) && !v:Visible(ene)) then
                            //PrintMessage(HUD_PRINTCENTER, "Removing " .. VJ.GetName(v) .. ".")
                            SafeRemoveEntity(v)
                        end
                    end
                end
            end
            self.NextAICheckTime = curTime + 5
        end

        -- Manages Music
        if GetConVar("VJ_RECB_MapSpawner_Music"):GetInt() == 1 then self:DoMusic(false) end

        -- Spawns AI
        if curTime > self.NextMonsterSpawnTime then
            if #self.tbl_SpawnedNPCs >= self.RECB_MaxMonster - self.RECB_MaxHordeSpawn then return end -- Makes sure that we can at least spawn a mob when it's time
            self:SpawnMonster(self:PickMonster(self.Monster), self:FindSpawnPosition(false))
            self.NextMonsterSpawnTime = curTime + math_rand(GetConVar("VJ_RECB_MapSpawner_DelayMin"):GetFloat(), GetConVar("VJ_RECB_MapSpawner_DelayMax"):GetFloat())
        end

        //if GetConVar("VJ_RECB_MapSpawner_Boss"):GetInt() == 1 then
            if curTime > self.NextBossMonsterSpawnTime then
                self:SpawnBossMonster(self:PickMonster(self.Boss), self:FindSpawnPosition(true))
                //PrintMessage(HUD_PRINTCENTER, "Spawning Boss.")
                self.NextBossMonsterSpawnTime = curTime + math_random(10,20)
            end
        //end

        -- Spawns Hordes
        if self.RECB_MaxHordeSpawn <= 0 then return end
        if curTime > self.NextHordeSpawnTime && math_random(1, self.RECB_HordeChance) == 1 then
            for i = 1, self.RECB_MaxHordeSpawn do
                timer.Simple(self.HordeSpawnRate * i, function() -- Help with lag when spawning
                    if IsValid(self) then
                        self:SpawnMonster(self:PickMonster(self.Monster), self:FindSpawnPosition(true, true), true)
                    end
                end)
            end
            self.NextHordeSpawnTime = curTime + math_rand(self.RECB_HordeCooldownMin, self.RECB_HordeCooldownMax)
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMusic(stop)
    for _, v in ipairs(player.GetAll()) do
        local curTime = CurTime()
        if !stop && !self.DidStartMusic then
            self.DidStartMusic = true
            self.NextMusicT = self.NextMusicT or 0
            if curTime > self.NextMusicT then
                local pickMusic = VJ.PICK(music)
                local musicSd = CreateSound(v, pickMusic)
                if musicSd then
                    musicSd:SetSoundLevel(GetConVar("VJ_RECB_MapSpawner_MusicVolume"):GetFloat())
                    musicSd:Play()
                    self.RECB_Music = musicSd
                    timer.Simple(SoundDuration(pickMusic), function() if IsValid(self) && self.DidStartMusic then self.DidStartMusic = false end end)
                end
                self.NextMusicT = curTime + SoundDuration(pickMusic)
            end
        end
        if stop && self.DidStartMusic then
            self.DidStartMusic = false
            self.RECB_Music:Stop()
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GetBossCount(class)
    local count = 0
    for _, v in pairs(self.tbl_SpawnedBossMonster) do
        if IsValid(v) && v:GetClass() == class then
            count = count +1
        end
    end
    return count
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PickMonster(tbl)
    local useMax = tbl == self.Boss
    local ent = false
    for _, v in RandomPairs(tbl) do
        if !useMax then
            if math_random(1, v.chance) == 1 then
                ent = v.class
                break
            end
        else
            if self:GetBossCount(v.class) < v.max then
                ent = v.class
                break
            end
        end
    end
    return ent
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnMonster(ent, pos, isMob)
    if !ent then return end
    if pos == nil or !pos then return end
    if #self.tbl_SpawnedNPCs >= self.RECB_MaxMonster then return end

    local monEnt = ents.Create(ent)
    monEnt:SetPos(pos + Vector(0, 0, 10))
    monEnt:SetAngles(Angle(0, math_random(0,360), 0))
    monEnt:Spawn()
    table_insert(self.tbl_SpawnedNPCs, monEnt)
    if isMob then
        monEnt.SightAngle = 360
        monEnt.EnemyXRayDetection = true
        monEnt:DrawShadow(false)
        timer.Simple(0, function()
            if IsValid(monEnt) then
                monEnt:DrawShadow(false)
            end
        end)
    end
    monEnt.MapSpawner = self
    monEnt.EntitiesToNoCollide = {}
    monEnt.CallForHelpDistance = 250
    local noCollide = monEnt.EntitiesToNoCollide
    for _, v in pairs(self.Monster) do
        table_insert(noCollide, v.class)
    end
    for _, v in pairs(self.Boss) do
        table_insert(noCollide, v.class)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnBossMonster(ent, pos)
    if !ent then return end
    if pos == nil or !pos then return end
    if #self.tbl_SpawnedBossMonster >= self.MaxBossMonster then return end

    local monBoss = ents.Create(ent)
    monBoss:SetPos(pos + Vector(0, 0, 10))
    monBoss:SetAngles(Angle(0, math_random(0,360), 0))
    monBoss:Spawn()
    monBoss.SightAngle = 360
    monBoss.EnemyXRayDetection = true
    monBoss.CallForHelpDistance = 250
    monBoss.HasSoundTrack = false
    table_insert(self.tbl_SpawnedBossMonster, monBoss)
    monBoss.MapSpawner = self
    monBoss.EntitiesToNoCollide = {}
    local noCollide = monBoss.EntitiesToNoCollide
    for _, v in pairs(self.Boss) do
        table_insert(noCollide, v.class)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
    self:DoMusic(true)
    VJ.STOPSOUND(self.RECB_Ambience)
    VJ.STOPSOUND(self.RECB_Ambient)
    for _, object in ipairs(self.tbl_SpawnedNPCs) do
        if IsValid(object) then object:Remove() end
    end
    for _, object in ipairs(self.tbl_SpawnedBossMonster) do
        if IsValid(object) then object:Remove() end
    end
end