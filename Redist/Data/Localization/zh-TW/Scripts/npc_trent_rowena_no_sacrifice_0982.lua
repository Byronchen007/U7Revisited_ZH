--- Best guess: Manages a dialogue with Trent and Rowena after their reunion, where they refuse a sacrifice and focus on their love, with an option to end the conversation.
function npc_trent_rowena_no_sacrifice_0982()
    start_conversation()
    local var_0000, var_0001

    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(142)
    if not var_0001 then
        add_dialogue("「天啊，我親愛的丈夫究竟去哪裡了？我一刻也受不了與他分離！」")
        return
    end
    add_dialogue("據你所見，這對夫妻自從重逢以來便一直緊緊相擁，而且短期內似乎完全沒有放開的打算。")
    while true do
        add_answer("告辭")
        add_answer("犧牲")
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)
        if lower == "犧牲" then
            remove_answer("犧牲")
            if not get_flag(413) then
                switch_talk_to(142, 1)
                add_dialogue("「不， " .. var_0000 .. "。她就是我的性命。若你帶走她，便是奪走我的心。」Trent 緊緊抱住他的妻子。")
                set_flag(413, true)
                hide_npc(142)
                switch_talk_to(144, 1)
            else
                add_dialogue("「我不能就這樣離開我的夫君。你一定能體諒的， " .. var_0000 .. ".\"")
            end
        elseif lower == "告辭" then
            add_dialogue("這對夫妻繼續深情地凝望著彼此的雙眼，彷彿想彌補那些年失去的歲月。")
            return
        end
    end
    return
end