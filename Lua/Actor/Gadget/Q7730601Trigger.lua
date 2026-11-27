require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7730601Trigger = class("Q7730601Trigger", GadgetActorProxy)
Q7730601Trigger.defaultAlias = "Q7730601Trigger"
local Q77306ClientConfig = require("Quest/Client/Q77306ClientConfig")

local this
local subIDs = Q77306ClientConfig.SubIDs
local npcs = Q77306ClientConfig.Npcs
local points = Q77306ClientConfig.Points

function Q7730601Trigger:NpcCreateWithNpcTrigger(arg1, arg2, arg3, arg4)
    actorMgr:GetActor("77306"):CreateQuestNpcWithTrigger("Q" .. arg4 .. "N" .. arg1 .. "Trigger", arg4, arg1, arg2, arg3, 2)
end

function Q7730601Trigger:OnPostDataPrepare()
    print("Q7730601Trigger - OnPostDataPrepare")
    this = self
end

function Q7730601Trigger:OnPostComponentPrepare()
    print("Q7730601Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(14.054801, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77306)
end

function Q7730601Trigger:TriggerIn()
    print("Q7730601Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7730601Trigger:PreTriggerIn()
    print("Q7730601Trigger - PreTriggerIn")
end

function Q7730601Trigger:LightUpTriggerIn()
    print("Q7730601Trigger - LightUpTriggerIn")
end

function Q7730601Trigger:TriggerOut()
    print("Q7730601Trigger - TriggerOut")
end

return Q7730601Trigger
