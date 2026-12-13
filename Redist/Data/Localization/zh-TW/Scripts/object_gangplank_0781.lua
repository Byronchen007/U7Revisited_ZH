--- Best guess: Manages ship gangplank interactions, checking sail state and obstructions, displaying appropriate messages.
function object_gangplank_0781(eventid, objectref)
    if eventid == 1 then
        if not get_item_flag(10, objectref) then
            utility_apply_value_action_alt_1023("「必須先收起船帆，才能放下跳板。」", objectref)
        elseif not utility_gangplank_0809(objectref) then
            utility_apply_value_action_alt_1023("「我看跳板被擋住了。」", objectref)
        end
    end
    return
end