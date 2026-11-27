require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719211Trigger = class("Q7719211Trigger", GadgetActorProxy)
Q7719211Trigger.defaultAlias = "Q7719211Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719211Trigger:OnPostDataPrepare()
    print("Q7719211Trigger - OnPostDataPrepare")
    this = self
end

function Q7719211Trigger:OnPostComponentPrepare()
    print("Q7719211Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(10, 22, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719211Trigger:TriggerIn()
    print("Q7719211Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7719211})
    this:DestroySelf()
end

function Q7719211Trigger:PreTriggerIn()
    print("Q7719211Trigger - PreTriggerIn")
end

function Q7719211Trigger:LightUpTriggerIn()
    print("Q7719211Trigger - LightUpTriggerIn")
end

function Q7719211Trigger:TriggerOut()
    print("Q7719211Trigger - TriggerOut")
end

return Q7719211Trigger
