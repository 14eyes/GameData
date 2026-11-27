require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722617Trigger = class("Q7722617Trigger", GadgetActorProxy)
Q7722617Trigger.defaultAlias = "Q7722617Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722617Trigger:OnPostDataPrepare()
    print("Q7722617Trigger - OnPostDataPrepare")
    this = self
end

function Q7722617Trigger:OnPostComponentPrepare()
    print("Q7722617Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722617Trigger:TriggerIn()
    print("Q7722617Trigger - TriggerIn")
    actorMgr:GetActor("77226"):TransmitPlayerWithQuestIdByData(7722617, 1, datas.TransmitData_7722617, function(arg1)
        actorMgr:GetActor("77226"):ActionSafeCall(function(arg1)
            actorUtils.FinishQuestWithParam({false}, {7722617})
        end)
    end, nil, nil)
end

function Q7722617Trigger:PreTriggerIn()
    print("Q7722617Trigger - PreTriggerIn")
end

function Q7722617Trigger:LightUpTriggerIn()
    print("Q7722617Trigger - LightUpTriggerIn")
end

function Q7722617Trigger:TriggerOut()
    print("Q7722617Trigger - TriggerOut")
end

return Q7722617Trigger
