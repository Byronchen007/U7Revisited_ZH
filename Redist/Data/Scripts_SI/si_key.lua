--- 巨蛇之島通用鑰匙／鑰匙圈開鎖腳本（Shape 641 / Shape 485）
local SI_DOOR_SHAPES = {225, 246, 270, 376, 432, 433, 471, 516}

local function _si_in_list(val, tbl)
    for _, v in ipairs(tbl) do
        if v == val then
            return true
        end
    end
    return false
end

local function _si_key_matches_quality(key_obj, target_quality)
    if get_object_quality(key_obj) == target_quality then
        return true
    end
    if get_object_shape(key_obj) == 485 and type(get_container_objects) == "function" then
        local found = get_container_objects(key_obj, target_quality, 641, -359)
        if found and found ~= 0 then
            return true
        end
    end
    return false
end

function si_key(eventid, objectref)
    if eventid ~= 1 then
        return
    end
    local target_object = object_select_modal()
    if not target_object or target_object == 0 then
        return
    end

    local target_shape = get_object_shape(target_object)
    local target_quality = get_object_quality(target_object)

    if _si_in_list(target_shape, SI_DOOR_SHAPES) then
        if _si_key_matches_quality(objectref, target_quality) then
            local curFrame = get_object_frame(target_object)
            local sub = curFrame % 4
            if sub == 2 then
                set_object_frame(target_object, curFrame - 2)
                bark(target_object, "已解鎖。")
            elseif sub == 0 then
                set_object_frame(target_object, curFrame + 2)
                bark(target_object, "已上鎖。")
            elseif sub == 1 then
                bark(target_object, "請先關上門。")
            else
                bark(target_object, "無法這樣使用。")
            end
        else
            bark(objectref, "這把鑰匙不合。")
        end
    elseif target_shape == 522 then
        if _si_key_matches_quality(objectref, target_quality) then
            set_object_shape(target_object, 800)
            bark(target_object, "已解鎖。")
        else
            bark(objectref, "這把鑰匙不合。")
        end
    elseif target_shape == 800 then
        if _si_key_matches_quality(objectref, target_quality) then
            local key_inside = false
            local cur = objectref
            while cur and cur ~= 0 and not key_inside do
                if cur == target_object then
                    key_inside = true
                elseif type(get_container) == "function" then
                    cur = get_container(cur)
                else
                    break
                end
            end
            if key_inside then
                bark(356, "鑰匙還在箱子裡！")
            else
                if type(close_gump) == "function" then
                    close_gump(target_object)
                end
                set_object_shape(target_object, 522)
                bark(target_object, "已上鎖。")
            end
        else
            bark(objectref, "這把鑰匙不合。")
        end
    else
        bark(objectref, "這東西不需要用鑰匙。")
    end
end

function object_doorkey_0641(eventid, objectref)
    return si_key(eventid, objectref)
end
