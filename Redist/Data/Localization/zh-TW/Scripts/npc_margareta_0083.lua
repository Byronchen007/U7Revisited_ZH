--- Best guess: Handles dialogue with Margareta, a gypsy fortune-teller in Minoc, discussing the murders of Frederico and Tania, her husband Jergi, and Sasha's involvement with the Fellowship, warning about its true nature.
function npc_margareta_0083(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(83)
    var_0000 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(254) then
        add_answer({"Tania", "Frederico", "謀殺案"})
    end
    if get_flag(255) then
        add_answer("Sasha")
    end
    if not get_flag(270) then
        add_dialogue("你看見一名年輕迷人的吉普賽女子，她有著充滿智慧、彷彿能洞悉靈魂的雙眼。")
        set_flag(270, true)
    else
        add_dialogue("「你想再和我談談嗎？」Margareta 問道。")
        var_0001 = select_option()
        if var_0001 then
            add_dialogue("「很好。」")
        else
            add_dialogue("「很好。」")
            abort()
        end
    end
    while true do
        var_0002 = get_answer()
        if var_0002 == "姓名" then
            add_dialogue("「Margareta 願為你效勞。」她緩緩說道。")
            remove_answer("姓名")
        elseif var_0002 == "職業" then
            add_dialogue("這名吉普賽女子微微一笑。「為了替你占卜命運。」")
            add_answer("命運")
        elseif var_0002 == "謀殺案" then
            add_dialogue("「我早就知道這件事會發生。我警告過 Frederico，但他不肯聽。」")
            remove_answer("謀殺案")
        elseif var_0002 == "Frederico" then
            add_dialogue("「他是我丈夫的兄弟。他的死令我非常悲傷。」")
            remove_answer("Frederico")
            add_answer("丈夫")
        elseif var_0002 == "丈夫" then
            add_dialogue("「當然，Jergi 是我的丈夫。如今他肩負著在這個動盪時代引領吉普賽族人的重任。」")
            remove_answer("丈夫")
        elseif var_0002 == "Tania" then
            add_dialogue("「她是 Frederico 的妻子，不過這你應該已經知道了吧？她是個好女人。」")
            remove_answer("Tania")
        elseif var_0002 == "Sasha" then
            add_dialogue("Margareta 沉默了片刻。")
            add_dialogue("「他被引入歧途了。不幸的是，他唯有在父母死後才會明白自己的錯誤。」")
            add_answer({"錯誤", "歧途"})
            remove_answer("Sasha")
        elseif var_0002 == "歧途" then
            add_dialogue("「還有許許多多像 Sasha 一樣誤入歧途的人。在他們身上，我看不到未來。」")
            remove_answer("歧途")
        elseif var_0002 == "錯誤" then
            add_dialogue("「你明白我的意思。」")
            if get_flag(6) then
                add_dialogue("「你自己也是其中一員。」")
            else
                add_dialogue("「友誼會。」")
            end
            add_answer("友誼會")
            remove_answer("錯誤")
        elseif var_0002 == "友誼會" then
            if var_0000 and not get_flag(6) then
                add_dialogue("Margareta 看到你的徽章，抬起了雙眼。")
                add_dialogue("「我看見你戴著他們的徽章，但你並不是真正的會員，對吧？當心點——友誼會裡有人會識破你的偽裝。」")
            end
            if get_flag(6) then
                add_dialogue("「你很快就會看清他們的真面目。」")
            else
                add_dialogue("「時候到了，你自然會更了解他們。」")
            end
            remove_answer("友誼會")
        elseif var_0002 == "命運" then
            npc_margareta_fortune_0954() --- Guess: Tells the player's destiny
            remove_answer("命運")
        elseif var_0002 == "告辭" then
            break
        end
    end
    add_dialogue("「再會。願你一路平安。」")
end