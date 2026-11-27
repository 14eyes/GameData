require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_EarthQuake = class("NRT_EarthQuake", GadgetActorProxy)
NRT_EarthQuake.defaultAlias = "NRT_EarthQuake"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_EarthQuake:OnPostDataPrepare()
    print("NRT_EarthQuake - OnPostDataPrepare")
    this = self
end

function NRT_EarthQuake:OnPostComponentPrepare()
    print("NRT_EarthQuake - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_EarthQuake:TriggerIn()
    print("NRT_EarthQuake - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714511, nil)
    this:DestroySelf()
end

function NRT_EarthQuake:PreTriggerIn()
    print("NRT_EarthQuake - PreTriggerIn")
end

function NRT_EarthQuake:LightUpTriggerIn()
    print("NRT_EarthQuake - LightUpTriggerIn")
end

function NRT_EarthQuake:TriggerOut()
    print("NRT_EarthQuake - TriggerOut")
end

return NRT_EarthQuake
