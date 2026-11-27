require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713424Trigger = class("Q7713424Trigger", GadgetActorProxy)
Q7713424Trigger.defaultAlias = "Q7713424Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713424Trigger:OnPostDataPrepare()
    print("Q7713424Trigger - OnPostDataPrepare")
    this = self
end

function Q7713424Trigger:OnPostComponentPrepare()
    print("Q7713424Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(13, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713424Trigger:TriggerIn()
    print("Q7713424Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713424)
    this:DestroySelf()
end

function Q7713424Trigger:PreTriggerIn()
    print("Q7713424Trigger - PreTriggerIn")
end

function Q7713424Trigger:LightUpTriggerIn()
    print("Q7713424Trigger - LightUpTriggerIn")
end

function Q7713424Trigger:TriggerOut()
    print("Q7713424Trigger - TriggerOut")
end

return Q7713424Trigger
