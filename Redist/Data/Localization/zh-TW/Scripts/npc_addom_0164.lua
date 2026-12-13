--- Best guess: Manages Addom's dialogue in Moonglow, discussing his travels, artifacts, and a crystal for sale.
function npc_addom_0164(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        switch_talk_to(164)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(518) then
            add_dialogue("汝見一位俊朗、歷經風霜且體格健碩的男子，出人意料的是，他臉上掛著親切的微笑。")
            set_flag(518, true)
        else
            add_dialogue("「請便， " .. var_0001 .. "。來與吾作伴敘談吧。」")
            if get_flag(477) and not get_flag(493) then
                add_answer("水晶")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾名 Addom， " .. var_0001 .. ".\"")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「吾周遊四海，尋覓珍奇獨特之物以售予博物館。吾並非 Moonglow 的居民。」")
                add_answer({"珍品", "周遊四海", "Moonglow"})
                if get_flag(477) and not get_flag(493) then
                    add_answer("水晶")
                end
            elseif answer == "周遊四海" then
                add_dialogue("「吾足跡遍及整個不列顛尼亞， " .. var_0001 .. "。這片大地上已無何物能令吾生懼。」他咧嘴一笑。「不過有些居民可就另當別論了。」")
                add_answer("居民")
                remove_answer("周遊四海")
            elseif answer == "居民" then
                add_dialogue("「方才不過是句玩笑話， " .. var_0001 .. ".\"")
                remove_answer("居民")
            elseif answer == "珍品" then
                add_dialogue("「吾尋獲過不少稀奇古物。汝在音樂廳與 Lycaeum 所見之諸多藏品，皆是由吾帶來獻予他們的。」")
                if not get_flag(477) then
                    add_dialogue("「事實上， " .. var_0001 .. "，吾手頭正有這塊在 Jhelom 附近大陸尋獲的奇特水晶，盼能從 Nelson 那兒賣個好價錢。」他取出一顆透明的小水晶展示給汝看。晶體切面在光線下熠熠生輝。")
                    if not var_0002 then
                        add_answer("Nelson")
                    end
                end
                remove_answer("珍品")
            elseif answer == "Nelson" then
                add_dialogue("「他是 Lycaeum 的掌管者，對奇珍異寶與精緻小物愛不釋手。」")
                var_0002 = true
                remove_answer("Nelson")
            elseif answer == "Moonglow" then
                add_dialogue("「恐怕， " .. var_0001 .. "，吾對這座美麗的城市一無所知。吾與內人 Penni 同居於 Yew，她是當地的武藝導師。」「其實， " .. var_0001 .. "，除了 Nelson 之外，吾在此還結識了兩個人。」")
                remove_answer("Moonglow")
                add_answer({"Penni", "熟人"})
                set_flag(478, true)
            elseif answer == "熟人" then
                add_dialogue("吾結識了這裡的酒保與治療師。")
                remove_answer("熟人")
                add_answer({"治療師", "酒保"})
            elseif answer == "酒保" then
                add_dialogue("「Phearcy 頗為友善，只是極愛打聽八卦。他曾向吾提議一筆交易：只要吾能查明為何 Nelson 的助手對某個男人反應異於常人——大抵如此之事——便能換取免費膳食。吾懶得去費這番心思，但切記，千萬別告訴 Phearcy！」")
                if not var_0002 then
                    add_answer("Nelson")
                end
                remove_answer("酒保")
            elseif answer == "治療師" then
                add_dialogue("「Elad 非常慷慨。事實上，吾在鎮上逗留期間，他竟讓吾借宿在他的空床位上。他唯一的收費，」他大笑著說，「便是要吾向他講述吾之冒險故事。」「依吾之見，這筆交易倒也挺划算的，」他聳了聳肩。")
                remove_answer("治療師")
            elseif answer == "Penni" then
                add_dialogue("「她教授近身格鬥之術。吾在旅途中賴以保命的一切本領，皆是向她學來的。」")
                remove_answer("Penni")
            elseif answer == "水晶" then
                add_dialogue("「汝說的是這個嗎？」他從斗篷下的皮囊中取出一顆晶瑩剔透的多面小寶石。「這是吾近來剛尋得的。原盼能售予 Lycaeum，無奈他們並不需要此物。不知汝可有興趣？」他滿懷期盼地問道。「吾願以 20 枚金幣賣予汝。」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    var_0004 = add_party_items(false, 359, 746, 359, 1)
                    var_0005 = remove_party_items(true, 359, 644, 359, 20)
                    if var_0005 then
                        if var_0004 then
                            add_dialogue("「多謝汝了。」")
                            set_flag(493, true)
                        else
                            add_dialogue("「實在萬分抱歉， " .. var_0001 .. "，但汝的行囊已無足夠空間。」")
                        end
                    else
                        add_dialogue("「實在萬分抱歉， " .. var_0001 .. "，但汝身上的金幣並不足夠。」")
                        var_0006 = remove_party_items(false, 359, 746, 359, 1)
                    end
                else
                    add_dialogue("「好吧，」他失望地嘆了口氣。")
                end
                remove_answer("水晶")
            elseif answer == "告辭" then
                add_dialogue("「願汝日日順心愉快， " .. var_0001 .. ".\"")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end