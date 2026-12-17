require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703719Trigger = class("Q703719Trigger", GadgetActorProxy)
Q703719Trigger.defaultAlias = "Q703719Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703719Trigger:OnPostDataPrepare()
    print("Q703719Trigger - OnPostDataPrepare")
    this = self
end

function Q703719Trigger:OnPostComponentPrepare()
    print("Q703719Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703719Trigger:TriggerIn()
    print("Q703719Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703719})
    this:DestroySelf()
end

function Q703719Trigger:PreTriggerIn()
    print("Q703719Trigger - PreTriggerIn")
end

function Q703719Trigger:LightUpTriggerIn()
    print("Q703719Trigger - LightUpTriggerIn")
    actorMgr:GetActor("7037"):ShowBlackScreenWithDialogText(0, 2.5, 0, nil, nil, nil, 0, false, true)
end

function Q703719Trigger:TriggerOut()
    print("Q703719Trigger - TriggerOut")
end

return Q703719Trigger
