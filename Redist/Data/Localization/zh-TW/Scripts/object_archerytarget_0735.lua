--- Best guess: Displays a message suggesting training items are for trainers, likely for a practice area interaction.
function object_archerytarget_0735(eventid, objectref)
    local var_0000

    if eventid == 1 then
        start_conversation()
        add_dialogue("「我想那些靶子是給訓練師用的。* 你若需要練習，何不去找位訓練師指導呢？」")
    end
    return
end