require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009522Trigger = class("Q7009522Trigger", GadgetActorProxy)
Q7009522Trigger.defaultAlias = "Q7009522Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009522Trigger:OnPostDataPrepare()
    print("Q7009522Trigger - OnPostDataPrepare")
    this = self
end

function Q7009522Trigger:OnPostComponentPrepare()
    print("Q7009522Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009522Trigger:TriggerIn()
    print("Q7009522Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009522)
    this:DestroySelf()
end

function Q7009522Trigger:PreTriggerIn()
    print("Q7009522Trigger - PreTriggerIn")
end

function Q7009522Trigger:LightUpTriggerIn()
    print("Q7009522Trigger - LightUpTriggerIn")
end

function Q7009522Trigger:TriggerOut()
    print("Q7009522Trigger - TriggerOut")
end

return Q7009522Trigger
