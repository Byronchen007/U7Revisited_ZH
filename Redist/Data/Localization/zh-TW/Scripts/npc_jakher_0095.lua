--- Best guess: Manages Jakher's dialogue, a combat trainer in Minoc, discussing local murders, his colleague Karenna, Owen's past, and the gypsies, with flag-based training sessions and companion interactions.
function npc_jakher_0095(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(95)
        end
        add_dialogue("「與你交談實乃榮幸。」")
        return
    end

    start_conversation()
    switch_talk_to(95)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(95))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(246) then
        add_answer("可愛")
    end
    if not get_flag(282) then
        add_dialogue("你看見一名神色嚴肅卻又不失友善的男子，身著軍旅服飾。當你打量著他時，總覺得他也在暗自估量你的斤兩。")
        set_flag(282, true)
    else
        add_dialogue("「我有何能為你效勞之處？」Jakher 說道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我是 Jakher，以索沙利亞遠古時代的一位偉大將軍為名。歡迎來到 Minoc。」")
            remove_answer("姓名")
            add_answer("Minoc")
        elseif answer == "職業" then
            if get_flag(287) then
                add_dialogue("「我與 Karenna 同為武藝教頭。我擅長的是力量與戰略。在戰場之上，若只知使蠻力而不動腦筋，那顆腦袋隨時都有搬家的危險。」")
                add_answer({"教頭", "Karenna"})
            else
                add_dialogue("「此事或許該留待更合適的時機再談。眼下我們該關切的，是查出在 William 的鋸木廠剛被發現的那兩起謀殺案究竟是誰所為。」")
                set_flag(287, true)
                add_answer("謀殺案")
            end
        elseif answer == "教頭" then
            if var_0002 == 27 then
                add_dialogue("「每次訓練收費 20 枚金幣。你還有興趣嗎？」")
                if ask_yes_no() then
                    utility_combat_training_jakher_0927(20, 0, {2})
                else
                    add_dialogue("「我所傳授技藝的真正價值無可估量。我的時間極為寶貴，因此價格不菲。若你只付了區區微薄之資我卻依舊教你，那對你我雙方都是種侮辱。")
                    add_dialogue("「可惜鮮少有人能真正領悟戰略與戰術的價值。你可以隨心所欲地揮劍砍殺，但寶劍可無法替你思考。」")
                end
            else
                add_dialogue("「我向來不在這個時辰開班授課。」")
                remove_answer("教頭")
            end
        elseif answer == "Minoc" then
            add_dialogue("「我們這是一座商業城鎮，儘管近來鎮上最盛行的交易似乎成了流言蜚語與嫉妒之心。在這幾起謀殺案發生前，本地最新的醜聞便是要替造船匠 Owen 豎立雕像一事。」")
            remove_answer("Minoc")
            add_answer({"Owen", "謀殺案"})
        elseif answer == "謀殺案" then
            add_dialogue("「我懷疑兇手——或兇手們——是外地來的，而且此刻恐怕早已遠颺了。在今日之前，本地已有好一陣子未曾發生過謀殺案。這裏尚稱富足的生活讓居民彼此多半能相互包容，這也是吉普賽人會在此落腳的原因。看似毫無動機這一點著實令人費解。」")
            remove_answer("謀殺案")
            add_answer({"吉普賽人", "遠颺"})
        elseif answer == "遠颺" then
            add_dialogue("「我不認為鎮上會有誰是兇手。涉案的外來者若在犯案後久留，很快就會露出馬腳。因此，兇手必定已經不在鎮上了。」")
            remove_answer("遠颺")
        elseif answer == "Karenna" then
            add_dialogue("「她是個技藝精湛且兇猛的戰士，但恕我直言，在戰術上有些短視。不過，遇上像她這樣迷人的女子確實頗為賞心悅目。但千萬別跟她提我說過這話，那只會助長她的氣焰。光是要和她待在同一個屋簷下，就已經夠讓人不自在的了。」")
            var_0003 = npc_id_in_party(94)
            if var_0003 then
                second_speaker(94, 0, "「你們在那邊竊竊私語什麼呢？」")
                add_dialogue("「沒什麼！一點事也沒有！」Jakher 對你眨了眨眼。")
            end
            set_flag(245, true)
            remove_answer("Karenna")
            add_answer({"屋簷", "短視"})
        elseif answer == "短視" then
            add_dialogue("「她就是那種深信世上所有問題都能靠三種方式之一來解決的人：用力打、打得更快，或者再多打幾下。」")
            var_0003 = npc_id_in_party(94)
            if var_0003 then
                second_speaker(94, 0, "「你們是在說我嗎？我感覺耳朵在發燙呢！」")
                add_dialogue("「你想太多了，Karenna。我幹嘛談論你？」他心照不宣地對你竊笑。")
            end
            remove_answer("短視")
        elseif answer == "屋簷" then
            add_dialogue("「Minoc 原本有兩座訓練場，但其中一座遭雷擊起火焚毀了。如今我們倆只好被迫共用這一座。」")
            remove_answer("屋簷")
        elseif answer == "可愛" then
            add_dialogue("「啊，原來 Karenna 說我很可愛，是嗎？沒錯，我早就知道她暗戀我好幾年了。」")
            remove_answer("可愛")
        elseif answer == "Owen" then
            add_dialogue("「我和鎮上其他人一樣，認識 Owen 很多年了。幾年前，他建造的三艘船沉沒了，我們當地頗具傳奇色彩的居民 Karl，他的兄弟就在船難中喪生。當時並未對沉船原因展開任何調查，但 Owen 曾私下向我吐露，他暗自責怪自己。後來他開始酗酒，最終加入了友誼會。」")
            remove_answer("Owen")
            set_flag(248, true)
        elseif answer == "吉普賽人" then
            add_dialogue("「你去問 Karenna 會比較好。她是吉普賽人的好友，對他們的了解肯定比我多。」")
            remove_answer("吉普賽人")
            set_flag(244, true)
        elseif answer == "告辭" then
            break
        end
    end
    return
end