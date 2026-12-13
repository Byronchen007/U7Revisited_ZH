--- Best guess: Manages Eiko's dialogue, discussing her quest for vengeance against Iskander Ironheart, with flag-based progression.
function npc_eiko_0015(eventid, objectref)
    local var_0000, var_0001

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(15)
    var_0000 = get_lord_or_lady()
    var_0001 = utility_npc_in_party_no_status_1015(48)
    if get_flag(708) and not get_flag(709) then
        add_answer("手下留情")
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(708) then
        add_dialogue("你看見一名美豔動人的東方女子，她全身上下全副武裝。")
        set_flag(708, true)
    else
        add_dialogue("「你還想再和我說話嗎？」 Eiko 問道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我的名字是 Eiko 。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            if not get_flag(709) then
                add_dialogue("「我沒有職業，只有一項使命。這項使命是我與同父異母的姊妹 Amanda 共同背負的。」")
                add_answer("使命")
            else
                add_dialogue("「既然使命已經了結，我們正準備離開這座地牢。」")
            end
            add_answer("Amanda")
        elseif answer == "使命" then
            add_dialogue("「十八年前，我的父親慘遭一隻名叫 Iskander Ironheart 的獨眼巨人殺害。我同父異母的姊妹 Amanda 與我是他僅存的血脈，我們立誓要為他報仇雪恨。」")
            set_flag(731, true)
            remove_answer("使命")
            add_answer({"Iskander", "父親"})
        elseif answer == "父親" then
            add_dialogue("「我們的父親是位名叫 Kalideth 的法師。二十多年來，乙太波的紊亂導致魔法失靈，更令所有法師陷入瘋狂，他生前一直致力於追查這背後的根源。」")
            if var_0001 then
                switch_talk_to(48)
                add_dialogue("「我們的父親既睿智又仁慈。他的死是整個不列顛尼亞的損失。」她抽了抽鼻子。")
                if not get_flag(709) then
                    add_dialogue("「殺害他的兇手死有餘辜。」")
                end
                hide_npc(48)
                switch_talk_to(15)
            end
            remove_answer("父親")
        elseif answer == "Amanda" then
            add_dialogue("「直到父親過世之後，我們兩人才知道彼此的存在。」")
            if var_0001 then
                second_speaker(48, 0, "「我向來隱約覺得世上某處有個姊妹，但我原本以為那只是孩子喪父後難免感到的孤寂。得知彼此的存在，是父親過世以來發生在我身上唯一一件好事。」")
            end
            remove_answer("Amanda")
        elseif answer == "Iskander" then
            add_dialogue("「是啊，我知道我的發音不準確。我聽說他有個較符合人類語言的綽號，是從古老的獨眼巨人語翻譯過來的，但我並不知道那是什麼。」")
            remove_answer("Iskander")
        elseif answer == "手下留情" then
            add_dialogue("你向 Eiko 解釋你所查明的真相。原來 Kalideth 在與 Iskander 交戰時就已經發瘋了，而真正害死 Kalideth 的，正是導致魔法失效與法師心智錯亂的那股禍源！")
            add_dialogue("「既然你已查出殺害我父親的真正元兇，那我原本這場復仇便有失公允了。」")
            if var_0001 and not get_flag(734) then
                second_speaker(48, 0, "「妳怎麼能這麼說？我還以為妳是我的好姊妹！妳這個叛徒！」")
                set_flag(709, true)
            end
            remove_answer("手下留情")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「告辭了。」")
    return
end