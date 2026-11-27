require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711409Trigger2 = class("Q7711409Trigger2", GadgetActorProxy)
Q7711409Trigger2.defaultAlias = "Q7711409Trigger2"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711409Trigger2:OnPostDataPrepare()
    print("Q7711409Trigger2 - OnPostDataPrepare")
    this = self
end

function Q7711409Trigger2:OnPostComponentPrepare()
    print("Q7711409Trigger2 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(5, 8, 15, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711409Trigger2:TriggerIn()
    print("Q7711409Trigger2 - TriggerIn")
    actorMgr:GetActor("77114"):EnterSceneLookCameraByParam(datas.SceneLookCameraParamsOut1)
    actorMgr:GetActor("77114"):CallDelayByQuest("", 5, function(arg1)
        actorMgr:GetActor("77114"):EnterSceneLookCameraByParam(datas.SceneLookCameraParamsOut2)
    end)

    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711409C2LookOutside, nil)
    this:DestroySelf()
end

function Q7711409Trigger2:PreTriggerIn()
    print("Q7711409Trigger2 - PreTriggerIn")
end

function Q7711409Trigger2:LightUpTriggerIn()
    print("Q7711409Trigger2 - LightUpTriggerIn")
end

function Q7711409Trigger2:TriggerOut()
    print("Q7711409Trigger2 - TriggerOut")
end

return Q7711409Trigger2
