require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714615Trigger = class("Q7714615Trigger", GadgetActorProxy)
Q7714615Trigger.defaultAlias = "Q7714615Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714615Trigger:OnPostDataPrepare()
    print("Q7714615Trigger - OnPostDataPrepare")
    this = self
end

function Q7714615Trigger:OnPostComponentPrepare()
    print("Q7714615Trigger - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(15.762099, 50, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714615Trigger:TriggerIn()
    print("Q7714615Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714615})
    this:DestroySelf()
end

function Q7714615Trigger:PreTriggerIn()
    print("Q7714615Trigger - PreTriggerIn")
end

function Q7714615Trigger:LightUpTriggerIn()
    print("Q7714615Trigger - LightUpTriggerIn")
end

function Q7714615Trigger:TriggerOut()
    print("Q7714615Trigger - TriggerOut")
end

return Q7714615Trigger
