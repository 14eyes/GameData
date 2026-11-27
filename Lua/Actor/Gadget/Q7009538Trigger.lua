require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009538Trigger = class("Q7009538Trigger", GadgetActorProxy)
Q7009538Trigger.defaultAlias = "Q7009538Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009538Trigger:OnPostDataPrepare()
    print("Q7009538Trigger - OnPostDataPrepare")
    this = self
end

function Q7009538Trigger:OnPostComponentPrepare()
    print("Q7009538Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1.9235057, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009538Trigger:TriggerIn()
    print("Q7009538Trigger - TriggerIn")
    actorMgr:GetActor("70095"):QuestNarratorTask(datas.NarratorWithId_7009538, nil)
    this:DestroySelf()
end

function Q7009538Trigger:PreTriggerIn()
    print("Q7009538Trigger - PreTriggerIn")
end

function Q7009538Trigger:LightUpTriggerIn()
    print("Q7009538Trigger - LightUpTriggerIn")
end

function Q7009538Trigger:TriggerOut()
    print("Q7009538Trigger - TriggerOut")
end

return Q7009538Trigger
