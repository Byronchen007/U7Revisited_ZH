--- Best guess: Manages Sir Denton's dialogue in Serpent's Hold, a tavernkeeper providing extensive information about residents and aiding the statue defacement investigation.
function npc_sir_denton_0199(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(199)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = npc_id_in_party(4)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(606) and not get_flag(609) then
            if not get_flag(629) then
                add_answer("協助")
            elseif not get_flag(601) then
                add_answer("找到碎片了")
                remove_answer("協助")
            end
        end
        if var_0002 then
            add_dialogue("「向你問安，Dupre 爵士。你是為了替 Brommer 進行品酒研究而再次前來的嗎？」")
            second_speaker(4, 0, "「唔，啊，是的，我的好朋友 Denton。我，呃，仍在進行那項研究。」他轉向你聳了聳肩，露出一抹靦腆的笑容。")
        end
        if not get_flag(624) then
            add_dialogue("你眼前的男子似乎正呆呆地望著你。")
            set_flag(624, true)
        else
            add_dialogue("「你好， \" .. var_0001 .. \"，」Denton 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Denton 爵士， \" .. var_0001 .. \"。」")
                set_flag(629, true)
                remove_answer("姓名")
                if get_flag(606) and not get_flag(601) and not get_flag(609) then
                    add_answer("協助")
                end
            elseif answer == "職業" then
                add_dialogue("「我是這家酒館的老闆， \" .. var_0001 .. \"。我向不列顛尼亞的居民販售酒水餐點，其中最主要的顧客便是 Serpent's Hold 的騎士們。」")
                add_answer({"騎士", "Serpent's Hold", "販售"})
            elseif answer == "騎士" then
                add_dialogue("「這裡幾乎每位居民都是高貴的戰士。唯有補給商 Jehanne 夫人、Tory 夫人、治療師 Leigh 夫人，以及訓練師 Menion 例外。我也可以為你介紹其他所有居民。」")
                add_answer({"居民", "Menion", "Leigh 夫人", "Tory 夫人", "Jehanne 夫人"})
                remove_answer("騎士")
            elseif answer == "販售" then
                utility_provisions_purchase_0886()
            elseif answer == "Serpent's Hold" then
                add_dialogue("「Serpent's Hold 確切位於東 53 度、南 165 度。」")
                remove_answer("Serpent's Hold")
            elseif answer == "居民" then
                add_dialogue("「是的， \" .. var_0001 .. \"，我可以為你介紹以下人物：」")
                save_answers()
                add_answer({"Pendaran 爵士", "Jordan 爵士", "Horffe 爵士", "Richter 爵士", "John-Paul 領主", "沒有人"})
            elseif answer == "沒有人" then
                restore_answers()
                remove_answer("居民")
            elseif answer == "John-Paul 領主" then
                add_dialogue("「他是 Serpent's Hold 的領主。他是位幹練的領袖，也是個公正的人。」")
                remove_answer("John-Paul 領主")
            elseif answer == "Leigh 夫人" then
                add_dialogue("「據說她的醫術無人能及。」")
                remove_answer("Leigh 夫人")
            elseif answer == "Richter 爵士" then
                add_dialogue("「他是 John-Paul 領主的副手。他正教我如何精於賭博。事實上，他在加入友誼會之後，便增加了授課的次數。」")
                add_answer("友誼會")
                remove_answer("Richter 爵士")
            elseif answer == "Horffe 爵士" then
                add_dialogue("「Horffe 爵士是位傑出的戰士。他是個在年幼時被兩位騎士發現的石像鬼。他們選擇將他視如己出地撫養長大。他非常重視榮譽。」")
                remove_answer("Horffe 爵士")
                if get_flag(622) then
                    add_answer("石像鬼口音")
                end
            elseif answer == "石像鬼口音" then
                add_dialogue("「Horffe 爵士選擇以石像鬼的語法來說我們的語言，好讓自己能更好地維繫文化淵源。」")
                remove_answer("石像鬼口音")
            elseif answer == "Jordan 爵士" then
                add_dialogue("「儘管雙目失明，Jordan 爵士仍能敏銳地感知周遭事物。他是位出色的工匠，能夠修理各式各樣的物品。」")
                remove_answer("Jordan 爵士")
            elseif answer == "Tory 夫人" then
                add_dialogue("「我想她是位德魯伊。她一直在教導我如何比以往更加富有同理心。她非常擅長察覺他人的感受，並理解人們為何會產生這些情緒。」")
                remove_answer("Tory 夫人")
            elseif answer == "Menion" then
                add_dialogue("「他是劍術教頭。閒暇時，他喜歡鑄劍。Menion 還好心地送了我一把他的作品。」")
                remove_answer("Menion")
            elseif answer == "Pendaran 爵士" then
                add_dialogue("「Pendaran 爵士是堡壘的騎士。他為人十分友善，但我聽說他有時會有些盛氣凌人。」")
                remove_answer("Pendaran 爵士")
            elseif answer == "Jehanne 夫人" then
                add_dialogue("「她是 Pendaran 爵士的夫人。她一直在幫我培養幽默感。」")
                add_answer("幽默感")
                remove_answer("Jehanne 夫人")
            elseif answer == "幽默感" then
                add_dialogue("「我的笑話很不好笑。你若想聽，我可以講一個給你聽。」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    add_dialogue("「為什麼雞要過馬路？」")
                    var_0004 = npc_id_in_party(1)
                    var_0005 = npc_id_in_party(2)
                    if var_0005 then
                        second_speaker(2, 0, "「為了走到對面去！喔，這笑話可真是新鮮啊，」他諷刺地說道。")
                    end
                    if var_0004 then
                        second_speaker(1, 0, "Iolo 在你耳邊低語。")
                        second_speaker(1, 0, "\"" .. var_0000 .. "，我們以前聽過這個笑話了。趁他還沒再講另一個笑話之前，我們還是趕快離開吧。」")
                    end
                    switch_talk_to(199)
                    save_answers()
                    add_answer({"我不知道", "為了走到對面去"})
                else
                    add_dialogue("他幾乎顯出一副失望的神情，但那更有可能只是你的錯覺。")
                end
                remove_answer("幽默感")
            elseif answer == "我不知道" then
                restore_answers()
                remove_answer("幽默感")
                add_dialogue("他微微牽動嘴角，露出一絲笑意。")
                add_dialogue("「為了走到對面去。你覺得這好笑嗎？」")
                var_0006 = ask_yes_no()
                if var_0006 then
                    add_dialogue("他顯得有些困惑。「真是奇怪，沒有別人覺得這個笑話好笑。」")
                    add_dialogue("「也許我比自己以為的還要幽默……」")
                else
                    add_dialogue("「沒有別人覺得這好笑呢。我會繼續練習讓自己變得風趣些。」")
                end
                remove_answer({"我不知道", "為了走到對面去"})
            elseif answer == "為了走到對面去" then
                restore_answers()
                remove_answer("幽默感")
                add_dialogue("「喔，原來你以前聽過了。」")
                remove_answer({"為了走到對面去", "我不知道"})
            elseif answer == "友誼會" then
                add_dialogue("「友誼會是一個擁有二十年歷史的組織，經常舉辦各種節慶、遊行與慶典。此外，他們在 Paws 鎮還經營著一處收容所。他們的核心理念稱為『內在力量三原則』，這套原則分為三項信條，分別是『追求團結』、『信任手足』以及『功績先於回報』。現在讓我為你解釋每一項原則的含義。」")
                var_0005 = npc_id_in_party(2)
                if var_0005 then
                    second_speaker(2, 0, "「Denton 這傢伙還真是囉嗦啊。」")
                end
                add_dialogue("「『追求團結』似乎意味著友誼會希望眾人齊心協力，共謀社會福祉。『信任手足』則暗示每個人不該質疑他人的行為。而『功績先於回報』表明了友誼會對獎賞的態度：人必須有所作為，方能獲得回報。」")
                var_0007 = is_player_wearing_fellowship_medallion()
                if var_0007 then
                    add_dialogue("他看著你的徽章。")
                    add_dialogue("「我所說的資訊正確嗎？」")
                    var_0008 = ask_yes_no()
                    if var_0008 then
                        add_dialogue("「多謝你。我一向力求準確無誤。」")
                    else
                        add_dialogue("「我會設法去了解得更清楚。」")
                    end
                end
                remove_answer("友誼會")
            elseif answer == "協助" then
                add_dialogue("「是的， \" .. var_0001 .. \"，我可以幫你調查這起案件。我認為最好的起點是先與 Richter 爵士談談，因為事發後正是他搜查了那座雕像。」")
                remove_answer("協助")
            elseif answer == "找到碎片了" then
                add_dialogue("「也許你該把這些碎石片拿去給治療師 Leigh 夫人檢驗看看。」")
                if get_flag(607) then
                    add_answer("石像鬼的血")
                end
                remove_answer("找到碎片了")
            elseif answer == "石像鬼的血" then
                add_dialogue("「那種舉動可不像 Horffe 爵士平時的作風。你或許想向 John-Paul 領主報告此事，但我料想背後另有隱情。去拜訪一下 Tory 夫人會是個好主意。她非常善於感知他人的情緒，或許在事發後觀察居民時察覺到了什麼線索。」")
                remove_answer("石像鬼的血")
            elseif answer == "告辭" then
                add_dialogue("「祝你日安， \" .. var_0001 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(199)
    end
    return
end