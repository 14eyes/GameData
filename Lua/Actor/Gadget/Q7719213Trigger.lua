require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7719213Trigger = class("Q7719213Trigger", GadgetActorProxy)
Q7719213Trigger.defaultAlias = "Q7719213Trigger"
local Q77192ClientConfig = require("Quest/Client/Q77192ClientConfig")

local this
local subIDs = Q77192ClientConfig.SubIDs
local datas = Q77192ClientConfig.Datas
local npcs = Q77192ClientConfig.Npcs
local points = Q77192ClientConfig.Points

function Q7719213Trigger:OnPostDataPrepare()
    print("Q7719213Trigger - OnPostDataPrepare")
    this = self
end

function Q7719213Trigger:OnPostComponentPrepare()
    print("Q7719213Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77192)
end

function Q7719213Trigger:TriggerIn()
    print("Q7719213Trigger - TriggerIn")
    actorMgr:GetActor("77192"):TransmitPlayerUseCustomizedTplByQuestId(7719213, 4, 0)
    actorUtils.FinishQuestWithParam({false}, {7719213})
    this:DestroySelf()
end

function Q7719213Trigger:PreTriggerIn()
    print("Q7719213Trigger - PreTriggerIn")
end

function Q7719213Trigger:LightUpTriggerIn()
    print("Q7719213Trigger - LightUpTriggerIn")
end

function Q7719213Trigger:TriggerOut()
    print("Q7719213Trigger - TriggerOut")
end

return Q7719213Trigger
