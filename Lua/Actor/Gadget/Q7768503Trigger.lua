require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7768503Trigger = class("Q7768503Trigger", GadgetActorProxy)
Q7768503Trigger.defaultAlias = "Q7768503Trigger"
local Q77685ClientConfig = require("Quest/Client/Q77685ClientConfig")

local this
local subIDs = Q77685ClientConfig.SubIDs
local datas = Q77685ClientConfig.Datas
local npcs = Q77685ClientConfig.Npcs
local points = Q77685ClientConfig.Points

function Q7768503Trigger:OnPostDataPrepare()
    print("Q7768503Trigger - OnPostDataPrepare")
    this = self
end

function Q7768503Trigger:OnPostComponentPrepare()
    print("Q7768503Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77685)
end

function Q7768503Trigger:TriggerIn()
    print("Q7768503Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7768503})
    this:DestroySelf()
end

function Q7768503Trigger:PreTriggerIn()
    print("Q7768503Trigger - PreTriggerIn")
end

function Q7768503Trigger:LightUpTriggerIn()
    print("Q7768503Trigger - LightUpTriggerIn")
end

function Q7768503Trigger:TriggerOut()
    print("Q7768503Trigger - TriggerOut")
end

return Q7768503Trigger
