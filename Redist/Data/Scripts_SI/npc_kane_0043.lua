--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=43, Kane)
function npc_kane_0043(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(43)
        start_conversation()
        add_dialogue("「我沒有惹上麻煩吧？」 「我什麼都沒做！」")
        add_dialogue("「俺叫 Kane。俺是個牧羊人…」")
        add_dialogue("「Edrin 回來了，")
        add_answer({"航程", "Devra", "Hawk", "長槍兵", "Argus", "Flindo", "風暴", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "航程" then
                add_dialogue("「現在我們到了月影城( Moonshade )，看起來似乎找不到去別處的船了。連 Hawk 船長都不敢再去冒險穿過那些傳送風暴了。」")
                add_dialogue("「Devra 夫人告訴俺，俺可以花錢搭 Hawk 船長的船去月影城( Moonshade )。」 「可是當船長來到碼頭時，他發誓他絕對不會再出海碰上這些風暴了。」 「說實話，俺也不怪他，")
                add_dialogue("。」 「可是俺真的很希望能有辦法跟那裡的法師說上話。」")
                remove_answer("航程")
            elseif answer == "Devra" then
                add_dialogue("「真希望 Edrin 和俺能回到 Devra 夫人那裡。她對俺很好，還說俺可以回睡牛客棧給她當幫手。俺滿樂意的。」")
                add_dialogue("「哦，她是個好人，")
                add_dialogue("！」 「俺剛來的時候，Devra 夫人還幫俺數了錢。」")
                add_dialogue("「她把一部分錢裝在一個小袋子裡，告訴俺要把這袋錢交給 Hawk 船長買船票。」 「等她數完剩下的錢，俺根本沒錢在這裡住到船長覺得可以安全出航的時候。」 「不過她說，如果俺幫忙砍柴做點雜事，就可以像個僕人一樣留下來。」 「她真是太好心了。」")
                remove_answer("Devra")
            elseif answer == "Hawk" then
                add_dialogue("「經歷了那次可怕的航行後，Hawk 發誓要把月影城( Moonshade )的酒全喝光。俺猜你只要找烈酒多的地方就能找到他。」")
                add_dialogue("「Hawk 船長開的船叫 Arabella，就是停在外面碼頭那艘。」 「他本來住在這兒，直到他跟人打架被長槍兵帶走…」")
                add_dialogue("「你不是來抓俺的吧？」 「俺沒打架，真的。Hawk 船長和 Flindo 老爺開始大吵的時候，俺躲在桌子底下來著。」")
                add_dialogue("「俺沒打架，真的。Hawk 船長和 Flindo 老爺開始大吵的時候，俺躲在桌子底下來著。」 「希望他們沒覺得俺做了什麼…」")
                remove_answer("Hawk")
            elseif answer == "長槍兵" then
                add_dialogue("「請恕俺冒昧，")
                add_dialogue("。」 「俺沒有不敬的意思…」")
                add_dialogue("「Flindo 老爺帶著幾個長槍兵進來，對 Hawk 船長說了些俺沒聽清的話。」 「然後他們兩個就開始大吼，接著，嗯，就有人動手了…」 「俺躲在桌子底下，沒看到是誰。」")
                add_dialogue("「有人狠狠揍了 Hawk 船長一拳，然後長槍兵就把他拖走了。」 「Argus 老爺大喊叫他們放開他，但，請原諒俺這麼說，他們叫他管好自己的客棧就行，別管閒事。」 「Argus 老爺氣壞了，本想追出去。但 Devra 夫人攔住了他。」 「他說了些俺以前從沒聽過的髒話…」")
                remove_answer("長槍兵")
            elseif answer == "Argus" then
                add_dialogue("「他不是又高又壯嗎？俺敢打賭他的力氣比俺哥哥還大。」 「而 Edrin 自己一個人就能舉起兩隻成年的母羊！」")
                add_dialogue("「俺看得出 Argus 老爺是…或曾經是…一名長槍兵。」 「他臉上有那些印記。」 「但俺不明白為什麼那些傢伙那樣對待他。」 「也許是因為他在他母親面前那樣說話，惹惱了他們…」")
                remove_answer("Argus")
            elseif answer == "Flindo" then
                add_dialogue("「一開始這個 Flindo 不滿我們不開船去月影城( Moonshade )，現在他不滿我們不開船回去！俺受夠了他和他那副貪財的嘴臉了。我們換個話題吧。」")
                add_dialogue("「Flindo 老爺好像是個商人什麼的，俺想。」 「他人不怎麼好。」")
                add_dialogue("「他整天就只會抱怨 Hawk 船長不肯開船去月影城( Moonshade )。」 「他說 Hawk 船長只是想多要點錢…但船長拒絕了他所有加錢的提議。」")
                add_dialogue("「俺覺得船長只是不想讓我們大家陷入危險罷了。」 「而且當長槍兵把 Hawk 船長帶走的時候，Flindo 老爺似乎也沒多高興。」")
                remove_answer("Flindo")
            elseif answer == "風暴" then
                add_dialogue("「這些風暴能做到的事真奇怪，")
                add_dialogue("。想想看，它們居然能把俺自己的哥哥變成一隻鳥——真是太不可思議了！」")
                add_dialogue("「俺很高興 Edrin 回來了。」")
                add_dialogue("「Edrin 失蹤的那場風暴把俺嚇壞了。但跟坐 Hawk 的船渡海相比，那根本不算什麼。」")
                remove_answer("風暴")
            else
                break
            end
        end
        end_conversation()
    end
end
