--- Best guess: Manages a paintbrush, allowing painting on specific items (e.g., canvas, ID 837) with pigments, with random feedback messages.
function object_artist_0823(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        var_0000 = get_object_frame(objectref)
        if var_0000 < 2 then
            utility_apply_value_action_1022("「又在玩手指畫啦？」")
        else
            var_0001 = object_select_modal()
            var_0002 = get_object_shape(var_0001)
            if var_0002 == 823 then
                if get_object_frame(var_0001) < 2 then
                    var_0001 = object_select_modal()
                    if get_object_shape(var_0001) == 837 then
                        var_0003 = get_object_frame(var_0001) % 8
                        var_0004 = random2(10, 1)
                        if var_0004 == 1 then
                            var_0005 = "「畫得真不錯！」"
                        elseif var_0004 == 2 then
                            var_0005 = "「你還是別辭掉正職吧。」"
                        elseif var_0004 == 3 then
                            var_0005 = {"「我簡直快", "看不見數字了。」"}
                        elseif var_0004 == 4 then
                            var_0005 = "「別塗出線外了。」"
                        elseif var_0004 == 5 then
                            var_0005 = "「這畫的是什麼？」"
                        end
                        utility_apply_value_action_1022(var_0005)
                        if var_0003 < 7 then
                            get_object_frame(get_object_frame(var_0001) + 1, var_0001)
                        end
                    elseif is_npc(var_0001) then
                        utility_apply_value_action_1022("「在刺青嗎？」")
                    else
                        utility_apply_value_action_1022({"「這顏料漬", "永遠都洗不掉了。」"})
                    end
                end
            else
                utility_apply_value_action_1022("「要用顏料啊！」")
            end
        end
    end
end