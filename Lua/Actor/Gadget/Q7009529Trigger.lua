require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009529Trigger = class("Q7009529Trigger", GadgetActorProxy)
Q7009529Trigger.defaultAlias = "Q7009529Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009529Trigger:OnPostDataPrepare()
    print("Q7009529Trigger - OnPostDataPrepare")
    this = self
end

function Q7009529Trigger:OnPostComponentPrepare()
    print("Q7009529Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8.556446, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009529Trigger:TriggerIn()
    print("Q7009529Trigger - TriggerIn")
end

function Q7009529Trigger:PreTriggerIn()
    print("Q7009529Trigger - PreTriggerIn")
end

function Q7009529Trigger:LightUpTriggerIn()
    print("Q7009529Trigger - LightUpTriggerIn")
end

function Q7009529Trigger:TriggerOut()
    print("Q7009529Trigger - TriggerOut")
end

return Q7009529Trigger
