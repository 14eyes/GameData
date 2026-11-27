require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714628Trigger = class("Q7714628Trigger", GadgetActorProxy)
Q7714628Trigger.defaultAlias = "Q7714628Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714628Trigger:OnPostDataPrepare()
    print("Q7714628Trigger - OnPostDataPrepare")
    this = self
end

function Q7714628Trigger:OnPostComponentPrepare()
    print("Q7714628Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15.118155, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714628Trigger:TriggerIn()
    print("Q7714628Trigger - TriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId_7714629, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {7714628})
        this:DestroySelf()
    end)
end

function Q7714628Trigger:PreTriggerIn()
    print("Q7714628Trigger - PreTriggerIn")
end

function Q7714628Trigger:LightUpTriggerIn()
    print("Q7714628Trigger - LightUpTriggerIn")
end

function Q7714628Trigger:TriggerOut()
    print("Q7714628Trigger - TriggerOut")
end

return Q7714628Trigger
