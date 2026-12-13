--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=13, Bucia)
function npc_bucia_0013(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(13)
        start_conversation()
        add_dialogue("「帶著那顆臭蛋離我遠點。呼！」")
        add_dialogue("「很高興見到你。我的名字是 Bucia ，我負責看管這間生活用品店店。有什麼我可以幫你的嗎？」")
        add_dialogue("「月影城( Moonshade )總是歡迎陌生人。我的名字是 Bucia ──如果你需要幫忙，只要開口問就行了。」")
        add_answer({"綁架", "資訊", "人物", "鎮民", "凡夫俗子", "工匠", "藥劑師 Pothos", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「噢，天啊！該怎麼辦？該怎麼辦？」")
                add_dialogue("「呼叫遊俠！請教法師！這種罪行不能不受懲罰。」")
                add_dialogue("「或許這與魔法風暴有關？或許我們都處在危險之中！」")
                remove_answer("綁架")
            elseif answer == "資訊" then
                add_dialogue("「被你問這麼多問題真令人受寵若驚，")
                add_dialogue("。你想知道什麼？」")
                add_dialogue("「我不確定我是否知道什麼有用的事，但你對什麼感興趣？」")
                add_dialogue("「恐怕我現在很忙。或許我們晚點再談。」")
                remove_answer("資訊")
            elseif answer == "人物" then
                add_dialogue("「在背後談論別人是不對的。」")
                add_dialogue("「所以請不要告訴任何人！你想知道鎮民的事，還是訪客？」")
                remove_answer("人物")
            elseif answer == "鎮民" then
                add_dialogue("「你對凡夫俗子感興趣，還是法師？」")
                remove_answer("鎮民")
            elseif answer == "凡夫俗子" then
                add_dialogue("「我們這些不會施法的人，在這裡只是社會中一小部分不被尊重的人。你想知道誰的事？」")
                remove_answer("凡夫俗子")
            elseif answer == "工匠" then
                add_dialogue("「Ducio 是工匠大師，能夠鍛造或修理各種魔法儀器。」")
                add_dialogue("「不過，他因為事業順利而變得懶散——他的學徒做了大部分的苦力活，而大師卻在酒館裡潤喉！」")
                add_dialogue("「可憐的 Topo ！總有一天他會成為工匠大師，但現在他必須為了微薄的報酬長時間勞動。」")
                remove_answer("工匠")
            elseif answer == "藥劑師 Pothos" then
                add_dialogue("「他最近一直很高興——好像有什麼負擔從他心頭卸下了。」")
                add_dialogue("「Pothos 回來了，他的店也重新開張了。」")
                add_dialogue("「你聽說過關於藥劑師的傳聞嗎？有人說他和瘋狂法師長得不可思議地像。」")
                add_dialogue("「我也這麼認為。」")
                remove_answer("藥劑師 Pothos")
            else
                break
            end
        end
        end_conversation()
    end
end
