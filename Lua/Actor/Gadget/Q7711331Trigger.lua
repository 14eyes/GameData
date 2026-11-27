require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711331Trigger = class("Q7711331Trigger", GadgetActorProxy)
Q7711331Trigger.defaultAlias = "Q7711331Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711331Trigger:OnPostDataPrepare()
    print("Q7711331Trigger - OnPostDataPrepare")
    this = self
end

function Q7711331Trigger:OnPostComponentPrepare()
    print("Q7711331Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(34.289967, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711331Trigger:TriggerIn()
    print("Q7711331Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711331})
    this:DestroySelf()
end

function Q7711331Trigger:PreTriggerIn()
    print("Q7711331Trigger - PreTriggerIn")
end

function Q7711331Trigger:LightUpTriggerIn()
    print("Q7711331Trigger - LightUpTriggerIn")
end

function Q7711331Trigger:TriggerOut()
    print("Q7711331Trigger - TriggerOut")
end

return Q7711331Trigger
