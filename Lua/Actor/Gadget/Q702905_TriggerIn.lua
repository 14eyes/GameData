require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702905_TriggerIn = class("Q702905_TriggerIn", GadgetActorProxy)
Q702905_TriggerIn.defaultAlias = "Q702905_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702905_TriggerIn:OnPostDataPrepare()
    print("Q702905_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702905_TriggerIn:OnPostComponentPrepare()
    print("Q702905_TriggerIn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(25, 7, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702905_TriggerIn:TriggerIn()
    print("Q702905_TriggerIn - TriggerIn")
    actorUtils.FinishQuestID(false, 702905)
    this:DestroySelf()
end

function Q702905_TriggerIn:PreTriggerIn()
    print("Q702905_TriggerIn - PreTriggerIn")
end

function Q702905_TriggerIn:LightUpTriggerIn()
    print("Q702905_TriggerIn - LightUpTriggerIn")
end

function Q702905_TriggerIn:TriggerOut()
    print("Q702905_TriggerIn - TriggerOut")
end

return Q702905_TriggerIn
