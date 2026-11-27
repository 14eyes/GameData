require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703005Trigger = class("Q703005Trigger", GadgetActorProxy)
Q703005Trigger.defaultAlias = "Q703005Trigger"
local Q7030ClientConfig = require("Quest/Client/Q7030ClientConfig")

local this
local subIDs = Q7030ClientConfig.SubIDs
local datas = Q7030ClientConfig.Datas
local npcs = Q7030ClientConfig.Npcs
local points = Q7030ClientConfig.Points

function Q703005Trigger:OnPostDataPrepare()
    print("Q703005Trigger - OnPostDataPrepare")
    this = self
end

function Q703005Trigger:OnPostComponentPrepare()
    print("Q703005Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7030)
end

function Q703005Trigger:TriggerIn()
    print("Q703005Trigger - TriggerIn")
    this:DestroySelf()
    actorMgr:GetActor("7030"):EnterSceneLookCamera({x = 9050, y = 2000, z = 1800}, 0, 3, true, false)
end

function Q703005Trigger:PreTriggerIn()
    print("Q703005Trigger - PreTriggerIn")
end

function Q703005Trigger:LightUpTriggerIn()
    print("Q703005Trigger - LightUpTriggerIn")
end

function Q703005Trigger:TriggerOut()
    print("Q703005Trigger - TriggerOut")
end

return Q703005Trigger
