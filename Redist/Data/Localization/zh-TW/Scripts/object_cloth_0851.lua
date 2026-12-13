--- Cloth (shape 851).
--- Double-click: examine. Cut into bandages with shears (698) — see object_shears_0698.

function object_cloth_0851(eventid, objectref)
    if eventid == 1 then
        if utility_apply_value_action_alt_1023 then
            utility_apply_value_action_alt_1023(
                "「這看起來是上等的布料，在 Minoc 必定能賣個好價錢。或者，你也可以用大剪刀把它裁成繃帶。」")
        else
            item_say(
                "「這看起來是上等的布料，在 Minoc 必定能賣個好價錢。或者，你也可以用大剪刀把它裁成繃帶。」",
                objectref)
        end
    end
end
