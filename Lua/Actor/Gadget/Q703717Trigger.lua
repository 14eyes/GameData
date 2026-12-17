require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703717Trigger = class("Q703717Trigger", GadgetActorProxy)
Q703717Trigger.defaultAlias = "Q703717Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703717Trigger:OnPostDataPrepare()
    print("Q703717Trigger - OnPostDataPrepare")
    this = self
end

function Q703717Trigger:OnPostComponentPrepare()
    print("Q703717Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703717Trigger:TriggerIn()
    print("Q703717Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703717})
    this:DestroySelf()
end

function Q703717Trigger:PreTriggerIn()
    print("Q703717Trigger - PreTriggerIn")
end

function Q703717Trigger:LightUpTriggerIn()
    print("Q703717Trigger - LightUpTriggerIn")
    actorMgr:GetActor("7037"):ShowBlackScreenWithDialogText(0, 2.5, 0, nil, nil, nil, 0, true, true)
end

function Q703717Trigger:TriggerOut()
    print("Q703717Trigger - TriggerOut")
end

return Q703717Trigger
