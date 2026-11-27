require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714614Trigger = class("Q7714614Trigger", GadgetActorProxy)
Q7714614Trigger.defaultAlias = "Q7714614Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714614Trigger:OnPostDataPrepare()
    print("Q7714614Trigger - OnPostDataPrepare")
    this = self
end

function Q7714614Trigger:OnPostComponentPrepare()
    print("Q7714614Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(38.934227, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714614Trigger:TriggerIn()
    print("Q7714614Trigger - TriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId_7714614, function(arg1)
        actorUtils.FinishQuestID(false, 7714614)
        this:DestroySelf()
    end)
end

function Q7714614Trigger:PreTriggerIn()
    print("Q7714614Trigger - PreTriggerIn")
end

function Q7714614Trigger:LightUpTriggerIn()
    print("Q7714614Trigger - LightUpTriggerIn")
end

function Q7714614Trigger:TriggerOut()
    print("Q7714614Trigger - TriggerOut")
end

return Q7714614Trigger
