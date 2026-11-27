require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711409Trigger3 = class("Q7711409Trigger3", GadgetActorProxy)
Q7711409Trigger3.defaultAlias = "Q7711409Trigger3"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711409Trigger3:OnPostDataPrepare()
    print("Q7711409Trigger3 - OnPostDataPrepare")
    this = self
end

function Q7711409Trigger3:OnPostComponentPrepare()
    print("Q7711409Trigger3 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(12, 5, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711409Trigger3:TriggerIn()
    print("Q7711409Trigger3 - TriggerIn")
    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711409C3WallBack, nil)
    this:DestroySelf()
end

function Q7711409Trigger3:PreTriggerIn()
    print("Q7711409Trigger3 - PreTriggerIn")
end

function Q7711409Trigger3:LightUpTriggerIn()
    print("Q7711409Trigger3 - LightUpTriggerIn")
end

function Q7711409Trigger3:TriggerOut()
    print("Q7711409Trigger3 - TriggerOut")
end

return Q7711409Trigger3
