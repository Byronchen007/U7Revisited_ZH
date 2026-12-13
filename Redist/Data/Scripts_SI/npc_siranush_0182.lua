--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=182, Siranush)
function npc_siranush_0182(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(182)
        start_conversation()
        add_dialogue("「Edrin！你來了…」")
        add_dialogue("「Siranush！我本已對再次見到你不抱希望了！我多希望我能永遠與你在一起…」")
        add_dialogue("「你用我生前從未體會過的愛填滿了我的世界。為此，我召喚你來此，為的是見你最後一面…」")
        add_answer({"期待", "時間早晚", "巨蛇項鍊", "力量之物", "權威", "果雷", "沼澤", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "期待" then
                add_dialogue("「正如 Edrin 告訴過你關於我的事，他也曾在夢中見過你。我知道你會來的…這只是時間早晚的問題。」")
                remove_answer("期待")
            elseif answer == "時間早晚" then
                add_dialogue("「在我自己的夢中，我看到了你會需要巨蛇項鍊。我知道在你能完成你的任務之前，你必須先來這裡。」")
                remove_answer("時間早晚")
            elseif answer == "巨蛇項鍊" then
                add_dialogue("「這是一件來自果雷村( Gorlab )建立之後，在這片土地定居的人們的力量之物。這是給你的獎勵。」")
                remove_answer("巨蛇項鍊")
            elseif answer == "力量之物" then
                add_dialogue("「我不知道它能做什麼…我只知道它是一整套珠寶中的一件。而且它是某種權威的象徵。」")
                remove_answer("力量之物")
            elseif answer == "權威" then
                add_dialogue("「我已經被困了很長一段時間了，聖者。」 「我所知道的只有蛇神教徒( Ophidians )似乎崇拜巨蛇，而帶有巨蛇標誌的神器通常具有魔法淵源。我不知道它能做什麼。」")
                remove_answer("權威")
            elseif answer == "果雷" then
                add_dialogue("「躺在沼澤中的遺跡是我村莊的遺址。不過果雷並不一直都是沼澤。」 「很久以前，果雷曾經是一個繁榮的社區，聖者。」")
                remove_answer("果雷")
            elseif answer == "沼澤" then
                add_dialogue("「當我還是果雷的治療師時，村莊建在堅固的土地上。我們阻擋了沼澤並耕種肥沃的土壤。」 「但在我們被困在這個被遺棄的地方之後，我們建立的防禦土牆崩塌了，沼澤升起並吞噬了村莊。」")
                remove_answer("沼澤")
            else
                break
            end
        end
        end_conversation()
    end
end
