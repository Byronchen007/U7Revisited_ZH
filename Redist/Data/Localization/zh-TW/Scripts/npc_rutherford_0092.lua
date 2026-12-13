--- Best guess: Manages Rutherford's dialogue, a one-armed barkeep in Minoc, discussing local murders, the Crown Jewel, Hook, and the Fellowship, with flag-based room rentals and a loop for party member pricing.
function npc_rutherford_0092(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(92)
        end
        add_dialogue("「回頭見啦……至少只要你站在我這隻好眼看得到的正前方，我就能看見你。」")
        return
    end

    start_conversation()
    switch_talk_to(92)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(92))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(287) then
        add_answer("謀殺案")
    end
    if get_flag(64) then
        add_answer("皇冠珠寶號")
    end
    if get_flag(67) then
        add_answer("Hook")
    end
    if not get_flag(279) then
        add_dialogue("你看到一個神情疲憊、少了右臂的男子。他用僅存的一隻手搔著頭，瞇起眼睛朝你這邊張望。")
        set_flag(279, true)
    else
        add_dialogue("「喂，最近過得怎樣啊， " .. var_0000 .. "？」Rutherford 朝你喊道。")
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
            add_dialogue("他重重咳了一聲清清嗓子。「俺叫 Rutherford。很高興見到你。」~~ 他伸出油膩膩的手要與你握手，直到你握住為止都不肯縮回去。")
            remove_answer("姓名")
        elseif answer == "職業" then
            if get_flag(287) then
                add_dialogue("「俺就是花格木塞酒館的老闆兼酒保啊。在 Minoc，再也找不到比這兒更適合談論每日大事的地方了。」")
                if var_0002 == 23 then
                    add_dialogue("他朝著剛才用來擦拭吧台的抹布咳了一聲。")
                    var_0003 = npc_id_in_party(4)
                    if var_0003 then
                        add_dialogue("「又見面了，Dupre 爵士！你這麼喜歡俺這間小店，才會特地回來光顧吧？」")
                        second_speaker(4, 0, "「我親愛的 Rutherford，這倒與花格木塞酒館無關，純粹是因為我貪杯美酒罷了！」")
                    end
                    add_answer({"房間", "買賣", "大事", "Minoc"})
                else
                    add_dialogue("「現在可不是閒聊的時候！William 的鋸木廠那邊有兩個人被謀殺了！」")
                    set_flag(287, true)
                end
            else
                add_dialogue("「現在可不是閒聊的時候！William 的鋸木廠那邊有兩個人被謀殺了！」")
                set_flag(287, true)
            end
        elseif answer == "買賣" then
            if var_0002 == 23 then
                add_dialogue("「我們這裡有琳瑯滿目的瓊漿玉液能潤你的喉舌，還有珍饈佳餚能滿足你的口腹之慾。」")
                npc_ape_honey_request_0990()
            else
                add_dialogue("「俺今天的活兒已經幹完了，請你改天再來吧。多謝了。」")
            end
            remove_answer("買賣")
        elseif answer == "房間" then
            if var_0002 == 23 then
                add_dialogue("「在這兒住一晚的房錢很公道，每人只要 8 枚金幣。要來一間嗎？」")
                if ask_yes_no() then
                    var_0004 = get_party_members()
                    var_0005 = 0
                    for i = 1, var_0004 do
                        var_0005 = var_0005 + 1
                    end
                    var_0009 = var_0005 * 8
                    var_000A = get_party_gold()
                    if var_000A >= var_0009 then
                        var_000B = add_party_items(true, 359, 255, 641, 1)
                        if not var_000B then
                            add_dialogue("「你身上帶的東西太多，拿不下房間鑰匙了， " .. var_0000 .. "!\"")
                        else
                            add_dialogue("「這是你的房間鑰匙。只在你離開之前有效。」")
                            var_000C = remove_party_items(var_0009, 644, -359, -359)
                        end
                    else
                        add_dialogue("「你身上的金幣不夠啊？那可真不妙。」")
                    end
                else
                    add_dialogue("「那就等改天晚上再說吧。」")
                end
            else
                add_dialogue("「還請你在俺正常營業的時段再提出這項要求，俺會感激不盡的。」")
            end
            remove_answer("房間")
        elseif answer == "Minoc" then
            add_dialogue("「沒錯，這鎮上平常可安靜得很。直到最近才出了這檔子事！」他原本瞇著的眼睛忽然睜得老大，直勾勾地盯著你。")
            if var_0002 == 23 then
                add_dialogue("「話說回來，外地人，你剛才說你是什麼時候進鎮上來著？」~~仔細打量了你一會兒後，他聳聳肩，又回去擦拭吧台了。")
            end
            remove_answer("Minoc")
        elseif answer == "大事" then
            add_dialogue("「在鋸木廠發生這樁慘案之前，大夥兒滿嘴都在議論那座紀念碑的事呢。」")
            remove_answer("大事")
            add_answer({"鋸木廠", "紀念碑"})
        elseif answer == "謀殺案" then
            add_dialogue("「嗯，我想這下就能把你從嫌疑犯名單上劃掉了。要是你真是兇手，你大可不必到處找人打聽這起謀殺案到底發生了什麼事。人就在現場的話，早就一清二楚了嘛。」")
            remove_answer("謀殺案")
        elseif answer == "鋸木廠" then
            add_dialogue("「話說，你不是本地人吧？」他滿懷戒心地看著你。「你該不會剛好是友誼會的人吧？」")
            var_000D = ask_yes_no()
            if var_000D then
                add_dialogue("「俺就這麼覺得！」")
                add_answer({"友誼會", "謀殺案"})
            else
                add_dialogue("「只是問問罷了！你用不著生氣啊！」")
                add_answer({"友誼會", "謀殺案"})
            end
            remove_answer("鋸木廠")
        elseif answer == "Hook" then
            add_dialogue("「俺認識他！他是個住在 Buccaneer's Den 的海盜。大夥兒都說 Hook 心狠手辣，只要價碼合適，連親娘都殺得下手，俺敢打賭這話一點不假。~~「哼，俺有一次就跟那個 Hook 交過手。俺算走運的了，逃出來時只丟了一條右臂，好歹還留下一隻好眼睛。大概就是從那時候起，俺開始對海盜這行產生了動搖，所以現在才會待在這裡。")
            add_dialogue("「俺最近沒見過他，不過聽人描述那起謀殺案現場的慘狀，聽起來還真像是他的手筆！」")
            set_flag(260, true)
            utility_set_party_quest_prop8_1041(10)
            remove_answer("Hook")
        elseif answer == "皇冠珠寶號" then
            add_dialogue("「那艘船最近確實來過這裡。說起來，正好就是發生謀殺案的那天晚上！這其中會不會有什麼關聯？嗯……」")
            remove_answer("皇冠珠寶號")
        elseif answer == "友誼會" then
            add_dialogue("「謝天謝地，這幾週全鎮的人都劍拔弩張，好在還有友誼會設法把鎮上的人團結起來。俺不是會員什麼的，但俺老早就聽說了他們做的種種善事。像是救濟窮人吃飯之類的。」")
            remove_answer("友誼會")
        elseif answer == "紀念碑" then
            add_dialogue("「哦，你說的一定是他們打算為俺們的造船匠蓋的那座雕像吧。他叫 Owen，是咱們本地長大的小伙子。俺聽說那雕像要建得跟人騎在馬上一般高，上頭的 Owen 還拿著望遠鏡眺望什麼似的。」")
            remove_answer("紀念碑")
        elseif answer == "告辭" then
            break
        end
    end
    return
end