require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702912_TriggerOutRoom = class("Q702912_TriggerOutRoom", GadgetActorProxy)
Q702912_TriggerOutRoom.defaultAlias = "Q702912_TriggerOutRoom"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702912_TriggerOutRoom:OnPostDataPrepare()
    print("Q702912_TriggerOutRoom - OnPostDataPrepare")
    this = self
end

function Q702912_TriggerOutRoom:OnPostComponentPrepare()
    print("Q702912_TriggerOutRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702912_TriggerOutRoom:TriggerIn()
    print("Q702912_TriggerOutRoom - TriggerIn")
    actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20389, pointId = 1, dungeonId = 1345, questId = 702912, questPointCfgId = 1}, datas.__EmbedClientConfig_36, nil, nil)
    this:DestroySelf()
end

function Q702912_TriggerOutRoom:PreTriggerIn()
    print("Q702912_TriggerOutRoom - PreTriggerIn")
end

function Q702912_TriggerOutRoom:LightUpTriggerIn()
    print("Q702912_TriggerOutRoom - LightUpTriggerIn")
end

function Q702912_TriggerOutRoom:TriggerOut()
    print("Q702912_TriggerOutRoom - TriggerOut")
end

return Q702912_TriggerOutRoom
