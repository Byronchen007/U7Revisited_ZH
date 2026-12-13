--- Best guess: Handles a child NPC interaction, prompting return to Lady Tory or commenting on party size, possibly for a quest.
function object_baby_0730(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        if get_object_frame(objectref) == 2 then
            start_conversation()
            add_dialogue("「感謝上蒼！這孩子還活著。必須立刻將他送回 Lady Tory 身邊！」")
        else
            var_0001 = object_select_modal()
            var_0002 = get_object_shape(var_0001)
            if var_0002 == 987 then
                start_conversation()
                add_dialogue("「抱歉了，我的朋友，你不覺得那樣會太擠了嗎？」")
            elseif var_0002 == 992 then
                set_object_shape(var_0001, 987)
                -- call [0001] (0925H, unmapped)
                utility_item_quantity_adjust_1061(objectref)
            else
                -- call [0002] (08FDH, unmapped)
                utility_item_prop76_action_1021(60)
            end
        end
    end
    return
end