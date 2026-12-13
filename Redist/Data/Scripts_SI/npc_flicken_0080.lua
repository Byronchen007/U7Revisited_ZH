--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=80, Flicken)
function npc_flicken_0080(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(80)
        start_conversation()
        add_dialogue("「站住！你是誰？來此有何目的？」")
        add_dialogue("「誰？從未聽過你這號人物。」")
        add_dialogue("「原來如此。」")
        add_answer({"Pomdirgun", "Simon", "叛徒", "開門", "陌生人", "風暴", "門", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Pomdirgun" then
                add_dialogue("「你殺死了蒙利多城( Monitor )所面臨過的最可怕敵人！他死去的這一天必定會在未來的許多年裡成為慶祝的理由。你得到了我的感謝，以及全蒙利多城( Monitor )的感謝。」")
                remove_answer("Pomdirgun")
            elseif answer == "Simon" then
                add_dialogue("「或許現在 Simon 暴露了哥布林間諜的身份，這座城市會再次安全。話又說回來，我總覺得只要世界上還有一個哥布林活著，我們就永遠無法真正安全。」")
                remove_answer("Simon")
            elseif answer == "叛徒" then
                add_dialogue("「你把我誤認為是個會把時間浪費在閒聊上的人了，")
                add_dialogue("「如果有叛徒，毫無疑問 Marsten 領主大人會揭穿他。同時，我會做好我的職責。」")
                remove_answer("叛徒")
            elseif answer == "開門" then
                add_dialogue("「你是敵是友？」")
                add_dialogue("「我不知道你是朋友…我會讓你進去，但在你與 Marsten 領主大人交談之前，你必須有人護送。」")
                add_dialogue("「你可以在火葬場( Crematorium )找到他，他正在為死者哀悼。沿著路往北走。」")
                add_dialogue("「記住，我們會盯著你的！」")
                remove_answer("開門")
            elseif answer == "陌生人" then
                add_dialogue("「彩色風暴( Colored Storms )和哥布林讓多數人不敢上路，所以在蒙利多城( Monitor )看到陌生人是很罕見的。」")
                add_dialogue("「事實上，挺可疑的…」")
                add_dialogue("「也許你和那個在市中心突然出現的附魔師是一夥的！我們立刻把他關進了監牢。」")
                add_dialogue("「但這場騷動打斷了葬禮儀式。」")
                remove_answer("陌生人")
            elseif answer == "風暴" then
                add_dialogue("「你沒看到最近經過這裡的風暴嗎？即使是騎士也必須躲避大自然的憤怒！」")
                add_dialogue("「你注意到那些閃電了嗎？它有許多種顏色，而且帶有邪惡的魔法特性！」")
                remove_answer("風暴")
            elseif answer == "門" then
                add_dialogue("「沒錯，這確實是一扇門。而且非常堅固。用來擊退任何膽敢嘗試突破這些城牆的敵人。」 「我想你是要我來操作它吧。說得好像我很閒似的…」")
                remove_answer("門")
            else
                break
            end
        end
        end_conversation()
    end
end
