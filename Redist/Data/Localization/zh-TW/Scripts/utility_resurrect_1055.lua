--- Best guess: Resurrects a character, deducting gold if successful, and displays a success or failure message.
---@param cost integer The gold cost for the resurrection service
---@param npc_id integer The NPC ID to resurrect
function utility_resurrect_1055(cost, npc_id)
    local var_0000, var_0001

    var_0000 = resurrect(npc_id)
    if var_0000 then
        add_dialogue("「氣息重回體內。你的同伴活過來了！」")
        var_0001 = remove_party_items(true, -359, -359, 644, cost)
    else
        add_dialogue("「唉，我無力挽回你的朋友。我會為他妥善安葬。你必須振作起來，繼續自己的人生。」")
    end
end