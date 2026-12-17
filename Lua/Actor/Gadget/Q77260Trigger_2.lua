require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger_2 = class("Q77260Trigger_2", GadgetActorProxy)
Q77260Trigger_2.defaultAlias = "Q77260Trigger_2"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger_2:OnPostDataPrepare()
    print("Q77260Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q77260Trigger_2:OnPostComponentPrepare()
    print("Q77260Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger_2:TriggerIn()
    print("Q77260Trigger_2 - TriggerIn")
    actorMgr:GetActor("77260"):ShowBlackScreenWithDialogText(0.5, 1, 0.5, function(arg1)
        actorMgr:GetActor("77260"):CreateQuestNpcById(7726009, npcs.Npc1338.id, 0, false, 0)
        actorMgr:GetActor("77260"):RequestInteraction(npcs.Npc1338.alias, "", true)
    end, nil, nil, 0, false, true)

    this:DestroySelf()
end

function Q77260Trigger_2:PreTriggerIn()
    print("Q77260Trigger_2 - PreTriggerIn")
end

function Q77260Trigger_2:LightUpTriggerIn()
    print("Q77260Trigger_2 - LightUpTriggerIn")
end

function Q77260Trigger_2:TriggerOut()
    print("Q77260Trigger_2 - TriggerOut")
end

return Q77260Trigger_2
