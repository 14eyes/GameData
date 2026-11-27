require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724804Trigger_2 = class("Q7724804Trigger_2", GadgetActorProxy)
Q7724804Trigger_2.defaultAlias = "Q7724804Trigger_2"
local Q77248ClientConfig = require("Quest/Client/Q77248ClientConfig")

local this
local subIDs = Q77248ClientConfig.SubIDs
local datas = Q77248ClientConfig.Datas
local npcs = Q77248ClientConfig.Npcs
local points = Q77248ClientConfig.Points

function Q7724804Trigger_2:OnPostDataPrepare()
    print("Q7724804Trigger_2 - OnPostDataPrepare")
    this = self
end

function Q7724804Trigger_2:OnPostComponentPrepare()
    print("Q7724804Trigger_2 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(60, 60, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77248)
end

function Q7724804Trigger_2:TriggerIn()
    print("Q7724804Trigger_2 - TriggerIn")
    actorMgr:GetActor("77248"):CallDelayByQuest("", 11, function(arg1)
        actorUtils.FinishQuestID(false, 7724804)
        this:DestroySelf()
    end)
end

function Q7724804Trigger_2:PreTriggerIn()
    print("Q7724804Trigger_2 - PreTriggerIn")
end

function Q7724804Trigger_2:LightUpTriggerIn()
    print("Q7724804Trigger_2 - LightUpTriggerIn")
end

function Q7724804Trigger_2:TriggerOut()
    print("Q7724804Trigger_2 - TriggerOut")
end

return Q7724804Trigger_2
