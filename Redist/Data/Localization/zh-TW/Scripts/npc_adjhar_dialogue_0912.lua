--- Best guess: Handles dialogue with Adjhar, progressing a quest involving Bollux's sacrifice and the book "The Stone of Castambre".
function npc_adjhar_dialogue_0912()
    local var_0000, var_0001

    start_conversation()
    switch_talk_to(288) --- Guess: Initiates dialogue
    if not get_flag(788) then
        add_answer({"告辭", "犧牲", "不知道"}) --- Guess: Adds dialogue options
        set_flag(788, true)
    else
        add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
    end
    if not get_flag(798) then
        add_answer("接下來呢") --- Guess: Adds dialogue option
    end
    while true do
        if compare_answer("Don't know", 1) then
            add_dialogue("「他跪在遺體旁，檢視著另一尊魔像⋯⋯」")
            remove_answer({"犧牲", "不知道"}) --- Guess: Removes dialogue options
            add_dialogue("「我必須幫助他，就像他當初幫助我一樣！你願意協助嗎？」")
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                add_dialogue("「太好了，」他明顯鬆了一口氣說道。「預先謝過你了。」")
                set_flag(798, true)
                add_answer({"蠢貨", "職業", "姓名"}) --- Guess: Adds dialogue options
            else
                add_dialogue("「那我只好親自出馬了，」他憤怒地說道⋯⋯」")
                add_dialogue("「他仔細端詳著你。他那石質的面龐⋯⋯」")
                return
            end
        elseif compare_answer("sacrificed", 1) then
            add_dialogue("「你迅速講述了 Bollux 身亡的經過⋯⋯」")
            remove_answer({"犧牲", "不知道"}) --- Guess: Removes dialogue options
            add_dialogue("「我必須幫助他，就像他當初幫助我一樣！你願意協助嗎？」")
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                add_dialogue("「太好了，」他明顯鬆了一口氣說道。「預先謝過你了。」")
                set_flag(798, true)
                add_answer({"蠢貨", "職業", "姓名"}) --- Guess: Adds dialogue options
            else
                add_dialogue("「那我只好親自出馬了，」他憤怒地說道⋯⋯」")
                add_dialogue("「他仔細端詳著你。他那石質的面龐⋯⋯」")
                return
            end
        elseif compare_answer("name", 1) then
            remove_answer("姓名") --- Guess: Removes dialogue option
            add_dialogue("「我是名為 Adjhar 的魔像，願為你效勞。」")
        elseif compare_answer("job", 1) then
            add_dialogue("「我是原則神殿的守護者之一⋯⋯」")
            add_answer({"牆壁", "神殿", "Bollux"}) --- Guess: Adds dialogue options
        elseif compare_answer("Shrines", 1) then
            remove_answer("神殿") --- Guess: Removes dialogue option
            add_dialogue("「你肯定聽過三大原則神殿吧⋯⋯」")
        elseif compare_answer("wall", 1) then
            remove_answer("牆壁") --- Guess: Removes dialogue option
            add_dialogue("「我對那場變故的記憶並不清楚⋯⋯」")
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                add_dialogue("「那麼我們務必設法將他帶回來！⋯⋯」")
            else
                add_dialogue("「真奇怪，」他困惑地說道。「那我就無法解釋自己為何會來到這裡了⋯⋯」")
            end
        elseif compare_answer("Bollux", 1) then
            add_dialogue("「你難道還沒見過他嗎？他是我的兄長，也是我的摯友。」")
            remove_answer("Bollux") --- Guess: Removes dialogue option
            add_answer("兄長") --- Guess: Adds dialogue option
        elseif compare_answer("older", 1) then
            add_dialogue("「Astelleron 大師——事實上，我們都稱他為父親⋯⋯」")
            remove_answer("兄長") --- Guess: Removes dialogue option
        elseif compare_answer("what next", 1) then
            remove_answer("接下來呢") --- Guess: Removes dialogue option
            add_dialogue("「你手上有那本名為《Castambre 之石》的書嗎？」")
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                var_0000 = check_object_inventory(359, 144, 642, 1, 357) --- Guess: Checks inventory
                if var_0000 then
                    add_dialogue("「他的眼中流露出希望的光芒。當他從你手中接過那本書時⋯⋯」")
                    utility_shop_0913() --- External call to quest progression
                else
                    add_dialogue("「我必須親眼看見那本書才能使用它⋯⋯」")
                    set_flag(799, true)
                end
            else
                add_dialogue("「那麼請去把它找回來吧。我相信裡面記載了⋯⋯」")
                set_flag(799, true)
            end
        elseif compare_answer("fool", 1) then
            remove_answer("蠢貨") --- Guess: Removes dialogue option
            add_dialogue("「可憐的 Bollux 並不知道 Castambre 之石的事⋯⋯」")
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                add_dialogue("「你身上帶著它嗎？」")
                if get_dialogue_choice() then --- Guess: Gets dialogue choice
                    var_0000 = check_object_inventory(359, 144, 642, 1, 357) --- Guess: Checks inventory
                    if var_0000 then
                        add_dialogue("「他的眼中流露出希望的光芒。當他從你手中接過那本書時⋯⋯」")
                        utility_shop_0913() --- External call to quest progression
                    else
                        add_dialogue("「我必須親眼看見那本書才能使用它⋯⋯」")
                        set_flag(799, true)
                    end
                else
                    add_dialogue("「那麼請去把它找回來吧。我相信裡面記載了⋯⋯」")
                    set_flag(799, true)
                end
            else
                add_dialogue("「那麼我建議你去我主人的寢室裡搜尋看看⋯⋯」")
            end
        elseif compare_answer("bye", 1) then
            add_dialogue("「對於你的協助，我無以為報，唯有致上我最深切的感激⋯⋯」")
            return
        end
    end
end