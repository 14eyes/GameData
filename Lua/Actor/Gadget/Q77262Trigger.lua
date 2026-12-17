require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77262Trigger = class("Q77262Trigger", GadgetActorProxy)
Q77262Trigger.defaultAlias = "Q77262Trigger"
local Q77262ClientConfig = require("Quest/Client/Q77262ClientConfig")

local this
local subIDs = Q77262ClientConfig.SubIDs
local datas = Q77262ClientConfig.Datas
local npcs = Q77262ClientConfig.Npcs
local points = Q77262ClientConfig.Points

function Q77262Trigger:OnPostDataPrepare()
    print("Q77262Trigger - OnPostDataPrepare")
    this = self
end

function Q77262Trigger:OnPostComponentPrepare()
    print("Q77262Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77262)
end

function Q77262Trigger:TriggerIn()
    print("Q77262Trigger - TriggerIn")
    actorMgr:GetActor("77262"):ShowBlackScreenWithDialogText(0, 1, 0.5, function(arg1)
        actorMgr:GetActor("77262"):CreateQuestNpcById(7726204, npcs.Npc14235.id, 0, false, 0)
        actorMgr:GetActor("77262"):RequestInteraction(npcs.Npc14235.alias, "", true)
    end, nil, nil, 0, false, true)

    this:DestroySelf()
end

function Q77262Trigger:PreTriggerIn()
    print("Q77262Trigger - PreTriggerIn")
end

function Q77262Trigger:LightUpTriggerIn()
    print("Q77262Trigger - LightUpTriggerIn")
    actorMgr:GetActor("77262"):ShowBlackScreenWithDialogText(0, 1, 0.5, nil, nil, nil, 0, false, true)
end

function Q77262Trigger:TriggerOut()
    print("Q77262Trigger - TriggerOut")
end

return Q77262Trigger
