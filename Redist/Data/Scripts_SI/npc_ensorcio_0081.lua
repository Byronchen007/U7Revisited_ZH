--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=81, Ensorcio)
function npc_ensorcio_0081(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(81)
        start_conversation()
        add_dialogue("「你看到了嗎，")
        add_dialogue("？我告訴過你，我會教導他們不要輕視 Ensorcio！我告訴過你，總有一天他們會歡迎我回來…求我回去！」")
        add_dialogue("「哼，這不是又來了一個小暴君嘛！」")
        add_answer({"給他們個教訓", "歡迎", "暴君", "Argus", "Wilfred", "貢品", "Hawk", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "給他們個教訓" then
                add_dialogue("「無序災厄 Shamino( Shamino the Anarch )宣稱我是最優秀的法師！終於有人看到了我的才華，並讓全世界都看到了…我再也不是被排斥的 Ensorcio，再也不是被流放的 Ensorcio 了！現在我是首屈一指的法師！」")
                remove_answer("給他們個教訓")
            elseif answer == "歡迎" then
                add_dialogue("「Filbercio 不公不義的統治已經結束了！」")
                add_dialogue("「無序災厄 Shamino，你那出色的同伴，已經剝奪了他的權力，而我受到了張開雙臂的歡迎！」")
                add_dialogue("「哦，多麼令人喜悅！能回到月影城( Moonshade )，自由地隨心所欲進行實驗！」")
                remove_answer("歡迎")
            elseif answer == "暴君" then
                add_dialogue("「沒錯，暴君！就算當著 Argus 的面我也敢這麼說，那又怎樣！」")
                add_dialogue("「你們長槍兵把『勇敢』寫在臉上讓所有人看，然後就期望全世界都臣服在你們腳下！你像個國王一樣索取貢品，但你只配得到鄙視！」")
                add_dialogue("「你說話的對象可不是普通的長槍兵！」 「這位可是聖者！」")
                add_dialogue("「你不能單憑這個印記來評斷聖者！」")
                remove_answer("暴君")
            elseif answer == "Argus" then
                add_dialogue("「儘管他是 Devra 的兒子，但他骨子裡還是條狗！」")
                add_dialogue("「我承認，當 Devra 召喚他時他回家了，不像 Wilfred 。但這兩人骨子裡都是同一塊料…都是自負、浮誇的愛吹牛的人！」")
                remove_answer("Argus")
            elseif answer == "Wilfred" then
                add_dialogue("「Wilfred 是 Devra 最小的狗崽子。我敢打賭，你再也找不到比他更能體現我所說的那種態度的例子了。」")
                add_dialogue("「他還真有資格談論別人的態度…」")
                add_dialogue("「Wilfred 離家出走，是為了向世人證明他比他哥哥更好…你絕對找不到比他更稱職的惡霸、流氓和殺人犯了！」")
                remove_answer("Wilfred")
            elseif answer == "貢品" then
                add_dialogue("「或者我也許該說『捐款』！」")
                add_dialogue("「連最貧窮的農民使用所有島嶼上唯一安全的一條路，都要收取毀滅性的費用，這算什麼榮譽？保護弱者、幫助窮人，也不過如此！」")
                remove_answer("貢品")
            elseif answer == "Hawk" then
                add_dialogue("「Hawk 是 Arabella 號的船長。」")
                add_dialogue("「恐怕 Flindo 在聽到這位好船長無意在這些該死的風暴中冒著生命危險或賠上船隻，把這位正直的商人帶回月影城( Moonshade )時，感到有點苦惱。所以他買通了長槍兵的武力來『說服』 Hawk 留在這裡會有害健康…」")
                remove_answer("Hawk")
            else
                break
            end
        end
        end_conversation()
    end
end
