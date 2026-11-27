require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711809_Hint_Trigger = class("Q7711809_Hint_Trigger", GadgetActorProxy)
Q7711809_Hint_Trigger.defaultAlias = "Q7711809_Hint_Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711809_Hint_Trigger:OnPostDataPrepare()
    print("Q7711809_Hint_Trigger - OnPostDataPrepare")
    this = self
end

function Q7711809_Hint_Trigger:OnPostComponentPrepare()
    print("Q7711809_Hint_Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(18.5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711809_Hint_Trigger:TriggerIn()
    print("Q7711809_Hint_Trigger - TriggerIn")
    actorMgr:GetActor("77118"):QuestNarratorTask(datas.NarratorWithIdRoboT, nil)
    this:DestroySelf()
end

function Q7711809_Hint_Trigger:PreTriggerIn()
    print("Q7711809_Hint_Trigger - PreTriggerIn")
end

function Q7711809_Hint_Trigger:LightUpTriggerIn()
    print("Q7711809_Hint_Trigger - LightUpTriggerIn")
end

function Q7711809_Hint_Trigger:TriggerOut()
    print("Q7711809_Hint_Trigger - TriggerOut")
end

return Q7711809_Hint_Trigger
