--- Best guess: Handles dialogue with Miranda, a Great Council member, discussing women's rights, her son Max, and a bill to protect Lock Lake, asking the player to deliver it to Lord Heather in Cove for signing.
function npc_miranda_0070(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(70)
        var_0000 = get_player_name()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(222) then
            add_answer("已簽署")
        end
        if not get_flag(199) then
            add_dialogue("這是一位親切樸實、面帶溫暖微笑的女子。")
            add_dialogue("「你抵達的消息傳得可真快，聖者！歡迎！」")
            set_flag(199, true)
        else
            add_dialogue("「你好， " .. var_0000 .. "，」Miranda 說道。「很高興再次見到你。」")
        end
        while true do
            coroutine.yield()
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我名叫 Miranda。」")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue("「我在大議會任職。今天我們正在研擬一項法案。當我不在城堡裡時，都在忙著照顧一個年幼的孩子。」")
                add_answer({"孩子", "法案", "大議會"})
            elseif var_0002 == "大議會" then
                add_dialogue("「大議會協助不列顛王制定不列顛尼亞的律法。我很榮幸能成為議會中三位女性議員之一。」")
                add_answer("女性")
                remove_answer("大議會")
            elseif var_0002 == "女性" then
                add_dialogue("「我特別關注這片土地上女性的職責、權益以及她們所能獲得的機會。整體而言，我們的歷史對待女性還算寬厚，但仍有改進的空間。」")
                add_answer("改進")
                remove_answer("女性")
            elseif var_0002 == "改進" then
                add_dialogue("「首先，應該讓更多女性擔任公職。另外就我個人而言，真希望能把英雄奇幻畫作裡那些衣不蔽體的女子給拿掉。」")
                remove_answer("改進")
            elseif var_0002 == "孩子" then
                add_dialogue("Miranda 微笑道：「是的，我兒子的名字叫 Max。」")
                if var_0001 == 2 or var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                    add_dialogue("「他大概在皇家育嬰室裡。」")
                else
                    var_0002 = npc_id_in_party(32) --- Guess: Checks player status
                    if var_0002 then
                        add_dialogue("「他就在這兒呢！Max，跟聖者打聲招呼吧。」")
                        second_speaker(32, 0, "「嗨。我是個有趣的男孩！」")
                        add_dialogue("「他相當早熟呢。」")
                    else
                        add_dialogue("「真不知道他跑到哪兒去了……」")
                    end
                end
                add_dialogue("「顯而易見，他真是遺傳了他父親。或許你見過他？Raymundo——皇家劇院的總監。我們相信 Max 長大後一定會成為一位出色的表演者。」")
                set_flag(105, true)
                remove_answer("孩子")
            elseif var_0002 == "法案" then
                if var_0001 == 2 or var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                    add_dialogue("「Inwisloklem 和我正在起草一項法案，規定在 Cove 附近的 Lock Lake 傾倒任何廢棄物皆屬違法。那座湖已經受到嚴重汙染了。」")
                    add_answer("Cove")
                else
                    add_dialogue("「我想和你談談我們正在起草的新法案。請在正常的辦公時間來議會廳找我，我們再詳談。」")
                end
                remove_answer("法案")
            elseif var_0002 == "Cove" then
                add_dialogue("「你正要前往 Cove 嗎？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「這真是個好消息！或許你能幫我們一個大忙。我們需要把這份法案送交給 Cove 的 Heather 勳爵。他必須審閱並簽署以示批准。我知道你還有更重要的事要忙，無暇跑腿，但若能幫忙，我們將感激不盡。你願意走這一趟嗎？」")
                    var_0004 = select_option()
                    if var_0004 then
                        add_dialogue("「太好了！這就是法案。請在他簽署後帶回來給我。我們非常感謝你。」")
                        var_0005 = add_party_items(true, 359, 4, 797, 1) --- Guess: Checks inventory space
                        if var_0005 then
                            set_flag(106, true)
                        else
                            add_dialogue("「你身上東西太滿了，拿不下這份法案！」")
                        end
                    else
                        add_dialogue("「喔，好吧。我們知道你非常忙碌。我們會再想辦法把法案送過去的。無論如何還是謝謝你。」")
                    end
                else
                    add_dialogue("「你完全不會去 Cove 嗎？好吧，那就算了。別放在心上。」")
                end
                remove_answer("Cove")
            elseif var_0002 == "已簽署" then
                add_dialogue("「你請 Heather 勳爵簽署這份法案了嗎？」")
                var_0006 = select_option()
                if var_0006 then
                    add_dialogue("「太棒了！讓我看看。」")
                    if not get_flag(222) then
                        var_0007 = utility_party_has_items_1073(359, 4, 797, 1, 357) --- Guess: Checks for signed bill
                        if var_0007 then
                            var_0005 = remove_party_items(true, 359, 4, 797, 1) --- Guess: Deducts signed bill
                            if var_0005 then
                                add_dialogue("「看起來沒什麼問題！我們非常感謝你，聖者！」")
                                utility_set_party_quest_prop8_1041(20) --- Guess: Submits signed bill
                            else
                                add_dialogue("「等等，法案在哪裡？你身上沒有啊。希望你沒有弄丟它。你最好趕緊去找找。那可是份重要的文件！」")
                            end
                        else
                            add_dialogue("「等等！法案在哪裡？你身上沒有啊。希望你沒有弄丟它。你最好趕緊去找找。那可是份重要的文件！」")
                        end
                    else
                        add_dialogue("「但你還沒讓人簽署這份法案呢！如果可以的話，請儘快辦妥這件事。」")
                    end
                else
                    add_dialogue("「喔。那麼，下次你去 Cove 的時候，也許能抽空去見見他。」")
                end
                remove_answer("已簽署")
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「希望很快能再見到你，聖者。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(70) --- Guess: Triggers a game event
    end
end