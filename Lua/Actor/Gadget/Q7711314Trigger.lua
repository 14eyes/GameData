require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711314Trigger = class("Q7711314Trigger", GadgetActorProxy)
Q7711314Trigger.defaultAlias = "Q7711314Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711314Trigger:OnPostDataPrepare()
    print("Q7711314Trigger - OnPostDataPrepare")
    this = self
end

function Q7711314Trigger:OnPostComponentPrepare()
    print("Q7711314Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(11.882554, 25.404858, 25.919151, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711314Trigger:TriggerIn()
    print("Q7711314Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711314)
    this:DestroySelf()
end

function Q7711314Trigger:PreTriggerIn()
    print("Q7711314Trigger - PreTriggerIn")
end

function Q7711314Trigger:LightUpTriggerIn()
    print("Q7711314Trigger - LightUpTriggerIn")
end

function Q7711314Trigger:TriggerOut()
    print("Q7711314Trigger - TriggerOut")
end

return Q7711314Trigger
