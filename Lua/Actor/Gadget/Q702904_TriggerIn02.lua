require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702904_TriggerIn02 = class("Q702904_TriggerIn02", GadgetActorProxy)
Q702904_TriggerIn02.defaultAlias = "Q702904_TriggerIn02"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702904_TriggerIn02:OnPostDataPrepare()
    print("Q702904_TriggerIn02 - OnPostDataPrepare")
    this = self
end

function Q702904_TriggerIn02:OnPostComponentPrepare()
    print("Q702904_TriggerIn02 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(45, 18, 15, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702904_TriggerIn02:TriggerIn()
    print("Q702904_TriggerIn02 - TriggerIn")
    actorMgr:GetActor("7029"):ClearNarratorTask()
    actorMgr:GetActor("7029"):QuestNarratorTask(datas.NarratorWithId_Q702904_02, nil)
    actorMgr:GetActor("7029"):EnterSceneLookCamera({x = 1347.807, y = 291.568, z = -985.889}, 1.5, 2.5, true, false)
    this:DestroySelf()
end

function Q702904_TriggerIn02:PreTriggerIn()
    print("Q702904_TriggerIn02 - PreTriggerIn")
end

function Q702904_TriggerIn02:LightUpTriggerIn()
    print("Q702904_TriggerIn02 - LightUpTriggerIn")
end

function Q702904_TriggerIn02:TriggerOut()
    print("Q702904_TriggerIn02 - TriggerOut")
end

return Q702904_TriggerIn02
