--- Best guess: Manages a dialogue with Trent and Rowena after their reunion in Skara Brae, handling refusal of sacrifice and Rowena's absence, with topic selection.
function npc_trent_rowena_reunion_1008()
    start_conversation()
    local var_0000, var_0001

    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(144)
    if not var_0001 then
        add_dialogue("「哎呀，我得再去找尋我親愛的 Rowena！她究竟去了哪裡呢？」")
        return
    end
    add_dialogue("據你觀察，這對夫婦自重逢以來便一直緊緊相擁，而且短期內似乎絲毫沒有鬆手的意思。")
    add_answer("告辭")
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)
        if lower == "犧牲" then
            if not get_flag(414) then
                switch_talk_to(144, 1)
                add_dialogue("「不， " .. var_0000 .. "。我們好不容易才重逢，你難道就要從我身邊奪走我的摯愛嗎？這樁可怕的差事只好請別人去完成了。」Rowena 緊緊抱住她的丈夫。")
                set_flag(414, true)
                hide_npc(144)
                switch_talk_to(142, 1)
            else
                add_dialogue("「我無法就這樣丟下我的夫人。你一定能體諒吧， " .. var_0000 .. ".\"")
            end
            remove_answer("犧牲")
        elseif lower == "告辭" then
            add_dialogue("這對夫婦繼續深情凝望著彼此的雙眼，彷彿要藉此彌補多年來錯過的時光。")
            return
        end
    end
    return
end