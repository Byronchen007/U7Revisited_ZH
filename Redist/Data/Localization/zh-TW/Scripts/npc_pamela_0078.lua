--- Best guess: Manages Pamela's dialogue, the innkeeper at the Out'n'Inn in Cove, discussing her business, her affection for Rayburt and his dog Regal, and room rentals, with flag-based transactions and a loop for party member pricing.
function npc_pamela_0078(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(78)
        end
        add_dialogue("「回頭見！」")
        return
    end

    start_conversation()
    switch_talk_to(78)
    var_0000 = get_schedule_type(get_npc_name(78))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(228) and get_flag(240) then
        add_answer("Rayburt")
    end
    if not get_flag(235) then
        add_dialogue("你看見一位三十多歲、面容和善的女子。")
        set_flag(235, true)
    else
        add_dialogue("「又見面了，您好！」Pamela 說道。")
    end
    add_answer("Out'n Inn")
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 Pamela！」")
            remove_answer("姓名")
            if get_flag(228) then
                add_answer("Rayburt")
            end
            set_flag(240, true)
        elseif answer == "職業" then
            add_dialogue("「我是 Out'n'Inn 旅店的老闆娘。」")
            if var_0000 == 16 or var_0000 == 11 then
                add_dialogue("「若想投宿客房，儘管開口便是！」")
                add_answer("房間")
            elseif var_0000 == 26 then
                add_dialogue("「若是旅途勞頓想歇歇腳過個夜，請務必光臨！」")
            end
        elseif answer == "房間" then
            add_dialogue("「房價相當公道，每人僅需 8 枚金幣。要訂一間嗎？」")
            if ask_yes_no() then
                var_0001 = get_party_members()
                var_0002 = 0
                for i = 1, var_0001 do
                    var_0002 = var_0002 + 1
                end
                var_0006 = var_0002 * 8
                var_0007 = get_party_gold()
                if var_0007 >= var_0006 then
                    var_0008 = add_party_items(true, 359, 255, 641, 1)
                    if not var_0008 then
                        add_dialogue("「你身上東西帶得太多了，拿不下客房鑰匙！」")
                    else
                        add_dialogue("「這是你的客房鑰匙，效期僅至你退房離去為止。」")
                        var_0009 = remove_party_items(var_0006, 644, -359, -359)
                    end
                else
                    add_dialogue("「你手頭的金幣不夠是嗎？那真是可惜。」")
                end
            else
                add_dialogue("「那就改晚再來吧。」")
            end
            remove_answer("房間")
        elseif answer == "Out'n Inn" then
            add_dialogue("「嗯……Cove 可是愛與熱情之都，你難道不知曉嗎？你可得小心點，若在 Cove 停留太久，可是會愛上某個人的！記住我的話！」")
            remove_answer("Out'n Inn")
        elseif answer == "Rayburt" then
            add_dialogue("「喔，他是個多麼出色的男人啊，你不這麼認為嗎？他既深情又認真，長得還很英俊！對了，我也很喜歡 Regal。」")
            remove_answer("Rayburt")
            add_answer("Regal")
        elseif answer == "Regal" then
            add_dialogue("「就一條狗而言，牠長得也挺俊俏的呢！」")
            remove_answer("Regal")
        elseif answer == "告辭" then
            break
        end
    end
    return
end