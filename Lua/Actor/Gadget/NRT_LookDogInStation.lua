require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_LookDogInStation = class("NRT_LookDogInStation", GadgetActorProxy)
NRT_LookDogInStation.defaultAlias = "NRT_LookDogInStation"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_LookDogInStation:OnPostDataPrepare()
    print("NRT_LookDogInStation - OnPostDataPrepare")
    this = self
end

function NRT_LookDogInStation:OnPostComponentPrepare()
    print("NRT_LookDogInStation - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_LookDogInStation:TriggerIn()
    print("NRT_LookDogInStation - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714501, nil)
    this:DestroySelf()
end

function NRT_LookDogInStation:PreTriggerIn()
    print("NRT_LookDogInStation - PreTriggerIn")
end

function NRT_LookDogInStation:LightUpTriggerIn()
    print("NRT_LookDogInStation - LightUpTriggerIn")
end

function NRT_LookDogInStation:TriggerOut()
    print("NRT_LookDogInStation - TriggerOut")
end

return NRT_LookDogInStation
