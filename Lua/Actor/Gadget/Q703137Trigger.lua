require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703137Trigger = class("Q703137Trigger", GadgetActorProxy)
Q703137Trigger.defaultAlias = "Q703137Trigger"
local Q7031ClientConfig = require("Quest/Client/Q7031ClientConfig")

local this
local subIDs = Q7031ClientConfig.SubIDs
local datas = Q7031ClientConfig.Datas
local npcs = Q7031ClientConfig.Npcs
local points = Q7031ClientConfig.Points

function Q703137Trigger:OnPostDataPrepare()
    print("Q703137Trigger - OnPostDataPrepare")
    this = self
end

function Q703137Trigger:OnPostComponentPrepare()
    print("Q703137Trigger - OnPostComponentPrepare")
    this:AddPolygonTrigger(0, "Q703136Trigger", self.TriggerIn, self.TriggerOut, self.PreTriggerIn, self.LightUpTriggerIn, 7031)
end

function Q703137Trigger:TriggerIn()
    print("Q703137Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703137})
    this:DestroySelf()
end

function Q703137Trigger:PreTriggerIn()
    print("Q703137Trigger - PreTriggerIn")
end

function Q703137Trigger:LightUpTriggerIn()
    print("Q703137Trigger - LightUpTriggerIn")
end

function Q703137Trigger:TriggerOut()
    print("Q703137Trigger - TriggerOut")
end

return Q703137Trigger
