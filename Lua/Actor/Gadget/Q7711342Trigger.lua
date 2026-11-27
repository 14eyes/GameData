require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711342Trigger = class("Q7711342Trigger", GadgetActorProxy)
Q7711342Trigger.defaultAlias = "Q7711342Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711342Trigger:OnPostDataPrepare()
    print("Q7711342Trigger - OnPostDataPrepare")
    this = self
end

function Q7711342Trigger:OnPostComponentPrepare()
    print("Q7711342Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8.169581, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711342Trigger:TriggerIn()
    print("Q7711342Trigger - TriggerIn")
    actorMgr:GetActor("77113"):TransmitPlayerUseCustomizedTplByQuestId(7711342, 2, 6)
end

function Q7711342Trigger:PreTriggerIn()
    print("Q7711342Trigger - PreTriggerIn")
end

function Q7711342Trigger:LightUpTriggerIn()
    print("Q7711342Trigger - LightUpTriggerIn")
end

function Q7711342Trigger:TriggerOut()
    print("Q7711342Trigger - TriggerOut")
end

return Q7711342Trigger
