require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009501Trigger = class("Q7009501Trigger", GadgetActorProxy)
Q7009501Trigger.defaultAlias = "Q7009501Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009501Trigger:OnPostDataPrepare()
    print("Q7009501Trigger - OnPostDataPrepare")
    this = self
end

function Q7009501Trigger:OnPostComponentPrepare()
    print("Q7009501Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009501Trigger:TriggerIn()
    print("Q7009501Trigger - TriggerIn")
    actorMgr:GetActor("70095"):EnterSceneLookCamera({x = 9833.789, y = -440.156, z = 4203.439}, 0, 3, true, false)
    this:DestroySelf()
end

function Q7009501Trigger:PreTriggerIn()
    print("Q7009501Trigger - PreTriggerIn")
end

function Q7009501Trigger:LightUpTriggerIn()
    print("Q7009501Trigger - LightUpTriggerIn")
end

function Q7009501Trigger:TriggerOut()
    print("Q7009501Trigger - TriggerOut")
end

return Q7009501Trigger
