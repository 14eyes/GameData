require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722615Trigger = class("Q7722615Trigger", GadgetActorProxy)
Q7722615Trigger.defaultAlias = "Q7722615Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722615Trigger:OnPostDataPrepare()
    print("Q7722615Trigger - OnPostDataPrepare")
    this = self
end

function Q7722615Trigger:OnPostComponentPrepare()
    print("Q7722615Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(120, 320, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722615Trigger:TriggerIn()
    print("Q7722615Trigger - TriggerIn")
end

function Q7722615Trigger:PreTriggerIn()
    print("Q7722615Trigger - PreTriggerIn")
end

function Q7722615Trigger:LightUpTriggerIn()
    print("Q7722615Trigger - LightUpTriggerIn")
end

function Q7722615Trigger:TriggerOut()
    print("Q7722615Trigger - TriggerOut")
    actorUtils.FinishQuestWithParam({true}, {7722615})
end

return Q7722615Trigger
