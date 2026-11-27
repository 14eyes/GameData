require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714609Trigger = class("Q7714609Trigger", GadgetActorProxy)
Q7714609Trigger.defaultAlias = "Q7714609Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714609Trigger:OnPostDataPrepare()
    print("Q7714609Trigger - OnPostDataPrepare")
    this = self
end

function Q7714609Trigger:OnPostComponentPrepare()
    print("Q7714609Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714609Trigger:TriggerIn()
    print("Q7714609Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714609})
    this:DestroySelf()
end

function Q7714609Trigger:PreTriggerIn()
    print("Q7714609Trigger - PreTriggerIn")
end

function Q7714609Trigger:LightUpTriggerIn()
    print("Q7714609Trigger - LightUpTriggerIn")
end

function Q7714609Trigger:TriggerOut()
    print("Q7714609Trigger - TriggerOut")
end

return Q7714609Trigger
