require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714608Trigger = class("Q7714608Trigger", GadgetActorProxy)
Q7714608Trigger.defaultAlias = "Q7714608Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714608Trigger:OnPostDataPrepare()
    print("Q7714608Trigger - OnPostDataPrepare")
    this = self
end

function Q7714608Trigger:OnPostComponentPrepare()
    print("Q7714608Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714608Trigger:TriggerIn()
    print("Q7714608Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714608)
    this:DestroySelf()
end

function Q7714608Trigger:PreTriggerIn()
    print("Q7714608Trigger - PreTriggerIn")
end

function Q7714608Trigger:LightUpTriggerIn()
    print("Q7714608Trigger - LightUpTriggerIn")
end

function Q7714608Trigger:TriggerOut()
    print("Q7714608Trigger - TriggerOut")
end

return Q7714608Trigger
