--- Best guess: Manages a dialogue between Mordra and Rowena in Skara Brae, discussing Rowena's rescue and the need to reunite her with Trent.
function npc_mordra_rowena_dialogue_0961()
    start_conversation()
    local var_0000

    var_0000 = get_player_name()
    add_dialogue("「親愛的 Rowena，看見妳離開那座可怕的高塔，我真是太高興了。」Mordra 的眼中開始泛起喜悅的淚光。")
    switch_talk_to(144, 1)
    add_dialogue("「那裡簡直恐怖極了，但最痛苦的是與我丈夫分離。在 Horance 那裡的整段時間，我覺得自己彷彿只剩下一具空殼。我必須回到 Trent 身邊，才能再次完整。」")
    hide_npc(144)
    switch_talk_to(143)
    add_dialogue("「沒錯，你說得很對。 " .. var_0000 .. "，必須盡快送她回到她丈夫身邊。我相信你會辦妥的。」她話說到一半便停住，轉而向 Rowena 道別。")
    return
end