--- Best guess: Manages Budo's dialogue in Buccaneer's Den, a cheerful merchant selling provisions, weapons, armor, and a ship deed, with ties to The Fellowship.
function npc_budo_0229(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    if eventid == 1 then
        switch_talk_to(229)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(229))
        var_0002 = utility_party_has_items_1073(1, 359, 981, 1, 357)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(309) or get_flag(260) then
            add_answer("Crown Jewel")
        end
        if not get_flag(690) then
            add_dialogue("你看到一位肥胖、看起來和氣生財的商人。")
            if var_0001 == 7 then
                add_dialogue("「你好呀，我的朋友！閣下看起來正想好好花一筆錢呢！」")
                var_0003 = npc_id_in_party(3)
                if var_0003 then
                    second_speaker(3, 0, "「這地方看起來相當富庶。」")
                    var_0004 = npc_id_in_party(1)
                    if var_0004 then
                        second_speaker(1, 0, "「整座島嶼都奢華無比，早已不是我們從前認識的那座島了。」")
                    end
                    switch_talk_to(229)
                end
            else
                add_dialogue("「你好！我的朋友，近來可好？」")
            end
            set_flag(690, true)
        else
            add_dialogue("「有什麼能為閣下效勞的？」Budo 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「Budo 四世為你效勞！今天天氣真好，不是嗎？」")
                remove_answer("姓名")
            elseif answer == "職業" then
                if var_0001 == 7 then
                    var_0005 = "那你就來對地方了！"
                    var_0006 = ""
                    var_0007 = ""
                    add_answer({"購船契約", "補給品", "護甲", "武器"})
                else
                    var_0005 = "請在我的店鋪"
                    var_0006 = "營業時再來吧！屆時我會非常樂意"
                    var_0007 = "為你服務。"
                end
                add_dialogue("「我是名補給商，就像我父親、我祖父、還有我曾祖父一樣。Budo 的商號可是這座島的傳統！就像友誼會總有一天也會成為這裡的傳統一樣！」")
                add_dialogue("「若閣下對武器、護甲、補給品或購船契約感興趣， " .. var_0005 .. var_0006 .. var_0007 .. "")
                add_answer("友誼會")
            elseif answer == "護甲" then
                add_dialogue("「Budo 的店裡只賣全不列顛尼亞最上乘的護甲，各種頂級裝備一應俱全。」")
                utility_shoparmor_0857()
            elseif answer == "武器" then
                add_dialogue("「Budo 的店為閣下提供工藝精湛的精良武器。別處絕對找不到比這裡更物超所值的買賣！」")
                utility_shopweapons_0856()
            elseif answer == "補給品" then
                add_dialogue("「Budo 的店裡也備有各式實用的物品，方便閣下選購。」")
                utility_shop_0858()
            elseif answer == "購船契約" then
                if get_flag(694) then
                    add_dialogue("「可我已經把『性感蕩婦號』的購船契約賣給你了呀！她是我目前僅有的一艘船了！真抱歉！」")
                else
                    add_dialogue("「我可以把我那艘『性感蕩婦號』的船契賣給你。我的朋友，她真是美極了，保證堅固耐用，更是海上最流線迅捷的船隻！只要 800 枚金幣，要買嗎？」")
                    if ask_yes_no() then
                        var_0008 = get_party_gold()
                        if var_0008 >= 800 then
                            var_0009 = add_party_items(false, 2, 18, 797, 1)
                            if not var_0009 then
                                add_dialogue("「真是明智之舉，這艘氣派的好船歸你了！」他收下了你的金幣。")
                                var_000A = remove_party_items(true, 359, 359, 644, 800)
                                set_flag(694, true)
                            else
                                add_dialogue("「我的朋友，你身上帶的東西太多了！先卸下一些隨身物品，我再把這艘美船的契約賣給你。」")
                            end
                        else
                            add_dialogue("「可你的金幣不夠啊！也許你該去賭坊碰碰運氣，讓錢袋鼓起來再來！」")
                        end
                    else
                        add_dialogue("「但你在這世上別處可再也見不到像她這樣的好船了！真可惜！」")
                    end
                end
                remove_answer("購船契約")
            elseif answer == "友誼會" then
                add_dialogue("「友誼會幫我成了個大富翁！雖然這門生意是祖上傳下來的家業，但我的一切都歸功於友誼會！」")
                remove_answer("友誼會")
                add_answer({"一切", "祖傳家業", "大富翁"})
            elseif answer == "大富翁" then
                add_dialogue("「這門生意是我曾祖父在很久很久以前創辦的。多虧了盜賊公會，他當時做得還算有聲有色，但那個時代已經過去了。」")
                add_answer("盜賊公會")
                remove_answer("大富翁")
            elseif answer == "祖傳家業" then
                add_dialogue("「我曾祖父把店鋪傳給他兒子，就這樣代代相傳到我手上。我們生來就是做生意的料！所以我一眼就看出你為什麼會來 Budo 的店！你想成為偉大 Budo 傳承的一份子！你一定得買點東西！」")
                remove_answer("祖傳家業")
            elseif answer == "一切" then
                add_dialogue("「我父親過世後不久，在我剛繼承這間店鋪的時候，生意曾經一度非常慘淡，甚至差點撐不下去而關門大吉。但友誼會說服我加入他們，我證明了自己的價值，而友誼會也在財務上拉了我一把。」")
                remove_answer("一切")
                add_answer("證明價值")
            elseif answer == "證明價值" then
                add_dialogue("「我不介意告訴你，友誼會會分走我一半的利潤。」")
                remove_answer("證明價值")
            elseif answer == "盜賊公會" then
                add_dialogue("「那早已不復存在了。他們在我祖父那個年代就日漸凋零。等我還是個孩子、友誼會來到這裡的時候，除了家族紀念物之外，早就不見他們的蹤影了。就連現在的海盜都和以前不一樣了。」")
                remove_answer("盜賊公會")
            elseif answer == "Crown Jewel" then
                if var_0002 then
                    add_dialogue("方塊震動了一下。")
                    add_dialogue("「那艘船經常航行到此。我知道它會定期往返本土，先在這裡停靠，隔天早上再前往聖者之島，然後照原路折返。」")
                else
                    add_dialogue("「它會定期停靠在這裡，其餘的我就所知不多了。那群船員行事非常神祕。」Budo 把視線移開，顯然不太想談論這艘船。")
                end
                remove_answer("Crown Jewel")
            elseif answer == "告辭" then
                add_dialogue("「我的朋友，希望改天還能再為你效勞！」")
                break
            end
        end
    elseif eventid == 0 then
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(229))
        if var_0001 == 7 then
            var_000B = random2(4, 1)
            if var_000B == 1 then
                var_000C = "「武器？護甲？」"
            elseif var_000B == 2 then
                var_000C = "「這裡有補給品！」"
            elseif var_000B == 3 then
                var_000C = "「Budo 的店開門營業啦！」"
            elseif var_000B == 4 then
                var_000C = "「快請進！我們正在營業！」"
            end
            bark(229, var_000C)
        else
            utility_npc_random_bark_1070(229)
        end
    end
    return
end