--- Best guess: Manages a dialogue sequence for joining The Fellowship, handling quest failure, membership offer, and examination prompts.
function utility_ship_0845()
    local var_0000, var_0001, var_0002

    var_0000 = get_schedule_time()  -- part of the day; 7 is night, when the ceremony is held
    if get_flag(150) and get_flag(151) then
        add_dialogue("「好吧，你確實盡力去完成這項任務了。我真不明白為什麼 Destard 洞穴裡的箱子會是空的。不過這件事就別再提了吧，好嗎？」")
        add_dialogue("「既然你已經為友誼會效過一點力，也了解了我們的宗旨，你現在依然想要加入嗎？」")
        var_0001 = ask_yes_no()
        if var_0001 then
            set_flag(141, true)
            add_dialogue("「那麼，友誼會竭誠歡迎你的加入。 ")
            if var_0000 ~= 7 then
                add_dialogue("「你將在今晚的例行聚會上正式入會。屆時請務必前來領取你的徽章。聖者，我們再次向你致謝。」")
                abort()
            else
                add_dialogue("「儀式即將開始。」")
                utility_ship_0847()
            end
            remove_answer("入隊")
        else
            add_dialogue("「我看得出你在思想和人生上，尚未準備好跨出如此勇敢的一步。但請務必記住我們今天談過的事，我的朋友！或許假以時日，你就會準備好了。」")
            abort()
        end
    else
        add_dialogue("「啊，凡事總有個先後順序。我建議你先接受我們的入會測驗，以確定你是否真正需要友誼會的教誨。你願意接受這項測驗嗎？」")
        var_0002 = ask_yes_no()
        if var_0002 then
            save_answers()
            utility_ship_0846()
            restore_answers()
        else
            add_dialogue("「那麼，或許改天再說吧。」")
            abort()
        end
    end
end