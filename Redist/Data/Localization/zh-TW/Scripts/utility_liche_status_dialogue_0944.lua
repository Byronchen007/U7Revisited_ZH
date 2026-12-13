--- Best guess: Displays descriptive dialogue about a liche's state, varying based on a flag, likely part of a Skara Brae encounter.
function utility_liche_status_dialogue_0944()
    if not get_flag(453) then
        add_dialogue("你眼前是一具邪惡的巫妖身軀。它紋絲不動，雙眼直視前方。")
    else
        add_dialogue("那名巫妖依然一動也不動，似乎完全沒有察覺你的存在。")
    end
    return
end