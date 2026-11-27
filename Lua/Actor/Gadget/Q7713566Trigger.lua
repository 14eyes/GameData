require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713566Trigger = class("Q7713566Trigger", GadgetActorProxy)
Q7713566Trigger.defaultAlias = "Q7713566Trigger"
local Q77135ClientConfig = require("Quest/Client/Q77135ClientConfig")

local this
local subIDs = Q77135ClientConfig.SubIDs
local datas = Q77135ClientConfig.Datas
local npcs = Q77135ClientConfig.Npcs
local points = Q77135ClientConfig.Points

function Q7713566Trigger:OnPostDataPrepare()
    print("Q7713566Trigger - OnPostDataPrepare")
    this = self
end

function Q7713566Trigger:OnPostComponentPrepare()
    print("Q7713566Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77135)
end

function Q7713566Trigger:TriggerIn()
    print("Q7713566Trigger - TriggerIn")
    actorMgr:GetActor("77135"):PlayCutsceneIndex(7713566, function(arg1)
        actorUtils.FinishQuestID(false, 7713566)
        this:DestroySelf()
    end, nil, nil, false)
end

function Q7713566Trigger:PreTriggerIn()
    print("Q7713566Trigger - PreTriggerIn")
end

function Q7713566Trigger:LightUpTriggerIn()
    print("Q7713566Trigger - LightUpTriggerIn")
end

function Q7713566Trigger:TriggerOut()
    print("Q7713566Trigger - TriggerOut")
end

return Q7713566Trigger
