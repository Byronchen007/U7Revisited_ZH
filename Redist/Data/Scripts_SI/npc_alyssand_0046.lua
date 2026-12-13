--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=46, Alyssand)
function npc_alyssand_0046(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(46)
        start_conversation()
        add_dialogue("，我已經發現你的同伴")
        add_dialogue("被關在哪裡了。他就在神殿正下方，一個上鎖的牢房裡。」")
        add_dialogue("「神殿守衛中有一個人同情我們的大業( Cause )。他給了我這把鑰匙，這會帶你進入神殿隱藏的區域。」")
        add_answer({"補給品", "風暴", "幼鹿城", "美", "愛", "船隊", "哥布林", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "補給品" then
                add_dialogue("「當父親…不舒服時，我會在店裡幫忙。你想買什麼？」")
                add_dialogue("「如果你在我父親的店舖營業時過來，我很樂意賣給你。」")
                remove_answer("補給品")
            elseif answer == "風暴" then
                add_dialogue("「風暴對我們並不友善，")
                add_dialogue("。如果沒有了船隊，幼鹿城( Fawn )不可能撐太久的。」")
                remove_answer("風暴")
            elseif answer == "幼鹿城" then
                add_dialogue("「幼鹿城( Fawn )，美麗之城。幼鹿城，一個在虛榮和追求權力的過程中失去愛( Love )的城市。」")
                add_dialogue("「但幼鹿城( Fawn )現在有了新的希望，因為 Yelinda 夫人( Lady Yelinda )現在親自統治了。這是『美』與愛( Love )的新黎明。」")
                add_dialogue("「『美』滋養感官，")
                add_dialogue("。但愛( Love )滋養靈魂。幼鹿城( Fawn )的靈魂早已枯萎了…」")
                remove_answer("幼鹿城")
            elseif answer == "美" then
                add_dialogue("「你朋友的審判所帶來的後果影響深遠。我想幼鹿城( Fawn )的人民再次將『美』視為她能帶來的神聖光芒。」")
                add_dialogue("「幼鹿城( Fawn )的人民滿足於讓世界末日來臨…只要這不破壞他們欣賞餘燼的美麗景象！」")
                remove_answer("美")
            elseif answer == "愛" then
                add_dialogue("「愛( Love )與『美』曾經被視為同一個實體的兩個面向。有愛的人就是美的。培育真理之美的人就會被愛。」")
                add_dialogue("「在 Yelinda 夫人( Lady Yelinda )的幫助下，這些觀念將會在幼鹿城( Fawn )恢復。這真是個光榮的時代…」")
                add_dialogue("「現在這兩者已經分離，幼鹿城( Fawn )除了自己之外誰也不關心。」")
                remove_answer("愛")
            elseif answer == "船隊" then
                add_dialogue("「風暴一艘接一艘地奪走了我們的船隻。」")
                add_dialogue("「有些船甚至在我們的注視下被捲走。有些船離開港口後就再也沒有回來。對於那些失去親人的人來說，『美』只是一種冰冷的安慰。」")
                add_dialogue("「你沒有見過風暴襲來時，東西就在你眼前消失的景象吧？」")
                add_dialogue("「那你該慶幸，")
                remove_answer("船隊")
            elseif answer == "哥布林" then
                add_dialogue("「最近哥布林變得越來越大膽。他們經常跑來撞擊我們的城門。謝天謝地，我們到目前為止都還守得住。」")
                add_dialogue("「謝天謝地，Leon 和他的追隨者們再次獲准進入這座城市。我現在不用為他們的安全擔心了。」")
                add_dialogue("「他們的攻擊讓我對 Leon 和他同伴的安全感到恐懼。Yelinda 夫人禁止他們進入城市，即使留在城外必死無疑。」")
                remove_answer("哥布林")
            else
                break
            end
        end
        end_conversation()
    end
end
