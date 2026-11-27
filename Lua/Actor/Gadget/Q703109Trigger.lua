require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703109Trigger = class("Q703109Trigger", GadgetActorProxy)
Q703109Trigger.defaultAlias = "Q703109Trigger"
local Q7031ClientConfig = require("Quest/Client/Q7031ClientConfig")

local this
local subIDs = Q7031ClientConfig.SubIDs
local datas = Q7031ClientConfig.Datas
local npcs = Q7031ClientConfig.Npcs
local points = Q7031ClientConfig.Points

function Q703109Trigger:OnPostDataPrepare()
    print("Q703109Trigger - OnPostDataPrepare")
    this = self
end

function Q703109Trigger:OnPostComponentPrepare()
    print("Q703109Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7031)
end

function Q703109Trigger:TriggerIn()
    print("Q703109Trigger - TriggerIn")
    actorMgr:GetActor("7031"):PlayCutsceneIndex(703109, function(arg1)
        actorUtils.FinishQuestWithParam({false}, {703109})
        this:DestroySelf()
    end, nil, nil, false)
end

function Q703109Trigger:PreTriggerIn()
    print("Q703109Trigger - PreTriggerIn")
end

function Q703109Trigger:LightUpTriggerIn()
    print("Q703109Trigger - LightUpTriggerIn")
end

function Q703109Trigger:TriggerOut()
    print("Q703109Trigger - TriggerOut")
end

return Q703109Trigger
