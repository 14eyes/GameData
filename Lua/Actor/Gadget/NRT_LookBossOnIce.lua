require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_LookBossOnIce = class("NRT_LookBossOnIce", GadgetActorProxy)
NRT_LookBossOnIce.defaultAlias = "NRT_LookBossOnIce"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_LookBossOnIce:OnPostDataPrepare()
    print("NRT_LookBossOnIce - OnPostDataPrepare")
    this = self
end

function NRT_LookBossOnIce:OnPostComponentPrepare()
    print("NRT_LookBossOnIce - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(20, 50, 10, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_LookBossOnIce:TriggerIn()
    print("NRT_LookBossOnIce - TriggerIn")
    actorMgr:GetActor("77145"):EnterSceneLookCamera({x = 9533.93, y = 119.329, z = 3085.593}, 0, 2, false, false)
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714510, nil)
    this:DestroySelf()
end

function NRT_LookBossOnIce:PreTriggerIn()
    print("NRT_LookBossOnIce - PreTriggerIn")
end

function NRT_LookBossOnIce:LightUpTriggerIn()
    print("NRT_LookBossOnIce - LightUpTriggerIn")
end

function NRT_LookBossOnIce:TriggerOut()
    print("NRT_LookBossOnIce - TriggerOut")
end

return NRT_LookBossOnIce
