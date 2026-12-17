require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703713Trigger = class("Q703713Trigger", GadgetActorProxy)
Q703713Trigger.defaultAlias = "Q703713Trigger"
local Q7037ClientConfig = require("Quest/Client/Q7037ClientConfig")

local this
local subIDs = Q7037ClientConfig.SubIDs
local datas = Q7037ClientConfig.Datas
local npcs = Q7037ClientConfig.Npcs
local points = Q7037ClientConfig.Points

function Q703713Trigger:OnPostDataPrepare()
    print("Q703713Trigger - OnPostDataPrepare")
    this = self
end

function Q703713Trigger:OnPostComponentPrepare()
    print("Q703713Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7037)
end

function Q703713Trigger:TriggerIn()
    print("Q703713Trigger - TriggerIn")
    local actor = actorMgr:GetActor("7037")
    actor.ShowBlackScreenWithDialogText(actor, 0.5, 1, 0, function(arg1)
        actor:PlayCutsceneIndex(703708, function(arg1)
            actorUtils.FinishQuestID(false, 703713)
        end, nil, nil, false)
    end, nil, nil, 0, false, true)

    this:DestroySelf()
end

function Q703713Trigger:PreTriggerIn()
    print("Q703713Trigger - PreTriggerIn")
end

function Q703713Trigger:LightUpTriggerIn()
    print("Q703713Trigger - LightUpTriggerIn")
end

function Q703713Trigger:TriggerOut()
    print("Q703713Trigger - TriggerOut")
end

return Q703713Trigger
