require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711314Trigger_1 = class("Q7711314Trigger_1", GadgetActorProxy)
Q7711314Trigger_1.defaultAlias = "Q7711314Trigger_1"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711314Trigger_1:OnPostDataPrepare()
    print("Q7711314Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7711314Trigger_1:OnPostComponentPrepare()
    print("Q7711314Trigger_1 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(3.455505, 15.753612, 15.335704, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711314Trigger_1:TriggerIn()
    print("Q7711314Trigger_1 - TriggerIn")
    if actorMgr:GetActor("77113"):GetQuestGlobalVar(7713601) == 1 then
        actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711311, function(arg1)
            this:DestroySelf()
        end)
    else
        actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711315, function(arg1)
            this:DestroySelf()
        end)
    end
end

function Q7711314Trigger_1:PreTriggerIn()
    print("Q7711314Trigger_1 - PreTriggerIn")
end

function Q7711314Trigger_1:LightUpTriggerIn()
    print("Q7711314Trigger_1 - LightUpTriggerIn")
end

function Q7711314Trigger_1:TriggerOut()
    print("Q7711314Trigger_1 - TriggerOut")
end

return Q7711314Trigger_1
