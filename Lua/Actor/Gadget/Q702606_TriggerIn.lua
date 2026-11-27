require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702606_TriggerIn = class("Q702606_TriggerIn", GadgetActorProxy)
Q702606_TriggerIn.defaultAlias = "Q702606_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702606_TriggerIn:OnPostDataPrepare()
    print("Q702606_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702606_TriggerIn:OnPostComponentPrepare()
    print("Q702606_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702606_TriggerIn:TriggerIn()
    print("Q702606_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):TransmitPlayerWithQuestIdByData(702624, 1, datas.TransmitData_Q702624, nil, nil, nil)
    this:DestroySelf()
end

function Q702606_TriggerIn:PreTriggerIn()
    print("Q702606_TriggerIn - PreTriggerIn")
end

function Q702606_TriggerIn:LightUpTriggerIn()
    print("Q702606_TriggerIn - LightUpTriggerIn")
end

function Q702606_TriggerIn:TriggerOut()
    print("Q702606_TriggerIn - TriggerOut")
end

return Q702606_TriggerIn
