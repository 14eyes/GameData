require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702802_TriggerIn = class("Q702802_TriggerIn", GadgetActorProxy)
Q702802_TriggerIn.defaultAlias = "Q702802_TriggerIn"
local Q7028ClientConfig = require("Quest/Client/Q7028ClientConfig")

local this
local subIDs = Q7028ClientConfig.SubIDs
local datas = Q7028ClientConfig.Datas
local npcs = Q7028ClientConfig.Npcs
local points = Q7028ClientConfig.Points

function Q702802_TriggerIn:OnPostDataPrepare()
    print("Q702802_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702802_TriggerIn:OnPostComponentPrepare()
    print("Q702802_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7028)
end

function Q702802_TriggerIn:TriggerIn()
    print("Q702802_TriggerIn - TriggerIn")
end

function Q702802_TriggerIn:PreTriggerIn()
    print("Q702802_TriggerIn - PreTriggerIn")
end

function Q702802_TriggerIn:LightUpTriggerIn()
    print("Q702802_TriggerIn - LightUpTriggerIn")
end

function Q702802_TriggerIn:TriggerOut()
    print("Q702802_TriggerIn - TriggerOut")
end

return Q702802_TriggerIn
