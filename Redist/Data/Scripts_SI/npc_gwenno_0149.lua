--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=149, Gwenno)
function npc_gwenno_0149(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(149)
        start_conversation()
        add_dialogue("「 Iolo ！我親愛的 Iolo ！」")
        add_dialogue("「喔，我一直很怕我再也見不到你了！」")
        add_dialogue("「我可愛的 Gwenno ！」")
        add_answer({"加入", "離隊", "巴特林的行為", "災厄", "關起它們", "月影城", "秘密", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "加入" then
                add_dialogue("「如果你覺得我能幫上忙的話…」")
                add_dialogue("「我不覺得你會需要我，聖者。看看你那些優秀的同伴們！」")
                add_dialogue("「所以，我還是留在這裡吧。畢竟，一個老太婆能為你做什麼呢？」")
                add_dialogue("「但我必須留在這裡研究！我必須幫你找到恢復我親愛的 Iolo 的方法！」")
                remove_answer("加入")
            elseif answer == "離隊" then
                add_dialogue("「我明白，")
                remove_answer("離隊")
            elseif answer == "巴特林的行為" then
                add_dialogue("「在巴特林介入之前，這片土地沒有平衡，但徹底的混沌是被控制住的…直到他釋放了災厄( Banes )。」")
                add_dialogue("「除非恢復平衡，否則這片土地將會毀滅…並且把每一個與之接觸的世界也一起帶入遺忘的塵埃中。」")
                remove_answer("巴特林的行為")
            elseif answer == "災厄" then
                add_dialogue("「災厄( Banes )是混沌的碎片力量。」")
                add_dialogue("「你必須把它們重新關起來，就像巴特林來之前那樣。這充其量只是個治標不治本的方法。」")
                add_dialogue("「也許我可以查閱修道士島( Monk Isle )這裡的資料，找到一個完全消除這片土地威脅的方法。」")
                remove_answer("災厄")
            elseif answer == "關起它們" then
                add_dialogue("「你應該去月影城。」")
                add_dialogue("「如果你能查出是誰給了巴特林囚禁靈魂的秘密，我會試著找出什麼能讓它們承受我們想要封印的力量。」")
                remove_answer("關起它們")
            elseif answer == "月影城" then
                add_dialogue("「我不認為在不列顛尼亞( Britannia )可以囚禁靈魂。因此，這個法術一定是來自這片土地。」")
                add_dialogue("「而在這片土地上，除了月影城( Moonshade )，你還能在哪裡找到法術？但他們是一群口風很緊的人——祝你好運。」")
                remove_answer("月影城")
            elseif answer == "秘密" then
                add_dialogue("「雖然我在月影城待了不少時間，但我沒聽說過這樣的法術。」")
                add_dialogue("「既然法師們基本上都很虛榮，那這意味著這個法術是個秘密…或者至少不是常識。」")
                remove_answer("秘密")
            else
                break
            end
        end
        end_conversation()
    end
end
