--- Best guess: Manages Phearcy's dialogue in Moonglow, offering food/drink and gossip about townspeople, with a quest about Zelda and Brion.
function npc_phearcy_0163(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(163)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = npc_id_in_party(4)
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = false
        if var_0003 == 7 then
            var_0005 = utility_distance_under_20_1020(250, 163)
            if var_0005 then
                add_dialogue("「抱歉， " .. var_0001 .. "，我晚點再與你交談。但現在我想專心參加這場集會。」")
                return
            else
                add_dialogue("「抱歉， " .. var_0001 .. "，我得趕去參加友誼會的集會了！」")
                return
            end
        end
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if not var_0002 then
            add_dialogue("「哎呀，你好啊，Dupre 爵士。近來一切都還順遂吧？」")
            second_speaker(4, 0, "「向你致意，可敬的 Phearcy。是的，多謝關心，一切都好。」")
        end
        if not get_flag(517) then
            add_dialogue("你看到一名男子對你報以友善的微笑。")
            set_flag(517, true)
        else
            add_dialogue("「我能為你效勞嗎， " .. var_0001 .. "？」Phearcy 問道。")
        end
        if get_flag(474) and not get_flag(473) then
            add_dialogue("「你查出 Zelda 情緒起伏不定的原因了嗎？」")
            var_0006 = ask_yes_no()
            if var_0006 then
                add_dialogue("「太好了。我替你準備茶點時，你正好可以說給我聽。」在他為你準備餐點的同時，你將自己所知關於 Zelda 與 Brion 的事告訴了他。")
                set_flag(473, true)
                var_0007 = add_party_items(true, 359, 377, 15, 5)
                if not var_0007 then
                    add_dialogue("「真可惜， " .. var_0001 .. "。等你身上攜帶的東西少一些、沒那麼沉重時，我再把肉乾交給你。」")
                end
                var_0008 = add_party_items(true, 359, 616, 0, 5)
                if not var_0008 then
                    add_dialogue("「等你身上的行囊輕省些，我就能把飲料交給你了。」")
                end
            else
                add_dialogue("「真是遺憾， " .. var_0001 .. "。或許下次你就會知道了。」")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Phearcy，願為你效勞。」他微微鞠了一躬。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是這座 Moonglow 城裡的酒保。」")
                add_answer({"買賣", "Moonglow"})
            elseif answer == "友誼會" then
                add_dialogue("「哦，你是指這個嗎？」他指著自己的徽章問道。「你沒聽說過友誼會嗎？我強烈建議你去分會找 Rankin 或 Balayna 談談。友誼會為我們城鎮乃至整個不列顛尼亞都做了許多貢獻。我是新現實主義的堅定信徒。」")
                add_answer("新現實主義")
                remove_answer("友誼會")
            elseif answer == "新現實主義" then
                add_dialogue("「那是友誼會的根本宗旨。它由內在力量的三項信條組成：追求團結、信任弟兄，還有……另外一項……哦，對了，你會得到你應得的回報，大概就是這類意思吧。」")
                remove_answer("新現實主義")
            elseif answer == "Moonglow" then
                add_dialogue("「你想打聽城裡某個人的消息嗎？那你可問對人了。這 Moonglow 裡的居民我全都瞭若指掌。我很樂意告訴你住在這裡的店主、學者或農夫的事情。還是說，你感興趣的是訓練師、治療師、法師，或是友誼會的領袖？」")
                remove_answer("Moonglow")
                save_answers()
                add_answer({"領袖", "法師", "治療師", "訓練師", "農夫", "學者", "店主", "不用了"})
            elseif answer == "學者" then
                add_dialogue("「啊，那些博學的學者們。我可以跟你說說 Brion、Nelson、Zelda 和 Jillian 的事。」")
                save_answers()
                add_answer({"Jillian", "Zelda", "Nelson", "Brion", "不用了"})
            elseif answer == "領袖" then
                add_dialogue("「你想打聽的是主事者還是他的書記？」")
                save_answers()
                add_answer({"書記", "主事者", "不用了"})
            elseif answer == "法師" then
                add_dialogue("「啊，是的，Mariah 人非常好。」")
                if get_flag(473) then
                    add_dialogue("「她可以賣給你許多法術。」")
                elseif not var_0004 then
                    add_dialogue("「不過，我更想聊聊 Zelda。」")
                end
                remove_answer("法師")
            elseif answer == "店主" then
                add_dialogue("「她是位裁縫師。Carlyn 真是個好姑娘。我晚上去參加友誼會集會時，都是她在照看酒館。」")
                if not get_flag(473) and not var_0004 then
                    add_dialogue("「不過我比較想談談 Zelda。」")
                end
                remove_answer("店主")
            elseif answer == "Jillian" then
                add_dialogue("「出色的學者，非常和善的女人。她嫁給了 Effrem。」")
                add_answer("Effrem")
                if not get_flag(473) and not var_0004 then
                    add_dialogue("「不過，我更想聊聊 Zelda。」")
                end
                remove_answer("Jillian")
            elseif answer == "Effrem" then
                add_dialogue("「友善的傢伙——我喜歡他。」")
                if get_flag(473) then
                    add_dialogue("「他留在家裡照顧他們的兒子。」")
                elseif not var_0004 then
                    add_dialogue("「不過，我更想聊聊 Brion。」")
                end
                remove_answer("Effrem")
            elseif answer == "訓練師" then
                add_dialogue("「Chad 是個友善的傢伙——我喜歡他。」")
                if not get_flag(473) and not var_0004 then
                    add_dialogue("「不過我更想談談 Brion。」")
                end
                remove_answer("訓練師")
            elseif answer == "農夫" then
                add_dialogue("「Tolemac 和 Cubolt 是兄弟。在 Morz 的協助下，他們經營著一座農場。」")
                if not get_flag(473) and not var_0004 then
                    add_dialogue("「不過我比較想聊聊 Brion。」")
                end
                remove_answer("農夫")
            elseif answer == "治療師" then
                add_dialogue("「友善的傢伙——我喜歡他。他名叫 Elad。」")
                if not get_flag(473) then
                    add_dialogue("「可惜的是，他真正的願望是離開 Moonglow 去尋求冒險。但他放不下對病患的責任感，始終不肯離開。」Phearcy 聳了聳肩。「這倒也不無道理。」")
                elseif not var_0004 then
                    add_dialogue("「不過我覺得 Brion 更有趣些。」")
                end
                remove_answer("治療師")
            elseif answer == "Nelson" then
                add_dialogue("「他是 Brion 的雙胞胎兄弟。」")
                if not get_flag(473) and not var_0004 then
                    add_dialogue("「說到這個，我倒想聊聊 Brion。」")
                end
                remove_answer("Nelson")
            elseif answer == "主事者" then
                add_dialogue("「Rankin 掌管著整個本地分會。如果你對友誼會有任何疑問，他都能為你解答。」")
                remove_answer("主事者")
            elseif answer == "書記" then
                add_dialogue("「如果你對友誼會有任何疑問，Balayna 都能為你解答。」")
                remove_answer("書記")
            elseif answer == "Zelda" or answer == "Brion" then
                if get_flag(473) then
                    add_dialogue("「嗯，如你所知，Brion 是天文台的負責人，而 Lyceaum 的顧問 Zelda 正暗戀著他。」")
                else
                    add_dialogue("「啊，原來你也很好奇。我只知道每次有人在 Zelda 面前提起 Brion 的名字，她嚴肅的表情就會化為微笑。」 「我和你做筆交易。去查明他們倆之間的故事，我就請你和你的夥伴免費吃頓飯、喝一杯。你可以在天文台找到 Brion，在 Lyceaum 找到 Zelda。」")
                    var_0004 = true
                end
                remove_answer({"Zelda", "Brion"})
            elseif answer == "不用了" then
                restore_answers()
                add_answer("告辭")
            elseif answer == "買賣" then
                add_dialogue("「想吃點東西還是喝一杯， " .. var_0001 .. "?\"")
                save_answers()
                add_answer({"飲料", "食物"})
                remove_answer("買賣")
            elseif answer == "食物" then
                utility_shopfood_0971()
                restore_answers()
                remove_answer("食物")
            elseif answer == "飲料" then
                utility_shop_0972()
                restore_answers()
                remove_answer("飲料")
            elseif answer == "告辭" then
                add_dialogue("「記住！告訴大家你是在友善無賴酒館吃的飯！」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(163)
    end
    return
end