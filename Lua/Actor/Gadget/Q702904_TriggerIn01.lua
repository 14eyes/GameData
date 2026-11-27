require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702904_TriggerIn01 = class("Q702904_TriggerIn01", GadgetActorProxy)
Q702904_TriggerIn01.defaultAlias = "Q702904_TriggerIn01"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702904_TriggerIn01:OnPostDataPrepare()
    print("Q702904_TriggerIn01 - OnPostDataPrepare")
    this = self
end

function Q702904_TriggerIn01:OnPostComponentPrepare()
    print("Q702904_TriggerIn01 - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702904_TriggerIn01:TriggerIn()
    print("Q702904_TriggerIn01 - TriggerIn")
    actorMgr:GetActor("7029"):ClearNarratorTask()
    actorMgr:GetActor("7029"):QuestNarratorTask(datas.NarratorWithId_Q702904_01, nil)
    actorMgr:GetActor("7029"):EnterSceneLookCamera({x = 1390.738, y = 286.062, z = -1044.007}, 1.5, 2.5, true, false)
    this:DestroySelf()
end

function Q702904_TriggerIn01:PreTriggerIn()
    print("Q702904_TriggerIn01 - PreTriggerIn")
end

function Q702904_TriggerIn01:LightUpTriggerIn()
    print("Q702904_TriggerIn01 - LightUpTriggerIn")
end

function Q702904_TriggerIn01:TriggerOut()
    print("Q702904_TriggerIn01 - TriggerOut")
end

return Q702904_TriggerIn01
