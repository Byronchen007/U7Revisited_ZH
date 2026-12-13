--- Best guess: Handles dialogue with Tavenor, an Emp in Yew, discussing Emp lifestyle (food, Silverleaf trees), their aversion to violence, and addressing human destruction of the forest, urging the player to stop cutting Silverleaf trees.
function npc_tavenor_0100(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        var_0000 = utility_party_has_items_1073(359, 359, 772, 1, 357) --- Guess: Checks item in inventory
        switch_talk_to(100)
        if not get_flag(340) then
            if not var_0000 then
                add_dialogue("這隻生物無視了你。")
                abort()
            end
            npc_ape_honey_request_1005() --- Guess: Interacts with Emp
        end
        if not get_flag(318) then
            if not get_flag(316) then
                add_dialogue("你面前的這隻類猿生物極為謹慎地靠了過來。上下打量了你好幾分鐘後，牠朝你歪了歪頭。")
                add_dialogue("「你是人類。」")
                set_flag(316, true)
            else
                add_dialogue("你面前的這隻森靈極為謹慎地靠了過來。上下打量了你好幾分鐘後，他朝你歪了歪頭。")
                add_dialogue("「你是人類。」")
            end
            set_flag(318, true)
        else
            add_dialogue("「你受到我的問候，人類。」Tavenor 緩緩走了過來。")
        end
        add_answer({"告辭", "職業", "姓名"})
        var_0001 = false
        while true do
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「Tavenor 是我的名字。」")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                if not get_flag(302) then
                    add_dialogue("「『職業』的含義不被理解。」")
                    add_answer("解釋職業")
                else
                    add_dialogue("「沒有職業被我擁有。食物是由我和家人採集的。」")
                    add_answer("食物")
                end
            elseif var_0002 == "解釋職業" then
                add_dialogue("「『職業』現在被我理解了。沒有職業被我擁有。食物是由我和家人採集的。」他仔細地看著你。「你的職業是砍伐銀葉樹，對嗎？」")
                set_flag(302, true)
                var_0002 = select_option()
                if var_0002 then
                    add_dialogue("「果不出我所料。你是個威脅。請你務必停手。」他轉身背對著你。")
                    abort()
                else
                    add_dialogue("「實情雖已為我所知，但信任對我而言仍非易事。」")
                    var_0003 = npc_id_in_party(6) --- Guess: Checks player status
                    if var_0003 then
                        add_dialogue("*")
                        second_speaker(6, 0, "「人類所言皆為實話，」Trellek 對另一隻森靈說道。「他是值得信賴的。他的善意已被我感受到。」")
                        add_dialogue("這隻森靈對 Trellek 點了點頭，隨後轉向你。「實情此刻已然明朗。祝你好運。」")
                    else
                        add_dialogue("這隻森靈又注視了你片刻。「你的善意已為我所知。請你擔任傳信使者，拜託人類不要成為破壞者。」")
                    end
                    remove_answer("解釋職業")
                    set_flag(302, true)
                end
                add_answer({"銀葉樹", "食物"})
            elseif var_0002 == "食物" then
                add_dialogue("「水果與牛奶是森靈的食物。尤其水果深得我喜愛。肉類，」他搖了搖頭，")
                add_dialogue("「——並不被森靈所喜愛。」")
                remove_answer("食物")
                add_answer({"牛奶", "水果", "肉類"})
            elseif var_0002 == "牛奶" then
                add_dialogue("「牛奶很好。加了蜂蜜的牛奶更受我喜愛。」")
                if not var_0001 then
                    add_answer("蜂蜜")
                end
                remove_answer("牛奶")
            elseif var_0002 == "銀葉樹" then
                add_dialogue("「銀葉樹是森靈的家園。」")
                remove_answer("銀葉樹")
            elseif var_0002 == "肉類" then
                add_dialogue("「肉類來自被殺害的動物。殺戮是不好的。破壞是不好的。」")
                remove_answer("肉類")
            elseif var_0002 == "水果" then
                add_dialogue("「水果既美味又甘甜——就像蜂蜜一樣！」")
                remove_answer("水果")
                if not var_0001 then
                    add_answer("蜂蜜")
                end
            elseif var_0002 == "蜂蜜" then
                add_dialogue("「蜂蜜是所有森靈最喜愛的食物！」")
                var_0001 = true
                remove_answer("蜂蜜")
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「向你道『再見』。」")
    elseif eventid == 0 then
        abort()
    end
end