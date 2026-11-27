require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711314Trigger_2 = class("Q7711314Trigger_2", GadgetActorProxy)
Q7711314Trigger_2.defaultAlias = "Q7711314Trigger_2"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711314Trigger_2:OnPostDataPrepare()
    print("Q7711314Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q7711314Trigger_2:OnPostComponentPrepare()
    print("Q7711314Trigger_2 - OnPostComponentPrepare")
    this:AddComponentTrigger(8.311742, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711314Trigger_2:TriggerIn()
    print("Q7711314Trigger_2 - TriggerIn")
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_77113141, nil)
    this:DestroySelf()
end

function Q7711314Trigger_2:PreTriggerIn()
    print("Q7711314Trigger_2 - PreTriggerIn")
end

function Q7711314Trigger_2:LightUpTriggerIn()
    print("Q7711314Trigger_2 - LightUpTriggerIn")
end

function Q7711314Trigger_2:TriggerOut()
    print("Q7711314Trigger_2 - TriggerOut")
end

return Q7711314Trigger_2
