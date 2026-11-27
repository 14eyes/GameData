require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713620Trigger = class("Q7713620Trigger", GadgetActorProxy)
Q7713620Trigger.defaultAlias = "Q7713620Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713620Trigger:OnPostDataPrepare()
    print("Q7713620Trigger - OnPostDataPrepare")
    this = self
end

function Q7713620Trigger:OnPostComponentPrepare()
    print("Q7713620Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713620Trigger:TriggerIn()
    print("Q7713620Trigger - TriggerIn")
    actorMgr:GetActor("77136"):EnterSceneLookCamera({x = 10566.01, y = -85.306, z = 4157.117}, 0, 3, false, false)
    actorUtils.FinishQuestWithParam({false}, {7713620})
    this:DestroySelf()
end

function Q7713620Trigger:PreTriggerIn()
    print("Q7713620Trigger - PreTriggerIn")
end

function Q7713620Trigger:LightUpTriggerIn()
    print("Q7713620Trigger - LightUpTriggerIn")
end

function Q7713620Trigger:TriggerOut()
    print("Q7713620Trigger - TriggerOut")
end

return Q7713620Trigger
