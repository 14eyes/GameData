require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720502Trigger = class("Q7720502Trigger", GadgetActorProxy)
Q7720502Trigger.defaultAlias = "Q7720502Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720502Trigger:OnPostDataPrepare()
    print("Q7720502Trigger - OnPostDataPrepare")
    this = self
end

function Q7720502Trigger:OnPostComponentPrepare()
    print("Q7720502Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720502Trigger:TriggerIn()
    print("Q7720502Trigger - TriggerIn")
    actorMgr:GetActor("77205"):QuestNarratorTask(datas.NarratorWithId7720502_1, nil)
    this:DestroySelf()
end

function Q7720502Trigger:PreTriggerIn()
    print("Q7720502Trigger - PreTriggerIn")
end

function Q7720502Trigger:LightUpTriggerIn()
    print("Q7720502Trigger - LightUpTriggerIn")
end

function Q7720502Trigger:TriggerOut()
    print("Q7720502Trigger - TriggerOut")
end

return Q7720502Trigger
