require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711327Trigger = class("Q7711327Trigger", GadgetActorProxy)
Q7711327Trigger.defaultAlias = "Q7711327Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711327Trigger:OnPostDataPrepare()
    print("Q7711327Trigger - OnPostDataPrepare")
    this = self
end

function Q7711327Trigger:OnPostComponentPrepare()
    print("Q7711327Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711327Trigger:TriggerIn()
    print("Q7711327Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711327})
    this:DestroySelf()
end

function Q7711327Trigger:PreTriggerIn()
    print("Q7711327Trigger - PreTriggerIn")
end

function Q7711327Trigger:LightUpTriggerIn()
    print("Q7711327Trigger - LightUpTriggerIn")
end

function Q7711327Trigger:TriggerOut()
    print("Q7711327Trigger - TriggerOut")
end

return Q7711327Trigger
