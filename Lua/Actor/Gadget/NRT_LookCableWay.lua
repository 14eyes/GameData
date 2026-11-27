require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_LookCableWay = class("NRT_LookCableWay", GadgetActorProxy)
NRT_LookCableWay.defaultAlias = "NRT_LookCableWay"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_LookCableWay:OnPostDataPrepare()
    print("NRT_LookCableWay - OnPostDataPrepare")
    this = self
end

function NRT_LookCableWay:OnPostComponentPrepare()
    print("NRT_LookCableWay - OnPostComponentPrepare")
    this:AddComponentTrigger(9, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_LookCableWay:TriggerIn()
    print("NRT_LookCableWay - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714507, nil)
    actorMgr:GetActor("77145"):EnterSceneLookCamera(points._QUEST_FIN_FinallyRunPoint_.pos, 0, 2, false, false)
    this:DestroySelf()
end

function NRT_LookCableWay:PreTriggerIn()
    print("NRT_LookCableWay - PreTriggerIn")
end

function NRT_LookCableWay:LightUpTriggerIn()
    print("NRT_LookCableWay - LightUpTriggerIn")
end

function NRT_LookCableWay:TriggerOut()
    print("NRT_LookCableWay - TriggerOut")
end

return NRT_LookCableWay
