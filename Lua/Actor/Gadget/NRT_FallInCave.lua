require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_FallInCave = class("NRT_FallInCave", GadgetActorProxy)
NRT_FallInCave.defaultAlias = "NRT_FallInCave"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_FallInCave:OnPostDataPrepare()
    print("NRT_FallInCave - OnPostDataPrepare")
    this = self
end

function NRT_FallInCave:OnPostComponentPrepare()
    print("NRT_FallInCave - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(35, 15, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_FallInCave:TriggerIn()
    print("NRT_FallInCave - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714506, nil)
    this:DestroySelf()
end

function NRT_FallInCave:PreTriggerIn()
    print("NRT_FallInCave - PreTriggerIn")
end

function NRT_FallInCave:LightUpTriggerIn()
    print("NRT_FallInCave - LightUpTriggerIn")
end

function NRT_FallInCave:TriggerOut()
    print("NRT_FallInCave - TriggerOut")
end

return NRT_FallInCave
