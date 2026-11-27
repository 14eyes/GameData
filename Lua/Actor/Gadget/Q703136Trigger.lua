require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703136Trigger = class("Q703136Trigger", GadgetActorProxy)
Q703136Trigger.defaultAlias = "Q703136Trigger"
local Q7031ClientConfig = require("Quest/Client/Q7031ClientConfig")

local this
local subIDs = Q7031ClientConfig.SubIDs
local datas = Q7031ClientConfig.Datas
local npcs = Q7031ClientConfig.Npcs
local points = Q7031ClientConfig.Points

function Q703136Trigger:OnPostDataPrepare()
    print("Q703136Trigger - OnPostDataPrepare")
    this = self
end

function Q703136Trigger:OnPostComponentPrepare()
    print("Q703136Trigger - OnPostComponentPrepare")
    this:AddPolygonTrigger(0, "Q703136Trigger", self.TriggerIn, self.TriggerOut, self.PreTriggerIn, self.LightUpTriggerIn, 7031)
end

function Q703136Trigger:TriggerIn()
    print("Q703136Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703136})
    this:DestroySelf()
end

function Q703136Trigger:PreTriggerIn()
    print("Q703136Trigger - PreTriggerIn")
end

function Q703136Trigger:LightUpTriggerIn()
    print("Q703136Trigger - LightUpTriggerIn")
end

function Q703136Trigger:TriggerOut()
    print("Q703136Trigger - TriggerOut")
end

return Q703136Trigger
