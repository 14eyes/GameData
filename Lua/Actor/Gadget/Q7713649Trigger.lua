require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713649Trigger = class("Q7713649Trigger", GadgetActorProxy)
Q7713649Trigger.defaultAlias = "Q7713649Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713649Trigger:OnPostDataPrepare()
    print("Q7713649Trigger - OnPostDataPrepare")
    this = self
end

function Q7713649Trigger:OnPostComponentPrepare()
    print("Q7713649Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713649Trigger:TriggerIn()
    print("Q7713649Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7713649)
    this:DestroySelf()
end

function Q7713649Trigger:PreTriggerIn()
    print("Q7713649Trigger - PreTriggerIn")
end

function Q7713649Trigger:LightUpTriggerIn()
    print("Q7713649Trigger - LightUpTriggerIn")
end

function Q7713649Trigger:TriggerOut()
    print("Q7713649Trigger - TriggerOut")
end

return Q7713649Trigger
