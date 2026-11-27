require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009504Trigger = class("Q7009504Trigger", GadgetActorProxy)
Q7009504Trigger.defaultAlias = "Q7009504Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009504Trigger:OnPostDataPrepare()
    print("Q7009504Trigger - OnPostDataPrepare")
    this = self
end

function Q7009504Trigger:OnPostComponentPrepare()
    print("Q7009504Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009504Trigger:TriggerIn()
    print("Q7009504Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009504)
    this:DestroySelf()
end

function Q7009504Trigger:PreTriggerIn()
    print("Q7009504Trigger - PreTriggerIn")
end

function Q7009504Trigger:LightUpTriggerIn()
    print("Q7009504Trigger - LightUpTriggerIn")
end

function Q7009504Trigger:TriggerOut()
    print("Q7009504Trigger - TriggerOut")
end

return Q7009504Trigger
