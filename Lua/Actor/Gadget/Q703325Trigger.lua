require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703325Trigger = class("Q703325Trigger", GadgetActorProxy)
Q703325Trigger.defaultAlias = "Q703325Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703325Trigger:OnPostDataPrepare()
    print("Q703325Trigger - OnPostDataPrepare")
    this = self
end

function Q703325Trigger:OnPostComponentPrepare()
    print("Q703325Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703325Trigger:TriggerIn()
    print("Q703325Trigger - TriggerIn")
    actorMgr:GetActor("7033"):ShowTutorialDialog(2977, nil)
    this:DestroySelf()
end

function Q703325Trigger:PreTriggerIn()
    print("Q703325Trigger - PreTriggerIn")
end

function Q703325Trigger:LightUpTriggerIn()
    print("Q703325Trigger - LightUpTriggerIn")
end

function Q703325Trigger:TriggerOut()
    print("Q703325Trigger - TriggerOut")
end

return Q703325Trigger
