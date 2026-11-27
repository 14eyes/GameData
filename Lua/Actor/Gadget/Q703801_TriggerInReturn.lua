require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703801_TriggerInReturn = class("Q703801_TriggerInReturn", GadgetActorProxy)
Q703801_TriggerInReturn.defaultAlias = "Q703801_TriggerInReturn"
local Q7038ClientConfig = require("Quest/Client/Q7038ClientConfig")

local this
local subIDs = Q7038ClientConfig.SubIDs
local datas = Q7038ClientConfig.Datas
local npcs = Q7038ClientConfig.Npcs
local points = Q7038ClientConfig.Points

function Q703801_TriggerInReturn:OnPostDataPrepare()
    print("Q703801_TriggerInReturn - OnPostDataPrepare")
    this = self
end

function Q703801_TriggerInReturn:OnPostComponentPrepare()
    print("Q703801_TriggerInReturn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(150, 150, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7038)
end

function Q703801_TriggerInReturn:TriggerIn()
    print("Q703801_TriggerInReturn - TriggerIn")
    actorMgr:GetActor("7038"):TransmitPlayerWithQuestIdByData(703801, 1, datas.TransmitData_Q703801, nil, nil, nil)
end

function Q703801_TriggerInReturn:PreTriggerIn()
    print("Q703801_TriggerInReturn - PreTriggerIn")
end

function Q703801_TriggerInReturn:LightUpTriggerIn()
    print("Q703801_TriggerInReturn - LightUpTriggerIn")
end

function Q703801_TriggerInReturn:TriggerOut()
    print("Q703801_TriggerInReturn - TriggerOut")
end

return Q703801_TriggerInReturn
