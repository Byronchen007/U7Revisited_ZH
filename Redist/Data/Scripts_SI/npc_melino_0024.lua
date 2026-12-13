--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=24, Melino)
function npc_melino_0024(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(24)
        start_conversation()
        add_dialogue("「抱歉，但你把我誤認成別人了。你不可能是在跟我說話，因為我是法師…而你只是個凡夫俗子。」")
        add_dialogue("「我再也不會跟你說話了！」")
        add_dialogue("「我相信我們沒見過面。很高興能認識一位年輕的新法師。」")
        add_answer({"新法師", "其他法師", "議會", "Mortegro", "Vasculio", "失蹤", "實驗", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "新法師" then
                add_dialogue("「你當然是新來的！我認識月影城裡所有的其他法師…但我以前從未見過你。」")
                add_dialogue("「而你帶著法術書，所以你不是凡夫俗子。因此，你是一名法師。」")
                add_dialogue("「經過仔細的推理，你就是一名新法師！」")
                add_dialogue("「但我不記得在 Fedabiblio 的訓練課程中見過你…不過我通常不太注意那些新手就是了。」")
                remove_answer("新法師")
            elseif answer == "其他法師" then
                add_dialogue("「雖然我太忙了無法進入議會，但我還是有很好的人脈。許多法師在進行研究時都會來請教我。」")
                add_dialogue("「我一直都有很好的人脈——甚至在我成為議會成員之前。許多法師在進行研究時都會來請教我。」")
                remove_answer("其他法師")
            elseif answer == "議會" then
                add_dialogue("「法師議會是月影城的統治機構。受邀成為議會成員是極大的榮譽，但我不得不拒絕…」")
                add_dialogue("「目前的成員是 Mortegro 、 Gustacio 和 Filbercio …這當然不用說。」")
                add_dialogue("「法師議會是月影城的統治機構。我本來不想接受議會的席位，但 Columna 說服了我…」")
                add_dialogue("「其他成員當然是 Gustacio 和 Filbercio …」")
                remove_answer("議會")
            elseif answer == "Mortegro" then
                add_dialogue("「Mortegro 是當地的死靈法師。他專精於和死者交談，而不是喚醒他們。這樣也好，因為議會不贊同這類行為。」")
                add_dialogue("「畢竟，當你有凡夫俗子可以當僕人時，為什麼還要喚醒死者來當僕人呢？而且很明顯，我們不需要另一個 Vasculio 。」")
                add_dialogue("「Mortegro 曾是當地的死靈法師。他專精於和死者交談，而不是喚醒他們…」")
                add_dialogue("「或者至少直到他失蹤之前，我們都是這麼認為的。也許我們這段時間一直都在包庇另一個 Vasculio 。」")
                remove_answer("Mortegro")
            elseif answer == "Vasculio" then
                add_dialogue("「不要再大聲說出他的名字了！我不是迷信，請注意…但有些人說，呼喚一個靈體的名字三次就會將其召喚出來。如果你不介意的話，我寧願不去證實這一點。」")
                add_dialogue("「那個沒有名字的人是一位為了力量不擇手段的法師。當他無法透過正常手段獲得足夠的力量時…他轉而使用卑劣的手段來獲取更多。」")
                add_dialogue("「雖然他因為自己的罪行被處死了，但他掙脫了墳墓的束縛…發誓要對我們所有人復仇。這就是為什麼議會至今仍在嚴密監控所有的研究。」")
                remove_answer("Vasculio")
            elseif answer == "失蹤" then
                add_dialogue("「不見了！一眨眼的功夫！沒有給任何人留下隻字片語…」")
                add_dialogue("「我可以告訴你， Gustacio 非常生氣。 Mortegro 當時正在協助他進行一項實驗，而 Gustacio 無法獨自完成他的工作。」")
                remove_answer("失蹤")
            elseif answer == "實驗" then
                add_dialogue("「我相信那個實驗與傳送風暴有關。不過，你必須去問 Gustacio 才能獲得更多資訊。」")
                remove_answer("實驗")
            else
                break
            end
        end
        end_conversation()
    end
end
