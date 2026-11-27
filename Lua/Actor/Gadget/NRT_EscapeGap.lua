require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local NRT_EscapeGap = class("NRT_EscapeGap", GadgetActorProxy)
NRT_EscapeGap.defaultAlias = "NRT_EscapeGap"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function NRT_EscapeGap:OnPostDataPrepare()
    print("NRT_EscapeGap - OnPostDataPrepare")
    this = self
end

function NRT_EscapeGap:OnPostComponentPrepare()
    print("NRT_EscapeGap - OnPostComponentPrepare")
    this:AddComponentTrigger(13, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function NRT_EscapeGap:TriggerIn()
    print("NRT_EscapeGap - TriggerIn")
    actorMgr:GetActor("77145"):QuestNarratorTask(datas.NarratorWithId_7714505, nil)
    this:DestroySelf()
end

function NRT_EscapeGap:PreTriggerIn()
    print("NRT_EscapeGap - PreTriggerIn")
end

function NRT_EscapeGap:LightUpTriggerIn()
    print("NRT_EscapeGap - LightUpTriggerIn")
end

function NRT_EscapeGap:TriggerOut()
    print("NRT_EscapeGap - TriggerOut")
end

return NRT_EscapeGap
