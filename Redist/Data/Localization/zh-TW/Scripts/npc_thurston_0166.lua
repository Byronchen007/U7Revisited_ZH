--- Best guess: Manages Thurston's dialogue in Paws, discussing the mill, a theft, and his feelings for Polly.
function npc_thurston_0166(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_THURSTON)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(NPC_THURSTON))
        var_0003 = is_player_wearing_fellowship_medallion()
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if already heard of theft (530) and not solved (536)
        if get_flag(FLAG_STOLEN_VENOM) and not get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("小偷")
        end
        -- usecode: delivery only after Camille gave wheat (538) and not yet paid (541)
        if get_flag(FLAG_CAMILLE_GAVE_WHEAT) and not get_flag(FLAG_THURSTON_PAID_DELIVERY) then
            add_answer("送貨")
        end
        -- usecode: Polly only after she set 539 (told about Thurston)
        if get_flag(FLAG_POLLY_TOLD_ABOUT_THURSTON) then
            add_answer("Polly")
        end
        if not get_flag(FLAG_MET_THURSTON) then
            add_dialogue("你看見一名男子，身上滿是辛勤勞作後的汗水。")
            set_flag(FLAG_MET_THURSTON, true)
        else
            add_dialogue("「你好， " .. var_0000 .. "，」Thurston 說道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Thurston。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在 Paws 這裡經營磨坊。」")
                add_answer({"Paws", "磨坊"})
            elseif answer == "磨坊" then
                add_dialogue("「當地的經濟全仰賴這座磨坊來磨製麵粉，所以我得確保磨坊順利運作。有時候，我覺得讓水車不停轉動是我活下去的唯一理由。」")
                add_answer({"活下去的理由", "麵粉"})
                remove_answer("磨坊")
            elseif answer == "麵粉" then
                if var_0002 == 7 then
                    local buy_more = true
                    while buy_more do
                        add_dialogue("「一袋麵粉要價 12 枚金幣，你有興趣買一些嗎？」")
                        var_0004 = ask_yes_no()
                        if var_0004 then
                            var_0005 = count_objects(-357, 644, -359, -359)
                            if var_0005 >= 12 then
                                var_0006 = add_party_items(true, 359, 863, 14, 1)
                                if var_0006 then
                                    var_0008 = remove_party_items(true, 359, 644, 359, 12)
                                    add_dialogue("「拿去吧，」他說著將袋子遞給你。「還想要再來一袋嗎？」")
                                    var_0007 = ask_yes_no()
                                    if not var_0007 then
                                        buy_more = false
                                    end
                                else
                                    add_dialogue("「你身上沒有足夠的空間放這袋麵粉。」")
                                    buy_more = false
                                end
                            else
                                add_dialogue("「你身上的金幣不夠買這個， " .. var_0000 .. "。或許改天再來吧。」")
                                buy_more = false
                            end
                        else
                            add_dialogue("「或許下次吧， " .. var_0000 .. ".\"")
                            buy_more = false
                        end
                    end
                else
                    add_dialogue("「磨坊目前已經打烊了。若你能在營業時再來，我很樂意賣給你所有你能帶得動的麵粉。」")
                end
                remove_answer("麵粉")
            elseif answer == "Paws" then
                add_dialogue("「不知你是否注意到，住在這裡的人並不像住在 Britain 的親戚那樣富裕。事實上，我們最近還發生了一起竊案。」")
                remove_answer("Paws")
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_answer("竊案")
                end
            elseif answer == "竊案" or answer == "小偷" then
                add_dialogue("「真的，你可得多加小心， " .. var_0000 .. "。這鎮上有個小偷！商人 Morfin 被偷了好幾瓶珍貴的銀蛇毒液。」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer({"小偷", "竊案"})
                add_answer("蛇毒")
            elseif answer == "蛇毒" then
                add_dialogue("「那是從銀蛇身上採集來的。據說石像鬼在過去常使用這種東西，但我不太清楚這對人類會有什麼影響。或許 Morfin 能告訴你更多細節。」")
                remove_answer("蛇毒")
            elseif answer == "送貨" then
                if get_flag(FLAG_THURSTON_PAID_DELIVERY) then
                    add_dialogue("「這趟送貨的酬勞我已經付過一次了，不會再付第二次。」")
                else
                    var_0008 = remove_party_items(true, 359, 677, 359, 1)
                    if var_0008 then
                        add_dialogue("你把袋子交給 Thurston。他解開袋口伸手進去，抓出一把小麥，用手指細細撥弄著。「我知道 Camille 平常打理農場總是很忙，多虧有你幫忙送過來。」")
                        var_0009 = add_party_items(true, 359, 359, 644, 10)
                        if var_0009 then
                            add_dialogue("「這些應該足夠酬謝你的辛勞了。」他遞給你十枚金幣。")
                            set_flag(FLAG_THURSTON_PAID_DELIVERY, true)
                        end
                    else
                        add_dialogue("「真是傷腦筋！Camille 答應今天會送一批小麥過來，現在卻遲遲未到。真不知那批貨去哪了。」")
                    end
                end
                remove_answer("送貨")
            elseif answer == "活下去的理由" then
                add_dialogue("「我沒有妻子，也沒有家人。我曾考慮過加入友誼會，但最後還是拒絕了。我一無所有，只有這份工作，還有偶爾去鹹狗酒館喝上一杯的消遣。」")
                remove_answer("活下去的理由")
                add_answer({"鹹狗酒館", "友誼會"})
            elseif answer == "友誼會" then
                add_dialogue("「我知道他們在鎮上做了不少好事，但他們身上總有某種說不上來的感覺，讓我覺得很不自在。」")
                if var_0003 then
                    add_dialogue("他注意到你身上的友誼會徽章，連忙清了清喉嚨。「我無意冒犯， " .. var_0000 .. ".\"")
                end
                remove_answer("友誼會")
            elseif answer == "鹹狗酒館" then
                if not get_flag(FLAG_THURSTON_LOVES_POLLY) then
                    add_dialogue("「說實話，我去那裡與其說是為了喝酒，不如說是為了多接近旅店老闆娘 Polly。但她總是在吧台忙得不可開交，我想她肯定沒時間理會我吧。」")
                    set_flag(FLAG_THURSTON_LOVES_POLLY, true)
                else
                    add_dialogue("「我該去鹹狗酒館看看 Polly。」Thurston 眼神放空凝望著遠處，雙眼睜得大大的，臉上浮現出迷戀的神情。突然，他回過神來。「抱歉，你剛才說了什麼嗎？」")
                end
                remove_answer("鹹狗酒館")
            elseif answer == "Polly" then
                if not get_flag(FLAG_THURSTON_COURTING_POLLY) then
                    add_dialogue("你將 Polly 對他的看法轉述給 Thurston。他欣喜若狂地望著你。「Polly 真的這麼說嗎？！她竟然覺得我高攀不上她，這真是太荒謬了！」他頓時把工作拋在腦後，興奮地團團轉。「這麼多年來，我一直默默愛慕著她。我這就去向她求愛！」")
                    set_flag(FLAG_THURSTON_COURTING_POLLY, true)
                else
                    add_dialogue("「真得好好謝謝你告訴我 Polly 的真實心意。我成天守著這座該死的磨坊，簡直像個木頭人一樣，就算她把心意寫在背上我也發現不了！這正是我重拾生活樂趣的契機！」")
                end
                remove_answer("Polly")
            elseif answer == "告辭" then
                add_dialogue("「祝你順心， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_THURSTON)
    end
end
