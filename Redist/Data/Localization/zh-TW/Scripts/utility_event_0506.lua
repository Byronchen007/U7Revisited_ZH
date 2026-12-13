--- Best guess: Displays dialogue based on item types (275, 721, 989) when triggered, likely indicating environmental events like tremors or instability.
function utility_event_0506(eventid, objectref)
    if get_object_shape(objectref) == 275 then
        utility_apply_value_action_alt_1023("「看來附近那座島嶼的地勢相當不穩定啊。」")
    elseif get_object_shape(objectref) == 721 or get_object_shape(objectref) == 989 then
        utility_apply_value_action_alt_1023("「不列顛尼亞看來有些不對勁。或許不列顛王會知道這場震動的緣由。」")
    end
end