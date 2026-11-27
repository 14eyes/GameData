require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713401Trigger = class("Q7713401Trigger", GadgetActorProxy)
Q7713401Trigger.defaultAlias = "Q7713401Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713401Trigger:OnPostDataPrepare()
    print("Q7713401Trigger - OnPostDataPrepare")
    this = self
end

function Q7713401Trigger:OnPostComponentPrepare()
    print("Q7713401Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713401Trigger:TriggerIn()
    print("Q7713401Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713401})
    this:DestroySelf()
end

function Q7713401Trigger:PreTriggerIn()
    print("Q7713401Trigger - PreTriggerIn")
end

function Q7713401Trigger:LightUpTriggerIn()
    print("Q7713401Trigger - LightUpTriggerIn")
end

function Q7713401Trigger:TriggerOut()
    print("Q7713401Trigger - TriggerOut")
end

return Q7713401Trigger
