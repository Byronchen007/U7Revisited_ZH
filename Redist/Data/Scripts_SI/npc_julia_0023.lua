--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=23, Julia)
function npc_julia_0023(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(23)
        start_conversation()
        add_dialogue("「陌生人，我有什麼能幫你的嗎？」")
        add_dialogue("「我們又見面了。」")
        add_answer({"綁架", "姓名", "遊俠", "守護者", "月之城", "月影城", "魔法", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「我有一個極好的消息，")
                add_dialogue("！我親自和領主法師談過了，他同意接見你。」")
                add_dialogue("「涉及魔法的犯罪理所當然必須由法師議會來處理。」")
                add_dialogue("「由於我的介入，領主法師將很樂意與你談談。請盡快去見他！」")
                remove_answer("綁架")
            elseif answer == "姓名" then
                add_dialogue("「這關你什麼事？你是誰，跑到我的城市來問東問西？」")
                add_dialogue("「如果你非要知道，我是 Julia ，遊俠的首領。如果你敢在月影城惹麻煩，我會看著你被送進地牢！」")
                remove_answer("姓名")
            elseif answer == "遊俠" then
                add_dialogue("「我們是月影城的守護者。法師之城一直以來都是由遊俠來保護的。」")
                add_dialogue("「這個傳統可以追溯到古老的月之城(City of Moon)，那是我們祖先的家園。」")
                remove_answer("遊俠")
            elseif answer == "守護者" then
                add_dialogue("「你以為強大的法師會去處理每個小偷或街頭小混混嗎？當然不會！」")
                add_dialogue("「這就是遊俠存在的目的。為了防止普通的麻煩事打擾到法師們的工作。如果你不是法師，那你就有資格被稱作普通的麻煩事。」")
                remove_answer("守護者")
            elseif answer == "月之城" then
                add_dialogue("「你正在挖出古老的歷史！」")
                add_dialogue("「在很久以前，有一個名為 Sosaria 的和平土地。這是一個擁有多個王國和文化的土地，一個個體的天堂。」")
                add_dialogue("「但時代變了。一個名為『不列顛』的暴君推翻了王國，並自立為王。」")
                add_dialogue("「沒必要這麼粗俗。惡魔之王已經死了很多個世紀了。現在沒有人侍奉他了。」")
                remove_answer("月之城")
            elseif answer == "月影城" then
                add_dialogue("「是的，法師之城。這裡有很多魔法，以及不少的巫術。」")
                add_dialogue("「這個名字深具象徵意義。『月』代表著超越凡庸之輩的力量，就宛如明月高懸於塵世之上。」")
                add_dialogue("「至於『影』，則象徵著庇護，為我們擋下『誠實』那殘酷的光芒。在此地，我們也信奉『真實』，但僅限於合理的範圍內。」")
                remove_answer("月影城")
            elseif answer == "魔法" then
                add_dialogue("「法師們使用藥材之類的東西來施展魔法。它的好壞取決於施法者的意圖。」")
                add_dialogue("「魔法本身既不善良也不邪惡。但巫術完全是另一回事。」")
                remove_answer("魔法")
            else
                break
            end
        end
        end_conversation()
    end
end
