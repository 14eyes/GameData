require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724802Trigger = class("Q7724802Trigger", GadgetActorProxy)
Q7724802Trigger.defaultAlias = "Q7724802Trigger"
local Q77248ClientConfig = require("Quest/Client/Q77248ClientConfig")

local this
local subIDs = Q77248ClientConfig.SubIDs
local datas = Q77248ClientConfig.Datas
local npcs = Q77248ClientConfig.Npcs
local points = Q77248ClientConfig.Points

function Q7724802Trigger:OnPostDataPrepare()
    print("Q7724802Trigger - OnPostDataPrepare")
    this = self
end

function Q7724802Trigger:OnPostComponentPrepare()
    print("Q7724802Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77248)
end

function Q7724802Trigger:TriggerIn()
    print("Q7724802Trigger - TriggerIn")
    actorMgr:GetActor("77248"):CallDelayByQuest("", 2, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7724802})
        this:DestroySelf()
    end)
end

function Q7724802Trigger:PreTriggerIn()
    print("Q7724802Trigger - PreTriggerIn")
end

function Q7724802Trigger:LightUpTriggerIn()
    print("Q7724802Trigger - LightUpTriggerIn")
end

function Q7724802Trigger:TriggerOut()
    print("Q7724802Trigger - TriggerOut")
end

return Q7724802Trigger
