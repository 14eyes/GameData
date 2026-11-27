require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714621Trigger = class("Q7714621Trigger", GadgetActorProxy)
Q7714621Trigger.defaultAlias = "Q7714621Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714621Trigger:OnPostDataPrepare()
    print("Q7714621Trigger - OnPostDataPrepare")
    this = self
end

function Q7714621Trigger:OnPostComponentPrepare()
    print("Q7714621Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714621Trigger:TriggerIn()
    print("Q7714621Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714621})
    this:DestroySelf()
end

function Q7714621Trigger:PreTriggerIn()
    print("Q7714621Trigger - PreTriggerIn")
end

function Q7714621Trigger:LightUpTriggerIn()
    print("Q7714621Trigger - LightUpTriggerIn")
end

function Q7714621Trigger:TriggerOut()
    print("Q7714621Trigger - TriggerOut")
end

return Q7714621Trigger
