--- Best guess: Manages Margareta's fortune-telling dialogue, providing quest-related prophecies for 20 gold, with gender-specific dialogue and flag progression.
function npc_margareta_fortune_0954()
    start_conversation()
    local var_0000, var_0001, var_0002

    var_0000 = is_player_female()
    add_dialogue("「占卜一次需花費二十枚金幣，可以嗎？」")
    var_0001 = ask_yes_no()
    if var_0001 then
        var_0002 = remove_party_items(true, 359, 359, 644, 20)
        if var_0002 then
            add_dialogue("Margareta 收下了你的錢。")
        else
            add_dialogue("「你身上的金幣不夠。」")
            add_dialogue("Margareta 轉過身不再理你。")
            return
        end
    else
        add_dialogue("「既然如此，那就算了吧。」")
        add_dialogue("Margareta 轉過身不再理你。")
        return
    end
    play_music(0, 31)
    add_dialogue("這位吉普賽女子凝視著她的水晶球。")
    if not var_0000 then
        if get_flag(226) then
            add_dialogue("「我看見一名女子正站在神殿旁。她深愛著你。關於此事，我無法看見更多了。」")
        else
            add_dialogue("「我看見一名女子正站在神殿旁。她將在你的生命中扮演重要的角色。」")
        end
    end
    add_dialogue("「嗯……水晶球裡一片渾濁……」")
    if not get_flag(6) then
        add_dialogue("「我看見，若你想更加了解友誼會並揭露其真實面貌，你必須加入他們。」")
    else
        add_dialogue("「既然你已是友誼會的成員，假以時日，你將會更加了解他們並揭露其真實面貌。」")
    end
    add_dialogue("「看不太清楚……啊，是的……一股新的邪惡勢力正在威脅著不列顛尼亞。我看見你在未來必須正面迎擊這股力量。」")
    add_dialogue("「水晶球告訴我，這世間的乙太——那股掌管魔法的物質——已經受到了這股新邪惡存在的影響。」")
    add_dialogue("「我還看見，這股邪惡存在將在不久的將來某個時刻獲得更強大的力量。這件事與星辰運行有關。去 Moonglow 的天文台找一個人，他會告訴你更多詳情。我看見他手中有件裝置對你將大有助益。快去找他吧，因為那一刻已近在咫尺。」")
    add_dialogue("「這是什麼？我看見……我看見……你正在尋找一名有鐵鉤的男子。他並非你真正的宿敵，但找到他卻是完成你終極使命的必經之路。」")
    add_dialogue("「慢著！我看見你必須去晉見時間領主。他正陷入困境，儘管我看不清那是什麼樣的麻煩。時間領主對這股新的邪惡所知甚詳，所以千萬要找到他。」")
    add_dialogue("「要找到時間領主，你必須先去見棲息在 Yew 森林中的 Wisp。牠們是你聯繫上他的最佳途徑。Empath Abbey 的修士們或許知道如何與 Wisp 聯絡。」")
    add_dialogue("「水晶球暗了下來。我什麼也看不見了。」")
    add_dialogue("Margareta 抬起頭對你說：「你前方危機四伏，務必小心。」")
    add_dialogue("說完這些話，Margareta 癱坐下來，閉上眼睛休息。她顯然已是精疲力竭。")
    if not get_flag(256) then
        utility_set_party_quest_prop8_1041(50)
    end
    set_flag(256, true)
    return
end