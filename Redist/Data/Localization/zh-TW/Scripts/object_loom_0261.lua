--- Loom (shape 261).
--- Double-click alone: hint to thread it first.
--- Production is driven by spindle (654) → click loom (see object_spindle_0654).

function object_loom_0261(eventid, objectref)
    if eventid == 1 then
        if utility_apply_value_action_alt_1023 then
            utility_apply_value_action_alt_1023(
                "「我想使用織布機前，得先替它穿好線才行。」")
        else
            item_say(
                "「我想使用織布機前，得先替它穿好線才行。」",
                objectref)
        end
    end
end
