require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720502Trigger_1 = class("Q7720502Trigger_1", GadgetActorProxy)
Q7720502Trigger_1.defaultAlias = "Q7720502Trigger_1"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720502Trigger_1:OnPostDataPrepare()
    print("Q7720502Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7720502Trigger_1:OnPostComponentPrepare()
    print("Q7720502Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720502Trigger_1:TriggerIn()
    print("Q7720502Trigger_1 - TriggerIn")
    actorMgr:GetActor("77205"):QuestNarratorTask(datas.NarratorWithId7720502_2, nil)
    this:DestroySelf()
end

function Q7720502Trigger_1:PreTriggerIn()
    print("Q7720502Trigger_1 - PreTriggerIn")
end

function Q7720502Trigger_1:LightUpTriggerIn()
    print("Q7720502Trigger_1 - LightUpTriggerIn")
end

function Q7720502Trigger_1:TriggerOut()
    print("Q7720502Trigger_1 - TriggerOut")
end

return Q7720502Trigger_1
