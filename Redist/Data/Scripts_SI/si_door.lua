--- 巨蛇之島通用開關門腳本
function si_door(eventid, objectref)
    if eventid ~= 1 then
        return
    end
    local curFrame = get_object_frame(objectref)
    local sub = curFrame % 4
    if sub == 0 then
        set_object_frame(objectref, curFrame + 1)
        play_sound_effect(30, objectref)
    elseif sub == 1 then
        set_object_frame(objectref, curFrame - 1)
        play_sound_effect(31, objectref)
    else
        bark(objectref, "門鎖住了。")
    end
end
