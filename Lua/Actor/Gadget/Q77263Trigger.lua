require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77263Trigger = class("Q77263Trigger", GadgetActorProxy)
Q77263Trigger.defaultAlias = "Q77263Trigger"
local Q77263ClientConfig = require("Quest/Client/Q77263ClientConfig")

local this
local subIDs = Q77263ClientConfig.SubIDs
local datas = Q77263ClientConfig.Datas
local npcs = Q77263ClientConfig.Npcs
local points = Q77263ClientConfig.Points

function Q77263Trigger:OnPostDataPrepare()
    print("Q77263Trigger - OnPostDataPrepare")
    this = self
end

function Q77263Trigger:OnPostComponentPrepare()
    print("Q77263Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77263)
end

function Q77263Trigger:TriggerIn()
    print("Q77263Trigger - TriggerIn")
    actorMgr:GetActor("77263"):ShowBlackScreenWithDialogText(0.5, 1, 0.5, function(arg1)
        actorMgr:GetActor("77263"):CreateQuestNpcById(7726303, npcs.Paimon.id, 0, false, 0)
        actorMgr:GetActor("77263"):RequestInteraction(npcs.Paimon.alias, "", true)
    end, nil, nil, 0, false, true)

    this:DestroySelf()
end

function Q77263Trigger:PreTriggerIn()
    print("Q77263Trigger - PreTriggerIn")
end

function Q77263Trigger:LightUpTriggerIn()
    print("Q77263Trigger - LightUpTriggerIn")
end

function Q77263Trigger:TriggerOut()
    print("Q77263Trigger - TriggerOut")
end

return Q77263Trigger
