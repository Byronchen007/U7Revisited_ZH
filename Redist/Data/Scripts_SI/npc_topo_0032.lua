--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=32, Topo)
function npc_topo_0032(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(32)
        start_conversation()
        add_dialogue("「容我自我介紹。我是工匠 Topo ，是 Ducio 大師的學徒。」")
        add_dialogue("「我很幸運，能為這麼有才華的工匠服務。」")
        add_dialogue("「我希望有一天能像我師傅一樣又富裕又懶惰！」")
        add_answer({"綁架", "工匠", "魔導人偶", "法師", "Torrissio", "高階法師", "Andrio", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「在這個敏感時期，我為你感到非常抱歉。悲傷是一種自然的情感…」")
                add_dialogue("「你應該把這件事告訴遊俠(Rangers)們。 Julia 不會讓這種不公義的事情存在的，我敢肯定。」")
                remove_answer("綁架")
            elseif answer == "工匠" then
                add_dialogue("「我已經和 Ducio 大師一起工作好幾年了。很快我就能開一家自己的店…我要叫它 Topo 的寶藏。」")
                add_dialogue("「你是一個學徒，孩子！你不是和我一起工作。你是為我工作！明白嗎？」")
                add_dialogue("「是的，師傅…」")
                add_dialogue("「我負責陶器。魔導人偶們很難處理泥漿…它們通常在陶器完全成型並準備燒製之前就會把它弄碎。燒製之後它們就沒問題了，但在那之前——那就是我的工作。」")
                remove_answer("工匠")
            elseif answer == "魔導人偶" then
                add_dialogue("「我師傅是月影城( Moonshade )裡最富有的凡夫俗子(Mundanes)之一。當然，跟法師們沒得比。我們有三個魔導人偶——一個負責縫紉，一個負責打鐵，還有一個負責烘焙。」")
                add_dialogue("「這就是我師傅真正的專長…讓所有其他人替他工作！」")
                remove_answer("魔導人偶")
            elseif answer == "法師" then
                add_dialogue("「這就是月影城( Moonshade )裡真正的財富所在，")
                add_dialogue("。但如果你沒有魔法，你就必須為了生活而工作…」")
                add_dialogue("「除非你是我師傅！」")
                add_dialogue("「一個低微的凡夫俗子唯一能指望的，就是買得起 Torrissio 製造的魔導人偶，來幫忙分擔工作。」")
                remove_answer("法師")
            elseif answer == "Torrissio" then
                add_dialogue("「Torrissio 是製造魔導人偶的高階法師(Adept)。沒有人知道他是怎麼做到的…」")
                add_dialogue("「你是法師嗎， Topo ？」")
                add_dialogue("「不是，師傅…我是一個凡夫俗子學徒。」")
                add_dialogue("「那你就不會知道一個法師可能會或可能不會知道什麼！」")
                remove_answer("Torrissio")
            elseif answer == "高階法師" then
                add_dialogue("「那些被賦予魔法能力的人並不都是平等的，")
                add_dialogue("。有些人，像 Andrio ，是還在學習手藝的新手。而有些人，像 Stefano ，即使學了也幾乎沒有什麼力量可以施展。」")
                remove_answer("高階法師")
            elseif answer == "Andrio" then
                add_dialogue("「Andrio 是我的朋友…這很令人驚訝，因為他也是個新手小法師。也許他還沒有發展出那種無法無天的傲慢。」")
                add_dialogue("「說夠了沒！回去工作！」")
                add_dialogue("「是的，師傅…」")
                remove_answer("Andrio")
            else
                break
            end
        end
        end_conversation()
    end
end
