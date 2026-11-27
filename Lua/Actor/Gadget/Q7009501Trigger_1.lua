require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009501Trigger_1 = class("Q7009501Trigger_1", GadgetActorProxy)
Q7009501Trigger_1.defaultAlias = "Q7009501Trigger_1"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009501Trigger_1:OnPostDataPrepare()
    print("Q7009501Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7009501Trigger_1:OnPostComponentPrepare()
    print("Q7009501Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009501Trigger_1:TriggerIn()
    print("Q7009501Trigger_1 - TriggerIn")
    actorMgr:GetActor("70095"):EnterSceneLookCamera({x = 9834.031, y = -441.078, z = 4202.997}, 0, 4, true, false)
    this:DestroySelf()
end

function Q7009501Trigger_1:PreTriggerIn()
    print("Q7009501Trigger_1 - PreTriggerIn")
end

function Q7009501Trigger_1:LightUpTriggerIn()
    print("Q7009501Trigger_1 - LightUpTriggerIn")
end

function Q7009501Trigger_1:TriggerOut()
    print("Q7009501Trigger_1 - TriggerOut")
end

return Q7009501Trigger_1
