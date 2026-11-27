require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713606Trigger = class("Q7713606Trigger", GadgetActorProxy)
Q7713606Trigger.defaultAlias = "Q7713606Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713606Trigger:OnPostDataPrepare()
    print("Q7713606Trigger - OnPostDataPrepare")
    this = self
end

function Q7713606Trigger:OnPostComponentPrepare()
    print("Q7713606Trigger - OnPostComponentPrepare")
    this:AddPolygonTrigger(0, "7_2_WQ7713606_CrowdRegion", self.TriggerIn, self.TriggerOut, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713606Trigger:TriggerIn()
    print("Q7713606Trigger - TriggerIn")
    actorMgr:GetActor("77136"):TransmitPlayerByQuestId(7713606, 1, nil, nil, nil)
    this:DestroySelf()
end

function Q7713606Trigger:PreTriggerIn()
    print("Q7713606Trigger - PreTriggerIn")
end

function Q7713606Trigger:LightUpTriggerIn()
    print("Q7713606Trigger - LightUpTriggerIn")
end

function Q7713606Trigger:TriggerOut()
    print("Q7713606Trigger - TriggerOut")
end

return Q7713606Trigger
