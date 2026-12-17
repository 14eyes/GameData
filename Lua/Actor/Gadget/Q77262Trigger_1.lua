require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77262Trigger_1 = class("Q77262Trigger_1", GadgetActorProxy)
Q77262Trigger_1.defaultAlias = "Q77262Trigger_1"
local Q77262ClientConfig = require("Quest/Client/Q77262ClientConfig")

local this
local subIDs = Q77262ClientConfig.SubIDs
local datas = Q77262ClientConfig.Datas
local npcs = Q77262ClientConfig.Npcs
local points = Q77262ClientConfig.Points

function Q77262Trigger_1:OnPostDataPrepare()
    print("Q77262Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77262Trigger_1:OnPostComponentPrepare()
    print("Q77262Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77262)
end

function Q77262Trigger_1:TriggerIn()
    print("Q77262Trigger_1 - TriggerIn")
    actorMgr:GetActor("77262"):ShowBlackScreenWithDialogText(0, 1, 0.5, function(arg1)
        actorMgr:GetActor("77262"):CreateQuestNpcById(7726208, npcs.Npc17532.id, 0, false, 0)
        actorMgr:GetActor("77262"):RequestInteraction(npcs.Npc17532.alias, "", true)
    end, nil, nil, 0, false, true)

    this:DestroySelf()
end

function Q77262Trigger_1:PreTriggerIn()
    print("Q77262Trigger_1 - PreTriggerIn")
end

function Q77262Trigger_1:LightUpTriggerIn()
    print("Q77262Trigger_1 - LightUpTriggerIn")
    actorMgr:GetActor("77262"):ShowBlackScreenWithDialogText(0, 1, 0.5, nil, nil, nil, 0, false, true)
end

function Q77262Trigger_1:TriggerOut()
    print("Q77262Trigger_1 - TriggerOut")
end

return Q77262Trigger_1
