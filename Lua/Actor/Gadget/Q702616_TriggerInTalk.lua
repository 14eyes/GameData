require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702616_TriggerInTalk = class("Q702616_TriggerInTalk", GadgetActorProxy)
Q702616_TriggerInTalk.defaultAlias = "Q702616_TriggerInTalk"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702616_TriggerInTalk:OnPostDataPrepare()
    print("Q702616_TriggerInTalk - OnPostDataPrepare")
    this = self
end

function Q702616_TriggerInTalk:OnPostComponentPrepare()
    print("Q702616_TriggerInTalk - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702616_TriggerInTalk:TriggerIn()
    print("Q702616_TriggerInTalk - TriggerIn")
    actorMgr:GetActor("7026"):CreateQuestNpcById(702616, 17203, 0, false, 0)
    actorMgr:GetActor("7026"):RequestInteraction(npcs.Npc17203.alias, "", true)
    this:DestroySelf()
end

function Q702616_TriggerInTalk:PreTriggerIn()
    print("Q702616_TriggerInTalk - PreTriggerIn")
end

function Q702616_TriggerInTalk:LightUpTriggerIn()
    print("Q702616_TriggerInTalk - LightUpTriggerIn")
end

function Q702616_TriggerInTalk:TriggerOut()
    print("Q702616_TriggerInTalk - TriggerOut")
end

return Q702616_TriggerInTalk
