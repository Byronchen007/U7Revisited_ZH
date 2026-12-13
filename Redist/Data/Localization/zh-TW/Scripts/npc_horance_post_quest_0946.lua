--- Best guess: Manages Horance's post-quest dialogue in Skara Brae, prompting the player to continue their main quest and discussing the town's future.
function npc_horance_post_quest_0946()
    start_conversation()
    local var_0000

    switch_talk_to(141, 1)
    var_0000 = get_player_name()
    add_dialogue("Horance 好奇地打量著你，「你在 Skara Brae 的任務已經完成了。你贏得了我的敬意與終生的感激。」")
    if get_flag(380) then
        add_dialogue("但是……」他在這裡猶豫了一下，彷彿不確定該如何繼續，「……難道你不該回到當初引領你來此的任務嗎？」")
        add_answer("任務")
    end
    add_answer({"告辭", "Skara Brae"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "任務" then
            if not get_flag(432) then
                add_dialogue("「正是如此。我感應到 Caine 的靈魂尚未離開這座島嶼。他不正在等待你的歸來嗎？」")
            else
                add_dialogue("「我推測，你被帶到不列顛尼亞必有緣由。如果你尚不知曉那是什麼，難道不該去探尋一番嗎？」")
            end
            remove_answer("任務")
        elseif answer == "Skara Brae" then
            add_dialogue("「我打算重建這座城鎮，更要將它打造成一座美麗且聞名遐邇的地方。我誠摯邀你日後重返此地，看看我這番豪語是否成真。」")
            remove_answer("Skara Brae")
        elseif answer == "告辭" then
            add_dialogue("「再會了， " .. var_0000 .. "。願你的追尋一切順遂。」他轉過身去。")
            return
        end
    end
    return
end