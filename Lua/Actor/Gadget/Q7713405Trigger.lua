require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713405Trigger = class("Q7713405Trigger", GadgetActorProxy)
Q7713405Trigger.defaultAlias = "Q7713405Trigger"
local Q77134ClientConfig = require("Quest/Client/Q77134ClientConfig")

local this
local subIDs = Q77134ClientConfig.SubIDs
local datas = Q77134ClientConfig.Datas
local npcs = Q77134ClientConfig.Npcs
local points = Q77134ClientConfig.Points

function Q7713405Trigger:OnPostDataPrepare()
    print("Q7713405Trigger - OnPostDataPrepare")
    this = self
end

function Q7713405Trigger:OnPostComponentPrepare()
    print("Q7713405Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77134)
end

function Q7713405Trigger:TriggerIn()
    print("Q7713405Trigger - TriggerIn")
    actorMgr:GetActor("77134"):EnterSceneLookCamera({x = 9477.222, y = -328.766, z = 4247.474}, 0, 3, true, false)
    actorUtils.FinishQuestID(false, 7713405)
    this:DestroySelf()
end

function Q7713405Trigger:PreTriggerIn()
    print("Q7713405Trigger - PreTriggerIn")
end

function Q7713405Trigger:LightUpTriggerIn()
    print("Q7713405Trigger - LightUpTriggerIn")
end

function Q7713405Trigger:TriggerOut()
    print("Q7713405Trigger - TriggerOut")
end

return Q7713405Trigger
