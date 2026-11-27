require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713548Trigger = class("Q7713548Trigger", GadgetActorProxy)
Q7713548Trigger.defaultAlias = "Q7713548Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713548Trigger:OnPostDataPrepare()
    print("Q7713548Trigger - OnPostDataPrepare")
    this = self
end

function Q7713548Trigger:OnPostComponentPrepare()
    print("Q7713548Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713548Trigger:TriggerIn()
    print("Q7713548Trigger - TriggerIn")
    actorMgr:GetActor("77135"):PlayCutsceneIndex(7713548, function(arg1)
        actorMgr:GetActor("77135"):TransmitPlayerByQuestId(7713548, 1, nil, nil, nil)
        actorUtils.FinishQuestWithParam({false}, {7713548})
        this:DestroySelf()
    end, nil, nil, false)
end

function Q7713548Trigger:PreTriggerIn()
    print("Q7713548Trigger - PreTriggerIn")
end

function Q7713548Trigger:LightUpTriggerIn()
    print("Q7713548Trigger - LightUpTriggerIn")
end

function Q7713548Trigger:TriggerOut()
    print("Q7713548Trigger - TriggerOut")
end

return Q7713548Trigger
