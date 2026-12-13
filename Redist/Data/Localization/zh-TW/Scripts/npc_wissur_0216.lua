--- Best guess: Manages Wis-Sur's dialogue in Vesper, a paranoid gargoyle mage selling magical items, distrustful of humans.
function npc_wissur_0216(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        switch_talk_to(216)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(661) then
            if not get_flag(3) then
                add_dialogue("你看見一名長著雙翼、氣勢威嚴的石像鬼。")
            else
                add_dialogue("眼前的長翼石像鬼神情狂亂不安。")
            end
            set_flag(661, true)
        else
            if get_flag(3) then
                add_dialogue("「滾開，人類！吾這裡沒有你想要的東西！」Wis-Sur 尖聲喊道。")
            else
                add_dialogue("「歡迎你的到來，人類。」Wis-Sur 說道。")
            end
        end
        if get_flag(3) then
            while true do
                local answer = get_answer()
                if answer == "姓名" then
                    add_dialogue("「不知你為何想知道。」")
                    return
                elseif answer == "職業" then
                    add_dialogue("「販售吾手頭僅有的幾件物品。」")
                    add_answer("販售")
                elseif answer == "販售" then
                    add_dialogue("「想買些什麼嗎？」他仔細端詳著你，彷彿猶豫著是否該賣給你。")
                    add_dialogue("「倒也無妨，」他點頭說道。「請問你需要什麼？」")
                    var_0000 = {"藥水", "藥材", "法術", "再看看"}
                    var_0001 = utility_select_option_string_1035(var_0000)
                    if var_0001 == "再看看" then
                        add_dialogue("「懷疑你根本是在浪費吾的時間！」")
                    elseif var_0001 == "法術" then
                        utility_shop_1100()
                    elseif var_0001 == "藥材" then
                        utility_shopreagents_1098()
                    elseif var_0001 == "藥水" then
                        utility_potion_purchase_1097()
                    end
                elseif answer == "告辭" then
                    add_dialogue("「你還是離開為妙。」")
                    return
                end
            end
        else
            while true do
                local answer = get_answer()
                if answer == "姓名" then
                    add_dialogue("「吾名為 Wis-Sur，意指『智日』。」")
                    remove_answer("姓名")
                elseif answer == "職業" then
                    add_dialogue("「向他人販售魔法物品。」")
                    add_answer({"魔法", "他人"})
                elseif answer == "魔法" then
                    add_dialogue("「對法術、藥材，還是藥水感興趣？」")
                    add_answer({"藥水", "藥材", "法術"})
                    remove_answer("魔法")
                elseif answer == "法術" then
                    utility_shop_1100()
                elseif answer == "藥材" then
                    utility_shopreagents_1098()
                elseif answer == "藥水" then
                    utility_potion_purchase_1097()
                elseif answer == "他人" then
                    add_dialogue("「僅熟悉 Vesper 的其他石像鬼。建議你去問 Ansikart，他認識此地所有的石像鬼。想聽聽下列哪一位的事？」")
                    remove_answer("他人")
                    add_answer({"Anmanivas", "For-Lem", "Lap-Lem", "Aurvidlem"})
                elseif answer == "Aurvidlem" then
                    add_dialogue("「乃 Vesper 的雜貨商。」")
                    remove_answer("Aurvidlem")
                elseif answer == "For-Lem" then
                    add_dialogue("「為鎮上承辦各類雜務。是個優秀且強壯的工人。」")
                    remove_answer("For-Lem")
                elseif answer == "Lap-Lem" then
                    add_dialogue("「乃不列顛尼亞礦業公司的礦工。」")
                    remove_answer("Lap-Lem")
                elseif answer == "Anmanivas" then
                    add_dialogue("「乃不列顛尼亞礦業公司的礦工。」")
                    remove_answer("Anmanivas")
                elseif answer == "告辭" then
                    add_dialogue("「就此別過，人類。」")
                    break
                end
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end