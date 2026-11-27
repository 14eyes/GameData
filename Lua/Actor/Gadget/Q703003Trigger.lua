require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703003Trigger = class("Q703003Trigger", GadgetActorProxy)
Q703003Trigger.defaultAlias = "Q703003Trigger"
local Q7030ClientConfig = require("Quest/Client/Q7030ClientConfig")

local this
local subIDs = Q7030ClientConfig.SubIDs
local datas = Q7030ClientConfig.Datas
local npcs = Q7030ClientConfig.Npcs
local points = Q7030ClientConfig.Points

function Q703003Trigger:OnPostDataPrepare()
    print("Q703003Trigger - OnPostDataPrepare")
    this = self
end

function Q703003Trigger:OnPostComponentPrepare()
    print("Q703003Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7030)
end

function Q703003Trigger:TriggerIn()
    print("Q703003Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703003})
    this:DestroySelf()
end

function Q703003Trigger:PreTriggerIn()
    print("Q703003Trigger - PreTriggerIn")
end

function Q703003Trigger:LightUpTriggerIn()
    print("Q703003Trigger - LightUpTriggerIn")
end

function Q703003Trigger:TriggerOut()
    print("Q703003Trigger - TriggerOut")
end

return Q703003Trigger
