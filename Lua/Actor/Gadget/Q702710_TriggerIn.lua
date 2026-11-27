require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702710_TriggerIn = class("Q702710_TriggerIn", GadgetActorProxy)
Q702710_TriggerIn.defaultAlias = "Q702710_TriggerIn"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702710_TriggerIn:OnPostDataPrepare()
    print("Q702710_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702710_TriggerIn:OnPostComponentPrepare()
    print("Q702710_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702710_TriggerIn:TriggerIn()
    print("Q702710_TriggerIn - TriggerIn")
    actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20389, pointId = 1, dungeonId = 1345, questId = 702710, questPointCfgId = 2}, datas.__EmbedClientConfig_50, nil, nil)
    this:DestroySelf()
end

function Q702710_TriggerIn:PreTriggerIn()
    print("Q702710_TriggerIn - PreTriggerIn")
end

function Q702710_TriggerIn:LightUpTriggerIn()
    print("Q702710_TriggerIn - LightUpTriggerIn")
end

function Q702710_TriggerIn:TriggerOut()
    print("Q702710_TriggerIn - TriggerOut")
end

return Q702710_TriggerIn
