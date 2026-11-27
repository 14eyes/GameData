require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009509Trigger = class("Q7009509Trigger", GadgetActorProxy)
Q7009509Trigger.defaultAlias = "Q7009509Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009509Trigger:OnPostDataPrepare()
    print("Q7009509Trigger - OnPostDataPrepare")
    this = self
end

function Q7009509Trigger:OnPostComponentPrepare()
    print("Q7009509Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009509Trigger:TriggerIn()
    print("Q7009509Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009509)
    this:DestroySelf()
end

function Q7009509Trigger:PreTriggerIn()
    print("Q7009509Trigger - PreTriggerIn")
end

function Q7009509Trigger:LightUpTriggerIn()
    print("Q7009509Trigger - LightUpTriggerIn")
end

function Q7009509Trigger:TriggerOut()
    print("Q7009509Trigger - TriggerOut")
end

return Q7009509Trigger
