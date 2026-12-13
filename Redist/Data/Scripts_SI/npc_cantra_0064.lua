--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=64, Cantra)
function npc_cantra_0064(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(64)
        start_conversation()
        add_dialogue("「我並不像看起來那麼小！你知道對於同年齡的人來說長得嬌小有多困難嗎？我十四歲了，幾乎到了可以成為蒙利多城( Monitor )騎士( Knight )的年紀。但大家都以為我只是個小女孩…」")
        add_dialogue("「嗯，抱歉。我是說，歡迎來到蒙利多城！我的名字是 Cantra 。」")
        add_dialogue("「我覺得很累，但我沒事！我的腦海裡充滿了可怕的夢靨。你救了我！我會永遠記住你的！」")
        add_answer({"Marsten", "許可", "騎士", "父親", "訓練", "騎士考驗", "地點", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Marsten" then
                add_dialogue("「聽到 Marsten 背叛了我們，我感到很驚訝。我簡直不敢相信。」")
                add_dialogue("「要成為蒙利多城的騎士，你必須先徵求蒙利多城領主( Lord of Monitor )的許可。」")
                add_dialogue("「Marsten 是蒙利多城領主。總有一天他會為我舉辦一場宴會，慶祝我成為一名騎士。」")
                remove_answer("Marsten")
            elseif answer == "許可" then
                add_dialogue("「如果你想參加騎士考驗( Knight's Test )，你必須徵求 Marsten 領主的許可。」")
                remove_answer("許可")
            elseif answer == "騎士" then
                add_dialogue("「為了成為一名騎士，我訓練了很長一段時間。世界上沒有什麼比成為騎士更棒的事了！」")
                add_dialogue("「我的父親是一名騎士，而且非常優秀。但他現在已經死了。」")
                add_dialogue("「當我滿十五歲時，我就可以參加騎士考驗( Test of Knighthood )，成為一名偉大的戰士！」")
                remove_answer("騎士")
            elseif answer == "父親" then
                add_dialogue("「大家都說他可能還活著，但他已經失蹤好幾個星期了。我已經夠大了，可以面對真相了。」")
                add_dialogue("「他在蒙利多城附近巡邏。他告訴長槍兵( Pikemen )說他發現了一些可疑的東西，然後他去查看…就再也沒有回來了。」")
                add_dialogue("「一定是哥布林！我拒絕哭泣。但我發誓，我殺死的前十二隻哥布林將是為了他！」")
                remove_answer("父親")
            elseif answer == "訓練" then
                add_dialogue("「我很強壯。我準備好了。哥布林絕不是我的對手！我訓練得很好。」")
                add_dialogue("「如果你需要一位訓練師，我可以推薦一位。大家都說 Shazzana 是最好的訓練師，但她簡直是個暴君！」")
                add_dialogue("「自從我父親死後， Caladin 一直是我的訓練師。他又高又大聲，有時還有點笨，但他有一副好心腸。」")
                remove_answer("訓練")
            elseif answer == "騎士考驗" then
                add_dialogue("「我這輩子都在為考驗做準備！任何你需要知道的事情，我都可以告訴你。」")
                add_dialogue("「如果你知道秘密的話，它真的沒那麼危險。而且 Shmed 沒什麼好擔心的。」")
                add_dialogue("「你想知道什麼？」")
                remove_answer("騎士考驗")
            elseif answer == "地點" then
                add_dialogue("「騎士考驗在城鎮北方的騎士山脈( Knight Mountains )舉行。你必須沿著公路向西的小徑前進。」")
                add_dialogue("「但是要小心哥布林！他們最近離城鎮越來越近了。即使是最勇敢的戰士如果遭到伏擊也可能被殺…」")
                remove_answer("地點")
            else
                break
            end
        end
        end_conversation()
    end
end
