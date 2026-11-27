require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703902_TriggerInReturn02 = class("Q703902_TriggerInReturn02", GadgetActorProxy)
Q703902_TriggerInReturn02.defaultAlias = "Q703902_TriggerInReturn02"
local Q7039ClientConfig = require("Quest/Client/Q7039ClientConfig")

local this
local subIDs = Q7039ClientConfig.SubIDs
local datas = Q7039ClientConfig.Datas
local points = Q7039ClientConfig.Points

function Q703902_TriggerInReturn02:OnPostDataPrepare()
    print("Q703902_TriggerInReturn02 - OnPostDataPrepare")
    this = self
end

function Q703902_TriggerInReturn02:OnPostComponentPrepare()
    print("Q703902_TriggerInReturn02 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(40, 22, 10, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7039)
end

function Q703902_TriggerInReturn02:TriggerIn()
    print("Q703902_TriggerInReturn02 - TriggerIn")
    actorMgr:GetActor("7039"):TransmitPlayerWithQuestIdByData(703902, 2, datas.TransmitData_Q703902, nil, nil, nil)
end

function Q703902_TriggerInReturn02:PreTriggerIn()
    print("Q703902_TriggerInReturn02 - PreTriggerIn")
end

function Q703902_TriggerInReturn02:LightUpTriggerIn()
    print("Q703902_TriggerInReturn02 - LightUpTriggerIn")
end

function Q703902_TriggerInReturn02:TriggerOut()
    print("Q703902_TriggerInReturn02 - TriggerOut")
end

return Q703902_TriggerInReturn02
