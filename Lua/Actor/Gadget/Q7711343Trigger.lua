require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711343Trigger = class("Q7711343Trigger", GadgetActorProxy)
Q7711343Trigger.defaultAlias = "Q7711343Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711343Trigger:OnPostDataPrepare()
    print("Q7711343Trigger - OnPostDataPrepare")
    this = self
end

function Q7711343Trigger:OnPostComponentPrepare()
    print("Q7711343Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(23.35389, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711343Trigger:TriggerIn()
    print("Q7711343Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711343})
    this:DestroySelf()
end

function Q7711343Trigger:PreTriggerIn()
    print("Q7711343Trigger - PreTriggerIn")
end

function Q7711343Trigger:LightUpTriggerIn()
    print("Q7711343Trigger - LightUpTriggerIn")
end

function Q7711343Trigger:TriggerOut()
    print("Q7711343Trigger - TriggerOut")
end

return Q7711343Trigger
