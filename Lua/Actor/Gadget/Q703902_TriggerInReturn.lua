require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703902_TriggerInReturn = class("Q703902_TriggerInReturn", GadgetActorProxy)
Q703902_TriggerInReturn.defaultAlias = "Q703902_TriggerInReturn"
local Q7039ClientConfig = require("Quest/Client/Q7039ClientConfig")

local this
local subIDs = Q7039ClientConfig.SubIDs
local datas = Q7039ClientConfig.Datas
local points = Q7039ClientConfig.Points

function Q703902_TriggerInReturn:OnPostDataPrepare()
    print("Q703902_TriggerInReturn - OnPostDataPrepare")
    this = self
end

function Q703902_TriggerInReturn:OnPostComponentPrepare()
    print("Q703902_TriggerInReturn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(80, 100, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7039)
end

function Q703902_TriggerInReturn:TriggerIn()
    print("Q703902_TriggerInReturn - TriggerIn")
    actorMgr:GetActor("7039"):TransmitPlayerWithQuestIdByData(703902, 1, datas.TransmitData_Q703902, nil, nil, nil)
end

function Q703902_TriggerInReturn:PreTriggerIn()
    print("Q703902_TriggerInReturn - PreTriggerIn")
end

function Q703902_TriggerInReturn:LightUpTriggerIn()
    print("Q703902_TriggerInReturn - LightUpTriggerIn")
end

function Q703902_TriggerInReturn:TriggerOut()
    print("Q703902_TriggerInReturn - TriggerOut")
end

return Q703902_TriggerInReturn
