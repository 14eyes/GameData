require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702318_TriggerIn02 = class("Q702318_TriggerIn02", GadgetActorProxy)
Q702318_TriggerIn02.defaultAlias = "Q702318_TriggerIn02"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702318_TriggerIn02:OnPostDataPrepare()
    print("Q702318_TriggerIn02 - OnPostDataPrepare")
    this = self
end

function Q702318_TriggerIn02:OnPostComponentPrepare()
    print("Q702318_TriggerIn02 - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702318_TriggerIn02:TriggerIn()
    print("Q702318_TriggerIn02 - TriggerIn")
    actorMgr:GetActor("7023"):TransmitPlayerWithQuestIdByData(702318, 1, datas.TransmitData_Q702318, nil, nil, nil)
end

function Q702318_TriggerIn02:PreTriggerIn()
    print("Q702318_TriggerIn02 - PreTriggerIn")
end

function Q702318_TriggerIn02:LightUpTriggerIn()
    print("Q702318_TriggerIn02 - LightUpTriggerIn")
end

function Q702318_TriggerIn02:TriggerOut()
    print("Q702318_TriggerIn02 - TriggerOut")
end

return Q702318_TriggerIn02
