require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722608Trigger = class("Q7722608Trigger", GadgetActorProxy)
Q7722608Trigger.defaultAlias = "Q7722608Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722608Trigger:OnPostDataPrepare()
    print("Q7722608Trigger - OnPostDataPrepare")
    this = self
end

function Q7722608Trigger:OnPostComponentPrepare()
    print("Q7722608Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722608Trigger:TriggerIn()
    print("Q7722608Trigger - TriggerIn")
    actorMgr:GetActor("77226"):ShowBlackScreenWithDialogText(0.5, 3, 0.5, nil, nil, nil, 0, false, true)
    actorUtils.FinishQuestWithParam({false}, {7722608})
    this:DestroySelf()
end

function Q7722608Trigger:PreTriggerIn()
    print("Q7722608Trigger - PreTriggerIn")
end

function Q7722608Trigger:LightUpTriggerIn()
    print("Q7722608Trigger - LightUpTriggerIn")
end

function Q7722608Trigger:TriggerOut()
    print("Q7722608Trigger - TriggerOut")
end

return Q7722608Trigger
