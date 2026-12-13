--- Best guess: Handles dialogue with Clint, a former sailor and shipwright in Britain, selling ship deeds and sextants, expressing disdain for the Fellowship and a tamed world.
function npc_clint_0057(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(57)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(57) --- Guess: Gets object state
        var_0002 = get_lord_or_lady()
        var_0003 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(74) or not get_flag(64) then
            add_answer("王冠珠寶號")
        end
        if not get_flag(186) then
            add_dialogue("站在你面前的是一位老水手，他那張堅毅的臉龐看來經歷過無數風浪。")
            set_flag(186, true)
        else
            add_dialogue("「這回找我有何貴幹啊， " .. var_0002 .. "？」Clint 說道。")
        end
        while true do
            coroutine.yield()
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我叫 Clint。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「我年輕時曾是名水手，駕駛著高桅帆船乘風破浪、四海為家。如今老了，只能靠著替人買賣船隻和六分儀度日。」")
                add_answer({"買賣", "水手"})
            elseif var_0004 == "水手" then
                add_dialogue("「當然，那是在只有鐵錚錚的漢子才當得了水手的年代。如今出海的這幫小子，連一天都撐不過去。不過我想，世間萬物慢慢變得溫馴起來，這也是天理常情吧。」")
                remove_answer("水手")
                add_answer("溫馴")
            elseif var_0004 == "溫馴" then
                add_dialogue("「用不了多久，所有怪物都會絕跡，整個世界就會像友誼會那幫人說的那樣，在信賴、品德與團結中融為一體。呸！依我看，從前大家互相廝殺的世界才痛快得多呢。」")
                remove_answer("溫馴")
                add_answer("友誼會")
            elseif var_0004 == "友誼會" then
                if var_0003 then
                    add_dialogue("「當然，我無意冒犯。沒看出你原來也是他們的一員。」Clint 的反應活像剛碰到了痲瘋病人似的。")
                    remove_answer("友誼會")
                else
                    add_dialogue("「在這世上行走，終究還是走出自己的路最好，別光聽別人叫你去信什麼。你最好記住這句話！」")
                    remove_answer("友誼會")
                end
            elseif var_0004 == "買賣" then
                if var_0001 == 7 then
                    add_dialogue("「你若需要船，我手裡正好有一艘好船的船契。你還會需要一具六分儀，好替她指明航向。」")
                    add_answer({"購買六分儀", "購買船契"})
                else
                    add_dialogue("「本店已經打烊了。改天再來吧，到時我很樂意為你效勞， " .. var_0002 .. ".\"")
                end
                remove_answer("買賣")
            elseif var_0004 == "購買船契" then
                if get_flag(210) then
                    add_dialogue("「我記得我已經把『野獸號』的船契賣給你了吧！船怎麼了？你把船弄丟了嗎？要是真丟了，你可得去找別的造船匠囉！」")
                else
                    add_dialogue("「『野獸號』的船契要價八百枚金幣。你想買下她嗎？」")
                    var_0004 = select_option()
                    if var_0004 then
                        var_0005 = remove_party_items(true, 359, 359, 644, 800) --- Guess: Deducts gold and adds item
                        if var_0005 then
                            var_0006 = add_party_items(false, 359, 15, 797, 1) --- Guess: Checks inventory space
                            if var_0006 then
                                add_dialogue("「這是你的船契， " .. var_0002 .. ".\"")
                                set_flag(210, true)
                            else
                                add_dialogue("「我是想把船契給你，但你身上帶的東西太多，根本拿不動啦！」")
                            end
                        else
                            add_dialogue("「你的金幣不夠買船！」")
                        end
                    else
                        add_dialogue("「要是你真需要船，一定要再回來找我。」")
                    end
                end
                remove_answer("購買船契")
            elseif var_0004 == "購買六分儀" then
                add_dialogue("「一具六分儀要價一百枚金幣。你想買一具嗎？」")
                var_0007 = select_option()
                if var_0007 then
                    var_0008 = remove_party_items(true, 359, 359, 644, 100) --- Guess: Deducts gold and adds item
                    if var_0008 then
                        var_0009 = add_party_items(false, 359, 359, 650, 1) --- Guess: Checks inventory space
                        if var_0009 then
                            add_dialogue("「這是你的六分儀。有它在，定能為你指引正確的航向。」")
                        else
                            add_dialogue("「我本想把六分儀交給你，但你身上負重太多，沒法拿走。」")
                        end
                    else
                        add_dialogue("「你的錢不夠買六分儀！」")
                    end
                else
                    add_dialogue("「往後無論何時需要六分儀，都別忘了再回來。」")
                end
                remove_answer("購買六分儀")
            elseif var_0004 == "王冠珠寶號" then
                if not get_flag(134) then
                    add_dialogue("「王冠珠寶號來過 Britain 嗎？最近可沒有。絕對沒有。我記得王冠珠寶號，它已經很久沒來過 Britain 了。」")
                    set_flag(134, true)
                else
                    add_dialogue("「我之前就告訴過你了，王冠珠寶號已經很久沒來過這裡了。」")
                    remove_answer("王冠珠寶號")
                end
                remove_answer("王冠珠寶號")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你旅途順遂。」")
    elseif eventid == 0 then
        var_0001 = get_schedule_type(57) --- Guess: Gets object state
        if var_0001 == 7 then
            var_000A = random(1, 4)
            if var_000A == 1 then
                var_000B = "「那把扳手跑到哪去了？」"
            elseif var_000A == 2 then
                var_000B = "「我的鐵鎚在哪？」"
            elseif var_000A == 3 then
                var_000B = "「啊，聞聞這股海風……」"
            elseif var_000A == 4 then
                var_000B = "「需要買船或六分儀嗎？」"
            end
            bark(57, var_000B)
        else
            utility_npc_random_bark_1070(57) --- Guess: Triggers a game event
        end
    end
end