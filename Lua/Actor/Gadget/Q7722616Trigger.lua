require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722616Trigger = class("Q7722616Trigger", GadgetActorProxy)
Q7722616Trigger.defaultAlias = "Q7722616Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722616Trigger:OnPostDataPrepare()
    print("Q7722616Trigger - OnPostDataPrepare")
    this = self
end

function Q7722616Trigger:OnPostComponentPrepare()
    print("Q7722616Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722616Trigger:TriggerIn()
    print("Q7722616Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7722616})
    this:DestroySelf()
end

function Q7722616Trigger:PreTriggerIn()
    print("Q7722616Trigger - PreTriggerIn")
end

function Q7722616Trigger:LightUpTriggerIn()
    print("Q7722616Trigger - LightUpTriggerIn")
end

function Q7722616Trigger:TriggerOut()
    print("Q7722616Trigger - TriggerOut")
end

return Q7722616Trigger
