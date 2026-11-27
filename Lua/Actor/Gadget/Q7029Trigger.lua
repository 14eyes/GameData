require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7029Trigger = class("Q7029Trigger", GadgetActorProxy)
Q7029Trigger.defaultAlias = "Q7029Trigger"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q7029Trigger:OnPostDataPrepare()
    print("Q7029Trigger - OnPostDataPrepare")
    this = self
end

function Q7029Trigger:OnPostComponentPrepare()
    print("Q7029Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(595, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q7029Trigger:TriggerIn()
    print("Q7029Trigger - TriggerIn")
    this:DestroySelf()
end

function Q7029Trigger:PreTriggerIn()
    print("Q7029Trigger - PreTriggerIn")
end

function Q7029Trigger:LightUpTriggerIn()
    print("Q7029Trigger - LightUpTriggerIn")
end

function Q7029Trigger:TriggerOut()
    print("Q7029Trigger - TriggerOut")
end

return Q7029Trigger
