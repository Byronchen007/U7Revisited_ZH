--- Best guess: Handles dialogue with Gargan, the Trinsic shipwright, discussing ship and sextant purchases, the local murder, and sightings of Hook and the Crown Jewel.
function npc_gargan_0021(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(21)
        var_0000 = get_lord_or_lady()
        -- Shop is "open" when Gargan is on Desk Work (activity 30).
        var_0001 = get_schedule_type(21)
        var_0002 = 0

        if not get_flag(85) then
            add_dialogue("你看見一名渾身散發菸草味的老練水手。")
            set_flag(85, true)
        else
            add_dialogue("「有什麼事嗎，夥伴？」Gargan 邊咳嗽邊問道。")
        end

        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if get_flag(64) then
            add_answer("皇冠寶石號")
        end
        if get_flag(63) then
            add_answer("友誼會")
        end
        if get_flag(67) then
            add_answer("Hook")
        end

        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我叫 Gargan。」")
                add_dialogue("他用力吸了吸鼻子。")
                remove_answer("姓名")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "職業" then
                add_dialogue("「我是 Trinsic 的造船匠。如果你想打聽船隻或六分儀的事，儘管開口。」")
                add_dialogue("Gargan 咳嗽了一聲。")
                add_answer({"六分儀", "船隻"})
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "船隻" then
                add_dialogue("「你想買艘船？」老人笑著問道。（看來這年頭買船的人並不多。）")
                add_dialogue("我造的船既堅固又精良。或許比不上 Owen 的手藝，但絕對都是好船！不過你得先買張船契。")
                add_dialogue("Gargan 用袖子擦了擦流下來的鼻涕。")
                remove_answer("船隻")
                add_answer({"船契", "Owen"})
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "六分儀" then
                if var_0001 ~= 30 then
                    add_dialogue("「唔，你得等店鋪開門時再來。」")
                else
                    add_dialogue("「我這兒的六分儀一個賣 80 金幣。要來一個嗎？」")
                    add_dialogue("Gargan 清了清嗓子。")
                    var_0004 = select_option()
                    if var_0004 then
                        var_0003 = get_party_gold()
                        if var_0003 >= 80 then
                            -- Exult: add_party_items(1, 650, -359, -359, true) — sextant
                            var_0004 = add_party_items(1, 650, -359, -359, true)
                            if not var_0004 then
                                add_dialogue("「你身上拿得太滿了，根本拿不動這具六分儀！」")
                                add_dialogue("Gargan 打了個噴嚏。")
                            else
                                add_dialogue("「拿去吧！」")
                                remove_party_items(80, 644, -359, -359)
                            end
                        else
                            add_dialogue("「你的金幣不夠啊，水手。」")
                            add_dialogue("Gargan 打了個噴嚏。")
                        end
                    else
                        add_dialogue("「隨你便吧。」")
                        add_dialogue("Gargan 打了個噴嚏。")
                    end
                end
                remove_answer("六分儀")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909() --- Guess: Checks shop hours
                end
            elseif var_0003 == "Owen" then
                add_dialogue("「你沒聽過 Owen 嗎？全地界最頂尖的造船大師。他就住在 Minoc。」")
                add_dialogue("Gargan 咳嗽了一聲。")
                remove_answer("Owen")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909() --- Guess: Checks shop hours
                end
            elseif var_0003 == "船契" then
                if var_0001 ~= 30 then
                    add_dialogue("「唔，你得等店鋪開門時再來。」")
                else
                    if get_flag(88) then
                        add_dialogue("「我已經把《鱗鰻號》的船契賣給你了！那可是我僅有的船！」")
                        add_dialogue("Gargan 大聲咳嗽起來。")
                    else
                        add_dialogue("「我能賣給你的船契是《鱗鰻號》的，作價 600 金幣。有興趣嗎？」")
                        var_0005 = select_option()
                        if var_0005 then
                            var_0003 = get_party_gold() --- Guess: Checks gold amount
                            if var_0003 >= 600 then
                                -- Deed (shape 797); Exult order (count, shape, quality, frame)
                                var_0006 = add_party_items(1, 797, -359, -359, true)
                                if var_0006 then
                                    add_dialogue("「那好吧！」水手答道。他把船契遞給你，收下了你的金幣。")
                                    add_dialogue("Gargan 打了個噴嚏。")
                                    var_0007 = remove_party_items(600, 644, -359, -359)
                                    set_flag(88, true)
                                else
                                    add_dialogue("「你身上背的東西都重得能把一艘大帆船壓沉了， " .. var_0000 .. "！如果你願意放下點東西，說不定就能揚帆出航，屆時我自然很樂意把船契賣給你。」")
                                    add_dialogue("Gargan 打了個噴嚏。")
                                end
                            else
                                add_dialogue("「抱歉了，夥伴，」Gargan 說道。「你的金幣不夠！」")
                                add_dialogue("Gargan 打了個噴嚏。")
                            end
                        else
                            add_dialogue("「那就改天吧，」水手失望地聳了聳肩。")
                            add_dialogue("Gargan 打了個噴嚏。")
                        end
                    end
                end
                remove_answer("船契")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "謀殺案" then
                add_dialogue("「我聽說了那事兒。真是樁慘劇。不過我也沒看見、沒聽到什麼就是了。」")
                add_dialogue("Gargan 咳了幾聲，大聲清了清喉嚨，接著吐了口痰。")
                var_0008 = npc_id_in_party(2)
                if var_0008 then
                    second_speaker(2, 0, "「唔噁，好噁心！」")
                end
                remove_answer("謀殺案")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "皇冠寶石號" then
                add_dialogue("「沒錯，那艘船昨晚停靠在港邊。」他翻了翻航海日誌。「天一亮她就啟航前往 Britain 了。我不記得有看見任何人上下船。」")
                add_dialogue("Gargan 哼了一聲，又咳了兩聲。")
                remove_answer("皇冠寶石號")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "Hook" then
                add_dialogue(
                "「夥伴，裝著木腿和鐵鉤的海盜與水手我這輩子見多了。見過一個，就跟見過全部沒兩樣。」")
                add_dialogue("但這老人突然皺起眉頭。「嗯。經你這麼一提，昨晚日落後深夜時分，我的確曾見過一個手裝鐵鉤的男人。")
                add_dialogue("當時我正要離開店裡，在門外看見了他。他身邊還跟著一個無翼的石像鬼。他們正朝東邊走去。」")
                add_dialogue("Gargan 打了個噴嚏，接著又咳了兩聲。")
                var_0008 = npc_id_in_party(2)
                if var_0008 then
                    second_speaker(2, 0, "「我早就告訴過你！就是他！」")
                end
                remove_answer("Hook")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "友誼會" then
                add_dialogue("「我這把年紀了，懶得去管他們的事。」")
                add_dialogue("Gargan 用袖子擦了擦流下來的鼻涕。")
                remove_answer("友誼會")
                var_0002 = var_0002 + 1
                if var_0002 == 6 then
                    npc_gargan_pipe_0909()
                end
            elseif var_0003 == "告辭" then
                add_dialogue("「願你今日一帆風順，」水手剛開口說道，一陣劇烈的咳嗽卻打斷了他的話。")
                clear_answers()
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(21)  -- Random dialogue when moving around
    end
end