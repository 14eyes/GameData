require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711310Trigger = class("Q7711310Trigger", GadgetActorProxy)
Q7711310Trigger.defaultAlias = "Q7711310Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711310Trigger:OnPostDataPrepare()
    print("Q7711310Trigger - OnPostDataPrepare")
    this = self
end

function Q7711310Trigger:OnPostComponentPrepare()
    print("Q7711310Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6.360936, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711310Trigger:TriggerIn()
    print("Q7711310Trigger - TriggerIn")
    actorMgr:GetActor("77113"):TransmitPlayerUseCustomizedTplByQuestId(7711310, 2, 6)
end

function Q7711310Trigger:PreTriggerIn()
    print("Q7711310Trigger - PreTriggerIn")
end

function Q7711310Trigger:LightUpTriggerIn()
    print("Q7711310Trigger - LightUpTriggerIn")
end

function Q7711310Trigger:TriggerOut()
    print("Q7711310Trigger - TriggerOut")
end

return Q7711310Trigger
