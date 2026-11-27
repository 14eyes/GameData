require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719204Trigger = class("Q7719204Trigger", GadgetActorProxy)
Q7719204Trigger.defaultAlias = "Q7719204Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719204Trigger:OnPostDataPrepare()
    print("Q7719204Trigger - OnPostDataPrepare")
    this = self
end

function Q7719204Trigger:OnPostComponentPrepare()
    print("Q7719204Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719204Trigger:TriggerIn()
    print("Q7719204Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719204})
    this:DestroySelf()
end

function Q7719204Trigger:PreTriggerIn()
    print("Q7719204Trigger - PreTriggerIn")
end

function Q7719204Trigger:LightUpTriggerIn()
    print("Q7719204Trigger - LightUpTriggerIn")
end

function Q7719204Trigger:TriggerOut()
    print("Q7719204Trigger - TriggerOut")
end

return Q7719204Trigger
