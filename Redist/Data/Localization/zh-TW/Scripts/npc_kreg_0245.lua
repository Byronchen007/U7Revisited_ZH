--- Best guess: Manages Kreg's dialogue at the Abbey, a monk posing as an alchemist but revealed as a thief planning to escape using a potion of invisibility.
function npc_kreg_0245(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid == 1 then
        switch_talk_to(245)
        var_0000 = get_lord_or_lady()
        var_0001 = get_npc_name(245)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        var_0002 = get_alignment(var_0001)
        if var_0002 == 2 then
            set_schedule_type(0, var_0001)
        end
        if get_flag(345) and get_flag(328) then
            add_answer("竊賊")
        end
        if not get_flag(328) then
            add_dialogue("那位看起來十分友善的修士向你招手示意，要你過去。")
            set_flag(328, true)
        else
            add_dialogue("「你好， " .. var_0000 .. ".\"")
            if get_flag(303) then
                add_answer("給予藥水")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("他微笑著說：「我叫 Kreg， " .. var_0000 .. ".\"")
                if get_flag(345) then
                    add_answer("竊賊")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是這座修道院的修士。目前正在研製一種煉金藥劑。」")
                add_answer({"修道院", "藥劑"})
            elseif answer == "竊賊" then
                add_dialogue("「啊！被你識破了嗎？那可真是太遺憾了……對你而言！」")
                utility_set_party_quest_prop8_1041(100)
                var_0003 = count_objects(359, 359, 561, 245)
                if var_0003 >= 1 then
                    var_0004 = create_new_object(561)
                    var_0005 = give_last_created(245)
                end
                set_alignment(2, var_0001)
                set_schedule_type(0, var_0001)
                return
            elseif answer == "修道院" then
                add_dialogue("「遺憾的是，我全心投入在研究之中，實在抽不出時間去探訪周遭地區或結識新面孔。」")
                remove_answer("修道院")
            elseif answer == "藥劑" then
                add_dialogue("「這個嘛， " .. var_0000 .. "，我們修道院很快就要立下緘默之誓了。不過，要讓大家習慣寂靜無聲的日子還需要一些時間。因此，我正在調配一種能讓飲用者暫時靜音的藥水。它的原理和隱形藥水非常相似。」")
                add_answer({"隱形", "誓言"})
                remove_answer("藥劑")
            elseif answer == "誓言" then
                add_dialogue("「其實嘛，」他看起來有些尷尬，「在讀了一本將我們與前輩們比較的書之後，我們發現大多數人都期望我們能立下緘默之誓。」")
                add_dialogue("「所以囉，」他聳了聳肩，「只要我能做出那種藥水，我們就決定這麼做。我知道這聽起來很荒唐，但我真心相信這能幫助我們釀出更多美酒。」")
                remove_answer("誓言")
                add_answer({"葡萄酒", "前輩"})
            elseif answer == "前輩" then
                add_dialogue("「你肯定明白我在說什麼吧？冥想、緘默、美學、苦行之類的。」")
                remove_answer("前輩")
            elseif answer == "葡萄酒" then
                add_dialogue("「修士們釀的葡萄酒在全不列顛尼亞都享有盛名，至少我一直這麼以為。」他臉上浮現出困惑的神情。")
                add_dialogue("「啊，算了，這不要緊。無論如何，我誠心推薦你務必嚐嚐我們這絕佳的美酒。」")
                remove_answer("葡萄酒")
            elseif answer == "隱形" then
                add_dialogue("「事實上，我的研究目前遇到了瓶頸，因為我無法確定幾種關鍵藥材的性質。我需要一瓶隱形藥水來進行分析，這樣研究才能繼續推進。」他滿懷希望地看著你。「你願意為我的研究去弄一瓶藥水來嗎？你在法師 Nicodemus 那裡應該很容易就能找到。」")
                var_0006 = ask_yes_no()
                if var_0006 then
                    add_dialogue("他嘆了口氣，顯然如釋重負。「謝謝你， " .. var_0000 .. ".\"")
                    set_flag(303, true)
                else
                    add_dialogue("「你確定嗎？作為回報，我可以告訴你一些情報。」")
                    add_answer("情報")
                end
                remove_answer("隱形")
            elseif answer == "情報" then
                add_dialogue("「只要你把隱形藥水帶給我，我就告訴你關於不列顛王、友誼會或 Buccaneer's Den 的消息。」")
                set_flag(303, true)
                remove_answer("情報")
            elseif answer == "給予藥水" then
                var_0007 = remove_party_items(true, 7, 359, 340, 1)
                if var_0007 then
                    add_dialogue("他從你手中接過藥水，隨即一口飲盡。「謝謝你， " .. var_0000 .. "，感謝你助我脫身！」隨著他的身影逐漸消失，他的笑聲在你的耳邊迴盪。")
                    remove_npc(245)
                    return
                else
                    add_dialogue("「你身上並沒有藥水可以給我，」他傷心地說。「看來我的研究又得再等等了。」")
                end
                remove_answer("給予藥水")
            elseif answer == "告辭" then
                add_dialogue("他向你點頭道別。")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(245)
    end
    return
end