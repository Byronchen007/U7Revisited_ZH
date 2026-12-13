--- Best guess: Manages Figg's dialogue, discussing his role as caretaker of the Royal Orchards, his Fellowship membership, and his accusations against Weston, with flag-based apple transactions.
function npc_figg_0045(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(45)
        end
        add_dialogue("「我看你該上路了。」")
        return
    end

    start_conversation()
    switch_talk_to(45)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_lord_or_lady()
    var_0002 = is_player_wearing_fellowship_medallion()
    var_0003 = utility_distance_under_20_1020(26, 45)
    if var_0000 == 7 then
        if var_0003 then
            add_dialogue("Figg 正全神貫注地聆聽友誼會的集會，完全沒理會你與他攀談的企圖。")
            return
        elseif get_flag(218) then
            add_dialogue("「你見到 Batlin 了嗎？他在哪裡？他得來主持我們的集會啊！」")
        else
            add_dialogue("「天哪！已經九點了！失陪了，我必須去參加今晚的友誼會集會。」")
            return
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(198) then
        add_answer("Weston")
    end
    if get_flag(148) then
        add_answer("友誼會")
    end
    if not get_flag(174) then
        add_dialogue("你看見一名男子，他那佈滿皺紋的臉龐簡直是暴躁易怒的寫照。")
        set_flag(174, true)
    else
        add_dialogue("「你想與我說些什麼嗎， " .. var_0001 .. "？」Figg 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Figg。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是這座位於 Britain 的皇家果園管理員。」")
            add_answer({"皇家果園", "管理員"})
        elseif answer == "管理員" then
            add_dialogue("「我的職責包括照料果樹、在採收時節看管採果工，以及守護皇家果園免受竊賊侵擾。」")
            add_answer({"竊賊", "採果工", "果樹"})
            remove_answer("管理員")
        elseif answer == "果樹" then
            add_dialogue("「蘋果樹需要無微不至的照料。我必須確保每棵樹的水分既充足又不至於過量，還得妥善修剪枝葉，並隨時提防害蟲或蠹蟲糟蹋了收成。此外，我也得拾起所有落地的蘋果，這本身就是一項大工程。」")
            remove_answer("果樹")
        elseif answer == "採果工" then
            add_dialogue("「他們大多是來自 Paws 的流動農工。就因為他們曾經種過田，便自以為比我還懂如何照管果園！這簡直荒謬透頂。而且這些採果工向來不太聽從指揮。」")
            remove_answer("採果工")
        elseif answer == "竊賊" then
            add_dialogue("「只要我稍微鬆懈，他們準會把果園偷到連根樹枝都不剩！我如此賭上性命與安危守護這座果園，不列顛王理應親自頒給我一枚勳章才對。哼，我最近才又抓到一名竊賊，名叫 Weston。」")
            remove_answer("竊賊")
            add_answer("Weston")
        elseif answer == "皇家果園" then
            add_dialogue("「這兒栽種著全不列顛尼亞最上等的蘋果。我本可以讓你嚐上一顆，但顯然你並非貴族出身，這可就觸犯王法了。」")
            remove_answer("皇家果園")
        elseif answer == "Weston" then
            add_dialogue("「全托我的福，他現在已經待在監獄裡了！我第一眼瞧見他就知道他心懷不軌！他那副模樣一看就是個偷蘋果的慣犯，於是我立刻讓鎮守衛把他給逮了。」")
            add_answer({"蘋果竊賊", "監獄"})
            if get_flag(148) then
                add_answer("友誼會")
            end
            remove_answer("Weston")
        elseif answer == "監獄" then
            add_dialogue("「沒錯，Weston 如今就住在本城的監獄裡。若你不信，大可親自過去瞧瞧！」")
            remove_answer("監獄")
        elseif answer == "蘋果竊賊" then
            add_dialogue("「哦，他來這兒編了一套苦情戲碼。不過像我這樣精明的人性觀察家，一眼就能看穿別人的真實意圖，那往往與他們嘴上說的截然相反！」")
            remove_answer("蘋果竊賊")
            add_answer({"觀察家", "苦情戲碼"})
        elseif answer == "苦情戲碼" then
            add_dialogue("「我也記不太清了。無非是說什麼他在 Paws 的貧困妻小快要餓死之類的鬼話。」")
            remove_answer("苦情戲碼")
        elseif answer == "觀察家" then
            add_dialogue("「是的，我自認看人的眼光絕對稱得上水準之上。你知道我是怎麼練就這身本領的嗎？」")
            var_0004 = ask_yes_no()
            if var_0004 then
                add_dialogue("「哦，那你可真是聰明過人啊！」")
            else
                add_dialogue("「那我就告訴你吧！我是友誼會的一員！」")
                utility_ship_1049()
            end
            remove_answer("觀察家")
        elseif answer == "理念" then
            utility_ship_1050()
            remove_answer("理念")
        elseif answer == "友誼會" then
            add_dialogue("「沒錯，我是友誼會的成員。但若將皇家果園的蘋果送給友誼會，那可是犯罪，也違背了我的神聖職責。雖然私賣蘋果同樣違規，但我不過是想幫那個叫 Weston 的人一把罷了。結果換來的就是這些指責嗎？哼！」")
            if var_0002 then
                add_dialogue("他湊近你身邊壓低聲音說道：「畢竟你也是友誼會的一員。我難道不是你的弟兄嗎？難道你不該信任我嗎？」他對你狡黠地眨了眨眼。")
                var_0005 = add_party_items(true, 16, 359, 377, 1)
                if var_0005 then
                    add_dialogue("「你瞧？我就是你的弟兄！」他遞給你一顆蘋果。")
                else
                    add_dialogue("「我本想送你一顆蘋果以表誠意，但看來你身上的負重已經太沉了。」")
                end
            else
                add_dialogue("「不過，一個惡名昭彰的罪犯所做的無謂指控，就別再提了吧。」")
                add_answer("買賣")
            end
            remove_answer("友誼會")
        elseif answer == "買賣" then
            add_dialogue("「我也可以順道幫你一個忙。你想不想只花區區五枚金幣的微薄代價，買一顆這麼漂亮的蘋果？」")
            var_0006 = ask_yes_no()
            if var_0006 then
                var_0007 = remove_party_items(5, 644, -359, -359)
                if var_0007 then
                    var_0008 = add_party_items(true, 16, 359, 377, 1)
                    if var_0008 then
                        add_dialogue("Figg 從一旁的籃子裡拿出一顆蘋果，在襯衫上稍微擦拭一番後遞給了你。")
                    else
                        add_dialogue("「你拿不動這顆蘋果！你攜帶的東西太多了！」")
                    end
                else
                    add_dialogue("「你連買一顆蘋果的金幣都不夠！竟敢浪費國王欽點皇家果園管理員的寶貴時間。滾開，鄉巴佬！趁我還沒叫衛兵之前快滾！」")
                    return
                end
            else
                add_dialogue("「好吧。但你可錯過了難得的機會啊。話說回來，呃，如果你別向任何人提起我們剛才的小小談話，我會非常感激的。一言為定？」")
                var_0009 = ask_yes_no()
                if var_0009 then
                    add_dialogue("「啊，我就知道你是個懂事的好夥伴。」")
                else
                    add_dialogue("「不行嗎！好吧，那就算了。」")
                    return
                end
            end
            remove_answer("買賣")
        elseif answer == "告辭" then
            break
        end
    end
    return
end