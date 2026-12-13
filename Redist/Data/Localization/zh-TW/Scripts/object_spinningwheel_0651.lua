--- Spinning wheel (shape 651).
--- Double-click alone: hint to use wool on it.
--- Production is driven by wool (653) → click wheel (see object_chest_0653).

function object_spinningwheel_0651(eventid, objectref)
    if eventid == 1 then
        if utility_apply_value_action_alt_1023 then
            utility_apply_value_action_alt_1023(
                "「我猜紡織羊毛會比空轉紡車更有收穫。」")
        else
            item_say(
                "「我猜紡織羊毛會比空轉紡車更有收穫。」",
                objectref)
        end
    end
end
