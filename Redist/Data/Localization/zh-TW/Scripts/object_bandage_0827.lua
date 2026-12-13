--- Best guess: Applies bandages to NPCs, checking health status and displaying healing messages or rejection if unnecessary or invalid.
function object_bandage_0827(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        var_0000 = click_on_item()
        if not is_npc(var_0000) then
            utility_apply_value_action_1022("「別弄髒了繃帶。」", objectref)
        else
            var_0001 = get_npc_property(0, var_0000)
            var_0002 = get_npc_property(3, var_0000)
            if var_0002 == var_0001 then
                utility_apply_value_action_alt_1023("「看來並不需要包紮繃帶。」", objectref)
            else
                if var_0000 == get_npc_name(-356) then
                    utility_apply_value_action_1022("「好多了。」", objectref)
                elseif utility_npc_eligibility_check_1079(var_0000) then
                    var_0003 = math.random(1, 3)
                    if var_0003 == 1 then
                        item_say("「啊，好多了！」", var_0000)
                    elseif var_0003 == 2 then
                        item_say("「多謝你！」", var_0000)
                    elseif var_0003 == 3 then
                        item_say("「那看起來好多了。」", var_0000)
                    end
                end
                var_0003 = math.random(1, 4)
                if var_0002 + var_0003 > var_0001 then
                    var_0003 = var_0001 - var_0002
                end
                var_0003 = set_npc_prop(var_0003, 3, var_0000)
                utility_item_quantity_adjust_1061(objectref)
            end
        end
    end
    return
end