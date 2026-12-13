--- Best guess: Manages Betra's dialogue in Terfin, a provisioner skeptical of The Fellowship and concerned about racial tensions.
function npc_betra_0190(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(190)
        var_0000 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(591) then
            add_dialogue("這名石像鬼攤開手掌，大幅度地揮手向你致意。")
            set_flag(591, true)
        else
            add_dialogue("「再次歡迎你，人類，」Betra 說道。")
        end
        if get_flag(574) and not get_flag(591) then
            add_answer("Quaeven")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Betra。初來 Terfin 嗎？」")
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「建議你去詢問智者 Teregus 或酒館老闆 Forbrak，以打聽鎮上的消息。有助於了解建築位置與居民狀況。」")
                else
                    add_dialogue("「歡迎你回到 Terfin。」")
                end
                remove_answer("姓名")
                add_answer({"Betra", "Terfin"})
                set_flag(593, true)
                if get_flag(574) and var_0000 then
                    add_answer("Quaeven")
                end
            elseif answer == "Betra" then
                add_dialogue("「此字意為『微小的勇氣』。」")
                remove_answer("Betra")
            elseif answer == "職業" then
                add_dialogue("「乃販售日用補給之人。」")
                add_answer("買賣")
            elseif answer == "Terfin" then
                add_dialogue("「乃專門劃給渴望生活在自身文化中的我們石像鬼居住的城鎮。」")
                remove_answer("Terfin")
                add_answer({"文化", "專門劃給"})
            elseif answer == "文化" then
                add_dialogue("「我族擁有許多獨特之處——除了外貌之外——使我們與人類有所區別。雖有不同，卻也平等。」")
                remove_answer("文化")
            elseif answer == "專門劃給" then
                add_dialogue("「是由人類安置於此。雖被允許離開，亦可在他處定居，但深知許多人類並不喜歡我們。」")
                remove_answer("專門劃給")
                add_answer("不喜歡")
            elseif answer == "不喜歡" then
                add_dialogue("「實屬莫大諷刺。唯一一個人類與石像鬼人口相當的城鎮，卻也是發生最多種族衝突的地方。」")
                add_dialogue("他聳了聳肩。「或許將這麼多差異強行湊在一起並不明智。真是令人傷感的時代。」")
                remove_answer("不喜歡")
            elseif answer == "買賣" then
                var_0002 = get_schedule_type(get_npc_name(190))
                if var_0002 == 7 then
                    utility_shop_0851()
                else
                    add_dialogue("「僅於上午 9 點至傍晚 6 點之間向你販售物品。非常抱歉，在此時段之外一概不售。」")
                end
            elseif answer == "Quaeven" then
                add_dialogue("聽到這個名字，他露出了微笑。")
                add_dialogue("「是個討人喜歡的年輕石像鬼。」")
                var_0000 = true
                add_answer("加入友誼會")
                remove_answer("Quaeven")
            elseif answer == "加入友誼會" then
                add_dialogue("「加入友誼會？」他搖了搖頭。「那個組織不適合我。維持現狀、虔心侍奉祭壇，我已相當滿足。認為 Quaeven 是受到了友誼會其他成員的誤導。並不信任他們，尤其是 Sarpling。」")
                add_answer({"祭壇", "Sarpling", "誤導"})
                remove_answer("加入友誼會")
            elseif answer == "誤導" then
                add_dialogue("「相信友誼會之中藏有欺瞞，且事情並不如表面所見。相信當初 Quaeven 加入時所得的幸福承諾，是 Quaeven 自己努力實現的，而非友誼會的功勞。」")
                remove_answer("誤導")
            elseif answer == "Sarpling" then
                add_dialogue("「對他的信任程度，就跟能把他扔多遠一樣；而且我肯定會竭盡全力把他扔得越遠越好。」")
                remove_answer("Sarpling")
            elseif answer == "祭壇" then
                add_dialogue("「聽聞過關於摧毀祭壇的謠言。深感憤慨，卻苦無證據。」")
                add_dialogue("「深知只有兩名石像鬼能輕易取得那種武器。我便是其中之一，而 Sarpling 則是另一名。」")
                remove_answer("祭壇")
            elseif answer == "告辭" then
                add_dialogue("「祝你旅途平安，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(190)
    end
    return
end