require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_IceFall = class("NRT_IceFall", GadgetActorProxy)
NRT_IceFall.defaultAlias = "NRT_IceFall"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_IceFall:OnPostDataPrepare()
    print("NRT_IceFall - OnPostDataPrepare")
    this = self
end

function NRT_IceFall:OnPostComponentPrepare()
    print("NRT_IceFall - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(60, 80, 7, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_IceFall:TriggerIn()
    print("NRT_IceFall - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714513, nil)
    this:DestroySelf()
end

function NRT_IceFall:PreTriggerIn()
    print("NRT_IceFall - PreTriggerIn")
end

function NRT_IceFall:LightUpTriggerIn()
    print("NRT_IceFall - LightUpTriggerIn")
end

function NRT_IceFall:TriggerOut()
    print("NRT_IceFall - TriggerOut")
end

return NRT_IceFall
