require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714610Trigger_2 = class("Q7714610Trigger_2", GadgetActorProxy)
Q7714610Trigger_2.defaultAlias = "Q7714610Trigger_2"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714610Trigger_2:OnPostDataPrepare()
    print("Q7714610Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q7714610Trigger_2:OnPostComponentPrepare()
    print("Q7714610Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714610Trigger_2:TriggerIn()
    print("Q7714610Trigger_2 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714610})
    this:DestroySelf()
end

function Q7714610Trigger_2:PreTriggerIn()
    print("Q7714610Trigger_2 - PreTriggerIn")
end

function Q7714610Trigger_2:LightUpTriggerIn()
    print("Q7714610Trigger_2 - LightUpTriggerIn")
end

function Q7714610Trigger_2:TriggerOut()
    print("Q7714610Trigger_2 - TriggerOut")
end

return Q7714610Trigger_2
