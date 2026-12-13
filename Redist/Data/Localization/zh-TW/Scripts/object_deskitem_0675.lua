--- Best guess: Manages a parrot NPC's interaction, displaying various squawks, treasure hints, or party gold info based on its state or player actions.
function object_deskitem_0675(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        var_0000 = get_object_frame(objectref)
        if var_0000 == 0 then
            var_0001 = object_select_modal()
            set_object_quality(objectref, 15)
            if is_npc(var_0001) then
                bark(var_0001, "「嘿，好痛！」")
                return
            end
            if get_object_shape(var_0001) == 675 and get_object_frame(var_0001) == 10 then
                var_0002 = execute_usecode_array(var_0001, {0, "「我要說出去！」", {17490, 7715}})
                var_0002 = delayed_execute_usecode_array(var_0001, {16, "「寶藏就在」", {17490, 7715}})
                var_0002 = delayed_execute_usecode_array(var_0001, {32, "「南 169」", {17490, 7715}})
                var_0002 = delayed_execute_usecode_array(var_0001, {48, "「東 28」", {17490, 7715}})
            end
        elseif var_0000 == 10 then
            var_0003 = random2(7, 1)
            if var_0003 == 1 then
                var_0002 = execute_usecode_array(objectref, {0, "「嘎！」", {17490, 7715}})
            elseif var_0003 == 2 then
                var_0002 = execute_usecode_array(objectref, {0, "「Polly 想吃餅乾嗎？」", {17490, 7715}})
            elseif var_0003 == 3 or var_0003 == 4 then
                var_0002 = execute_usecode_array(objectref, {0, "「我知道」", {17490, 7715}})
                var_0002 = delayed_execute_usecode_array(objectref, {16, "「寶藏在哪裡！」", {17490, 7715}})
            elseif var_0003 == 5 then
                var_0002 = execute_usecode_array(objectref, {0, "「給我餅乾！」", {17490, 7715}})
            elseif var_0003 == 6 or var_0003 == 7 then
                var_0002 = execute_usecode_array(objectref, {0, "「漂亮鳥兒！」", {17490, 7715}})
                if not npc_id_in_party(2) then
                    var_0002 = delayed_execute_usecode_array(get_npc_name(2), {16, "「醜鳥！」", {17490, 7715}})
                    var_0002 = delayed_execute_usecode_array(objectref, {32, "「醜小子！」", {17490, 7715}})
                    var_0002 = delayed_execute_usecode_array(get_npc_name(2), {48, "「嘿！！」", {17490, 7715}})
                end
            end
        elseif var_0000 == 11 then
            var_0004 = check_inventory_space(359, 359, 644, 357)
            var_0005 = "隊伍金幣： " .. var_0004
            bark(objectref, var_0005)
        elseif var_0000 == 17 or var_0000 == 18 or var_0000 == 19 then
            if not in_usecode(objectref) then
                var_0002 = execute_usecode_array(objectref, {18, 8006, 12, 7947, 19, 8006, 18, 8024, 17, 8006, 17, 7768})
                if not npc_id_in_party(2) then
                    var_0002 = delayed_execute_usecode_array(get_npc_name(2), {4, "「這可真怪異。」", {7762}})
                end
            end
        elseif var_0000 == 20 then
            var_0002 = execute_usecode_array(objectref, {4, -2, 7947, 23, 7768})
        end
    end
    return
end