require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711409Trigger4 = class("Q7711409Trigger4", GadgetActorProxy)
Q7711409Trigger4.defaultAlias = "Q7711409Trigger4"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711409Trigger4:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(arg2)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Q7711409Trigger4:OnPostDataPrepare()
    print("Q7711409Trigger4 - OnPostDataPrepare")
    this = self
end

function Q7711409Trigger4:OnPostComponentPrepare()
    print("Q7711409Trigger4 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(2, 10, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711409Trigger4:TriggerIn()
    print("Q7711409Trigger4 - TriggerIn")
    this:ActorDestroy("Q7711409Trigger3", 77114)
    this:DestroySelf()
end

function Q7711409Trigger4:PreTriggerIn()
    print("Q7711409Trigger4 - PreTriggerIn")
end

function Q7711409Trigger4:LightUpTriggerIn()
    print("Q7711409Trigger4 - LightUpTriggerIn")
end

function Q7711409Trigger4:TriggerOut()
    print("Q7711409Trigger4 - TriggerOut")
end

return Q7711409Trigger4
