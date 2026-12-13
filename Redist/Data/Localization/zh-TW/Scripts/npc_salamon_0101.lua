--- Best guess: Handles dialogue with Salamon, a wise Emp leader in Yew, discussing Emp dietary habits, Silverleaf tree homes, and a contract to stop a woodcutter from cutting down Silverleaf trees, with Trellek's involvement requiring player action.
function npc_salamon_0101(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        var_0000 = utility_party_has_items_1073(359, 359, 772, 1, 357) --- Guess: Checks item in inventory
        switch_talk_to(101)
        if not get_flag(340) then
            if not var_0000 then
                add_dialogue("那隻生物對你視若無睹。")
                abort()
            end
            npc_ape_honey_request_0991() --- Guess: Interacts with Emp leader
        end
        if not get_flag(319) then
            if not get_flag(316) then
                add_dialogue("你看見一隻面容枯槁、似猿類的雌性生物。")
                set_flag(316, true)
            else
                add_dialogue("你看見一位年邁乾瘦的雌性森靈。")
            end
            set_flag(319, true)
        else
            add_dialogue("「致意已予你，人類。」")
        end
        if get_flag(299) then
            add_answer("Trellek")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是 Salamon，」她說道。")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「我沒有職業。所有森靈皆無職業。採集食物與搭建居所方為森靈之事。」")
                if not get_flag(305) then
                    add_dialogue("她嚴肅地打量了你一眼。")
                    add_dialogue("「有一項任務是給 Trellek 的。」")
                    set_flag(337, true)
                    add_answer("Trellek")
                end
                add_answer({"搭建居所", "採集食物"})
            elseif var_0001 == "搭建居所" then
                add_dialogue("「銀葉樹正是森靈家園所在之處。」")
                remove_answer("搭建居所")
            elseif var_0001 == "採集食物" then
                add_dialogue("「唯有果實、蔬菜與乳製品會被森靈所食。麵包亦在食用之列。」")
                remove_answer("採集食物")
                add_answer({"僅此而已", "麵包", "乳製品", "果實與蔬菜"})
            elseif var_0001 == "乳製品" then
                add_dialogue("「鮮奶、乳酪與奶油皆屬於乳製品。」")
                remove_answer("乳製品")
            elseif var_0001 == "麵包" then
                add_dialogue("「麵包對森靈而言難以製作。爐灶與烤爐皆非森靈所擁有。但麵包深受喜愛。」")
                remove_answer("麵包")
            elseif var_0001 == "果實與蔬菜" then
                add_dialogue("「果實與蔬菜是我們的最愛。其中多數皆是甘甜的。」")
                remove_answer("果實與蔬菜")
                add_answer("甘甜")
            elseif var_0001 == "甘甜" then
                add_dialogue("「甘甜之物為森靈所渴求。蜂蜜最為甘美！更多的蜂蜜正為你所擁有嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("她的雙眼睜大，雙唇微張，露出了一個充滿期盼的燦爛笑容。")
                    add_dialogue("「更多的蜂蜜將由你獻出嗎？」")
                    var_0002 = select_option()
                    if var_0002 then
                        var_0003 = utility_party_has_items_1073(359, 359, 772, 1, 357) --- Guess: Checks item in inventory
                        if var_0003 then
                            add_dialogue("「謝意已致予你，」她邊說邊接過蜂蜜。")
                        else
                            add_dialogue("「一場惡劣的戲弄由你施展了，」她皺著眉頭說道。")
                            abort()
                        end
                    else
                        add_dialogue("她看來有些驚訝，但很快便恢復了平靜。")
                        add_dialogue("「你的心意已為我所理解，」她嘆息道。")
                    end
                else
                    add_dialogue("她嘆了口氣，顯然十分失望。")
                end
                remove_answer("甘甜")
            elseif var_0001 == "僅此而已" then
                add_dialogue("「亡故動物的血肉——也就是被人類稱作『肉』的東西——絕不會被森靈所食。」")
                add_answer({"肉類", "亡故動物血肉"})
                remove_answer("僅此而已")
            elseif var_0001 == "肉類" then
                add_dialogue("「肉類毫無美味可言，」她打了個冷顫。「那並非我們所偏愛之物！」")
                remove_answer("肉類")
            elseif var_0001 == "亡故動物血肉" then
                add_dialogue("「一切暴力皆為森靈所痛恨。任何殺戮皆非所願，哪怕是為了你們人類所謂的食物亦然。」")
                remove_answer("亡故動物血肉")
            elseif var_0001 == "Trellek" then
                if get_flag(304) then
                    if not get_flag(299) then
                        var_0004 = utility_party_has_items_1073(359, 3, 797, 1, 357) --- Guess: Checks item in inventory
                        if var_0004 then
                            add_dialogue("她從你手中接過文書，見到 Ben 的簽名時露出了微笑。「Trellek 已被准許與你同行。好運與迅捷已祝願予你。」")
                            var_0005 = remove_party_items(false, 359, 3, 797, 1) --- Guess: Deducts item and adds item
                            set_flag(305, true)
                        else
                            add_dialogue("「簽妥的契約必須親眼為我所見。」")
                        end
                    else
                        add_dialogue("「准許將於日後給予你。還有一項任務必須先被完成。」")
                        add_dialogue("「森林西側住著一名伐木工。銀葉樹正被他不斷砍伐。森靈的家園皆築於銀葉樹上。契約必須由那名伐木工簽署以停止此事。」")
                        if not get_flag(298) then
                            add_dialogue("「我的條件已被你所理解了嗎？」不等你回答，她便將一份文書遞給了你。")
                            var_0006 = add_party_items(false, 359, 3, 797, 1) --- Guess: Checks inventory space
                            if var_0006 then
                                add_dialogue("「這份契約現已歸你所持有了。」")
                                set_flag(298, true)
                            else
                                add_dialogue("「你的行囊中沒有足夠的空間容納這份契約。」")
                            end
                        end
                    end
                else
                    add_dialogue("「Trellek 是另一位森靈。他應當由你去與之交談。」")
                    add_dialogue("「森林與銀葉樹正遭受嚴重的摧殘。這場破壞是由你的族類所釀成，人類。挽回這場破壞的責任，同樣屬於你，人類。」")
                    add_dialogue("「Trellek 應當由你前去尋訪，」她語氣堅定地說道。「應當請他與你同行。」")
                end
                remove_answer("Trellek")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「我的期盼是願你安康，人類。」")
    elseif eventid == 0 then
        var_0007 = get_schedule(101) --- Guess: Gets object state
        if var_0007 == 11 and var_0000 then
            var_0008 = random(1, 4)
            if var_0008 == 1 then
                var_0009 = "「問候已致予你。」"
            elseif var_0008 == 2 then
                var_0009 = "「自然乃萬物之家園。」"
            elseif var_0008 == 3 then
                var_0009 = "「美好的一日已被期盼予你。」"
            elseif var_0008 == 4 then
                var_0009 = "「自然充滿智慧。」"
            end
            bark(101, var_0009)
        end
    end
end