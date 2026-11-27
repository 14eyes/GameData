require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711301Trigger = class("Q7711301Trigger", GadgetActorProxy)
Q7711301Trigger.defaultAlias = "Q7711301Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711301Trigger:OnPostDataPrepare()
    print("Q7711301Trigger - OnPostDataPrepare")
    this = self
end

function Q7711301Trigger:OnPostComponentPrepare()
    print("Q7711301Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711301Trigger:TriggerIn()
    print("Q7711301Trigger - TriggerIn")
    actorMgr:GetActor("77113"):EnterSceneLookCamera({x = 9833.789, y = -440.156, z = 4203.439}, 0, 3, true, false)
    this:DestroySelf()
end

function Q7711301Trigger:PreTriggerIn()
    print("Q7711301Trigger - PreTriggerIn")
end

function Q7711301Trigger:LightUpTriggerIn()
    print("Q7711301Trigger - LightUpTriggerIn")
end

function Q7711301Trigger:TriggerOut()
    print("Q7711301Trigger - TriggerOut")
end

return Q7711301Trigger
