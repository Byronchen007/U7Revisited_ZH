--- Best guess: Manages Rudyom's dialogue, a senile mage discussing his failing magic, blackrock experiments, and a lost flying carpet, with flag-based spell and reagent transactions.
function npc_rudyom_0074(eventid, objectref)
    local var_0000, var_0001

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(74)
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(101) then
        add_answer({"月之門", "黑石"})
    end
    if not get_flag(231) then
        add_dialogue("這位年邁的法師看起來比你上次見到他時更加蒼老糊塗了。")
        set_flag(231, true)
    else
        if not get_flag(3) then
            add_dialogue("「你是何人？」 Rudyom 問道。「喔——我想起來了。」")
        else
            add_dialogue("「又見面了，聖者！」 Rudyom 眉開眼笑地說道。")
        end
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
            add_dialogue("「這我還記得，我叫 Rudyom。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            if not get_flag(3) then
                add_dialogue("「我也不太確定了。我曾是位法力高強的法師！如今卻什麼都施展不出來，魔法全亂了套！若你需要，我倒是可以賣你一些藥材與法術。還有，別去管那張飛毯——它飛不起來了！」")
                add_answer("飛毯")
            else
                add_dialogue("「我是位法力高強的法師！魔法正是我的拿手領域！我可以賣你法術或藥材。」")
            end
            add_answer({"藥材", "法術", "魔法"})
        elseif answer == "魔法" then
            if not get_flag(3) then
                add_dialogue("「我不明白出了什麼問題，我的魔法再也不像從前那樣靈驗了。」")
            else
                add_dialogue("「乙太終於暢通無阻了！魔法再次回到我們身邊了！」")
            end
            remove_answer("魔法")
        elseif answer == "飛毯" then
            add_dialogue("「就是那張大藍毯。那是張飛毯，但它現在無法正常運作了。」")
            add_dialogue("Rudyom 環顧四周，抓了抓頭。")
            add_dialogue("「真怪，不久前它還在這兒呢。喔！我想起來了。幾週前有幾個冒險者借走了我的飛毯，回來時說他們把它弄丟在 Serpent's Spine 附近，大概就在 Lost River 一帶吧。若你想去找回來，就歸你所有吧。它本來就飛不太動，或許你有辦法讓它正常運作。反正我本來就不喜歡那個顏色！」")
            remove_answer("飛毯")
        elseif answer == "法術" then
            add_dialogue("「你想買些法術嗎？」")
            var_0000 = ask_yes_no()
            if var_0000 then
                utility_shop_0987()
            else
                add_dialogue("「喔，那就算了吧。」")
            end
        elseif answer == "藥材" then
            add_dialogue("「你想買些藥材嗎？」")
            var_0001 = ask_yes_no()
            if var_0001 then
                utility_shopreagents_0988()
            else
                add_dialogue("「喔，那就算了吧。」")
            end
        elseif answer == "黑石" then
            add_dialogue("「別向我提起那該死的礦石名稱！它可讓我吃盡了苦頭！在我神智還清醒時，我曾用那鬼東西進行實驗，但現在我無論如何都記不起自己當初想做什麼了。」")
            add_answer("實驗")
            remove_answer("黑石")
        elseif answer == "月之門" then
            if not get_flag(4) then
                add_dialogue("「它們真夠惱人的，不是嗎？我深信黑石正是解決問題的關鍵。真希望我的腦袋沒有糊塗，否則我就能繼續我的研究了……」")
            else
                add_dialogue("「我聽說它們已永遠消失了。別自責，聖者。這場災變只會為實驗與探索的新紀元鋪路——但願如此。」")
            end
            remove_answer("月之門")
        elseif answer == "實驗" then
            add_dialogue("「我把一切都記在筆記本裡了，應該就在這附近某處，你儘管拿去看吧。不過離那個該死的轉換器遠一點——那玩意兒很危險！」")
            add_answer({"筆記本", "轉換器"})
            remove_answer("實驗")
        elseif answer == "筆記本" then
            add_dialogue("「我用它來記錄自己關於黑石以及黑石轉換器的實驗。」")
            remove_answer("筆記本")
        elseif answer == "轉換器" then
            add_dialogue("「就是那個長得像魔杖的東西。它原本應該能磁化並以魔法轉換黑石，但運作並不正常。你試著拿它對準一塊黑石，就會明白我的意思了。可別站太近！如果你想要一塊廢鐵的話，儘管拿去吧！」")
            utility_set_party_quest_prop8_1041(50)
            remove_answer("轉換器")
        elseif answer == "告辭" then
            if not get_flag(3) then
                add_dialogue("「這麼快就要走了嗎？哎呀呀。希望你再回來時我還記得你。」")
            else
                add_dialogue("「再見了，聖者。」")
            end
            break
        end
    end
    return
end