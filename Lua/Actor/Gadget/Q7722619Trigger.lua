require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722619Trigger = class("Q7722619Trigger", GadgetActorProxy)
Q7722619Trigger.defaultAlias = "Q7722619Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722619Trigger:OnPostDataPrepare()
    print("Q7722619Trigger - OnPostDataPrepare")
    this = self
end

function Q7722619Trigger:OnPostComponentPrepare()
    print("Q7722619Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(7, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722619Trigger:TriggerIn()
    print("Q7722619Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722619})
    this:DestroySelf()
end

function Q7722619Trigger:PreTriggerIn()
    print("Q7722619Trigger - PreTriggerIn")
end

function Q7722619Trigger:LightUpTriggerIn()
    print("Q7722619Trigger - LightUpTriggerIn")
end

function Q7722619Trigger:TriggerOut()
    print("Q7722619Trigger - TriggerOut")
end

return Q7722619Trigger
