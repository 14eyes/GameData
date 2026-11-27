require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77224Trigger = class("Q77224Trigger", GadgetActorProxy)
Q77224Trigger.defaultAlias = "Q77224Trigger"
local Q77224ClientConfig = require("Quest/Client/Q77224ClientConfig")

local this
local subIDs = Q77224ClientConfig.SubIDs
local points = Q77224ClientConfig.Points

function Q77224Trigger:OnPostDataPrepare()
    print("Q77224Trigger - OnPostDataPrepare")
    this = self
end

function Q77224Trigger:OnPostComponentPrepare()
    print("Q77224Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(55, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77224)
end

function Q77224Trigger:TriggerIn()
    print("Q77224Trigger - TriggerIn")
    actorMgr:GetActor("77224"):PlayCutsceneIndex(7722402, function(arg1)
        actorUtils.FinishQuestID(false, 7722402)
        this:DestroySelf()
    end, nil, nil, false)
end

function Q77224Trigger:PreTriggerIn()
    print("Q77224Trigger - PreTriggerIn")
end

function Q77224Trigger:LightUpTriggerIn()
    print("Q77224Trigger - LightUpTriggerIn")
end

function Q77224Trigger:TriggerOut()
    print("Q77224Trigger - TriggerOut")
end

return Q77224Trigger
