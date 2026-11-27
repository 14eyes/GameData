require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_StartRun = class("NRT_StartRun", GadgetActorProxy)
NRT_StartRun.defaultAlias = "NRT_StartRun"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_StartRun:OnPostDataPrepare()
    print("NRT_StartRun - OnPostDataPrepare")
    this = self
end

function NRT_StartRun:OnPostComponentPrepare()
    print("NRT_StartRun - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_StartRun:TriggerIn()
    print("NRT_StartRun - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714509, nil)
    this:DestroySelf()
end

function NRT_StartRun:PreTriggerIn()
    print("NRT_StartRun - PreTriggerIn")
end

function NRT_StartRun:LightUpTriggerIn()
    print("NRT_StartRun - LightUpTriggerIn")
end

function NRT_StartRun:TriggerOut()
    print("NRT_StartRun - TriggerOut")
end

return NRT_StartRun
