--- Best guess: Handles dialogue with Saralek, an Emp female in the Silverleaf tree, discussing her family, Trellek's desire to join the party, and the need for Salamon's permission. Includes a wisps whistle suggestion.
function npc_saralek_0098(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        var_0000 = utility_party_has_items_1073(359, 359, 772, 1, 357) --- Guess: Checks inventory items
        switch_talk_to(98)
        if not get_flag(340) then
            if not var_0000 then
                add_dialogue("這生物完全不理會你。")
                abort()
            end
            npc_ape_honey_request_0992() --- Guess: Checks Emp interaction
        end
        if not get_flag(317) then
            if not get_flag(316) then
                add_dialogue("這隻類猿的雌性生物顯得有些緊張。")
                set_flag(316, true)
                set_flag(317, true)
            else
                add_dialogue("這隻雌性森靈顯得有些緊張。")
                set_flag(317, true)
            end
        else
            var_0001 = false
            add_dialogue("Saralek 向你致意。「問候被獻給你，人類。」")
            if get_flag(306) then
                add_answer("Trellek")
            end
        end
        if get_flag(305) and not get_flag(344) then
            add_answer("Salamon 的許可")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("她怯生生地退縮了一會兒，隨後小心翼翼地向前邁出一步。「我被稱作 Saralek。」")
                remove_answer("姓名")
                if get_flag(306) and not var_0001 then
                    add_answer("Trellek")
                end
            elseif var_0002 == "職業" then
                add_dialogue("「『職業』不被理解。家族才是你所指的事物嗎？」")
                add_answer("家族")
            elseif var_0002 == "家族" then
                add_dialogue("「是的，我是家族的一員。銀葉樹是我的家園。我與 Trellek 結為伴侶。」")
                remove_answer("家族")
                add_answer({"Trellek", "銀葉樹"})
            elseif var_0002 == "Trellek" then
                add_dialogue("「Trellek 是我的丈夫。」")
                var_0001 = true
                if get_flag(306) and not get_flag(304) then
                    add_dialogue("「Trellek 已被你遇見了？」她自豪地微笑著，又向前走了一步。「什麼話語被他說出了？」")
                    add_answer("加入隊伍")
                end
                remove_answer("Trellek")
            elseif var_0002 == "銀葉樹" then
                add_dialogue("「銀葉樹變得越來越少了。許多樹經常被砍伐。不久之後，將不再有任何銀葉樹可供我們當作居所。」")
                add_answer("砍伐")
                remove_answer("銀葉樹")
            elseif var_0002 == "砍伐" then
                add_dialogue("「樹木被一名手持閃亮鋒利器物的人類砍倒。」")
                remove_answer("砍伐")
            elseif var_0002 == "加入隊伍" then
                add_dialogue("「加入你們是他的願望嗎？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("她沉思了片刻。「他的離去並不被我所願。」她轉過身直視著你。「但是，加入你們或許是明智之舉。」她輕歎了一口氣。")
                    add_dialogue("「來自 Salamon 的許可必須先被取得。隨後我的許可才會被授與。你回到我這裡是必要的步驟。」")
                    set_flag(304, true)
                    add_answer("Salamon")
                else
                    add_dialogue("「那真是太好了！」她看起來十分開心且如釋重負。")
                end
                remove_answer("加入隊伍")
            elseif var_0002 == "Salamon" then
                add_dialogue("「她是一位極為睿智的森靈。許多人類曾被她結識。知識與經驗正是她的天賦。」")
                remove_answer("Salamon")
            elseif var_0002 == "Salamon 的許可" then
                add_dialogue("她的雙眼開始泛起淚光。")
                add_dialogue("「我很抱歉。一個謊言被我說出了。Trellek 的離開不被我所願。許可將不被給予。」")
                add_dialogue("「詢問他的理由是什麼？」")
                add_answer({"沒事", "冒險"})
                if get_flag(312) then
                    add_answer("幽光")
                end
                set_flag(344, true)
                remove_answer("Salamon 的許可")
            elseif var_0002 == "冒險" then
                add_dialogue("「冒險並非 Trellek 的渴望。」")
                remove_answer("冒險")
            elseif var_0002 == "沒事" then
                add_dialogue("她聳了聳肩。")
                remove_answer("沒事")
            elseif var_0002 == "幽光" then
                add_dialogue("她興奮地微笑著。")
                add_dialogue("「你的願望是與幽光會面？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「如何能被 Trellek 幫助的點子已被我想到。幽光能透過 Trellek 的口哨被聯繫。也許一支哨子能由他為你製作。再次與他交談應當成為你的下一步行動。」")
                    set_flag(341, true)
                else
                    add_dialogue("「喔。」她看起來又沮喪了起來。")
                end
                remove_answer({"幽光", "沒事", "冒險"})
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「道別被獻給你，人類。」")
    elseif eventid == 0 then
        abort()
    end
end