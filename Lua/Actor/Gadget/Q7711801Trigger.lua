require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711801Trigger = class("Q7711801Trigger", GadgetActorProxy)
Q7711801Trigger.defaultAlias = "Q7711801Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711801Trigger:OnPostDataPrepare()
    print("Q7711801Trigger - OnPostDataPrepare")
    this = self
end

function Q7711801Trigger:OnPostComponentPrepare()
    print("Q7711801Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(200, 150, 50, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711801Trigger:TriggerIn()
    print("Q7711801Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711801)
    this:DestroySelf()
end

function Q7711801Trigger:PreTriggerIn()
    print("Q7711801Trigger - PreTriggerIn")
end

function Q7711801Trigger:LightUpTriggerIn()
    print("Q7711801Trigger - LightUpTriggerIn")
end

function Q7711801Trigger:TriggerOut()
    print("Q7711801Trigger - TriggerOut")
end

return Q7711801Trigger
