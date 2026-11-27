require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009515Trigger = class("Q7009515Trigger", GadgetActorProxy)
Q7009515Trigger.defaultAlias = "Q7009515Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009515Trigger:OnPostDataPrepare()
    print("Q7009515Trigger - OnPostDataPrepare")
    this = self
end

function Q7009515Trigger:OnPostComponentPrepare()
    print("Q7009515Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009515Trigger:TriggerIn()
    print("Q7009515Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009515)
    this:DestroySelf()
end

function Q7009515Trigger:PreTriggerIn()
    print("Q7009515Trigger - PreTriggerIn")
end

function Q7009515Trigger:LightUpTriggerIn()
    print("Q7009515Trigger - LightUpTriggerIn")
end

function Q7009515Trigger:TriggerOut()
    print("Q7009515Trigger - TriggerOut")
end

return Q7009515Trigger
