--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=50, Joth)
function npc_joth_0050(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(50)
        start_conversation()
        add_dialogue("「歡迎來到幼鹿城( Fawn )。我是大船長 Joth。你可以叫我 Joth。」 「見到長槍兵( Pikeman )總是件令人高興的事。」")
        add_dialogue("「我不記得在這裡見過你…我是大船長 Joth。你可以叫我 Joth。」 「歡迎來到幼鹿城( Fawn )，")
        add_dialogue("「很高興再次見到你。」")
        add_answer({"風暴", "擱淺", "Seth", "大自然本身", "大船長議會", "Yelinda 夫人", "Garth", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "風暴" then
                add_dialogue("「是一場風暴讓我的船擱淺，並奪走了我的航海生涯！這些惡魔般的風暴將成為我們所有人的終結，這真是再合適不過了。」 「它們奪走了我所有的老朋友——把他們直接從水面上捲走，或是淹沒在深淵裡。我從沒想過自己會活著看到幼鹿城( Fawn )的艦隊沒落的這一天。」")
                remove_answer("風暴")
            elseif answer == "擱淺" then
                add_dialogue("「那是幾年前的事了，但我的身體記得就像昨天發生的一樣。當我的船被拋上淺灘時，我被纏在了一堆索具裡。」")
                add_dialogue("「治療師 Seth 把我包紮得很好，但我的航海日子也就此結束了。」")
                add_dialogue("「從那之後我的生活就不一樣了。我真的很想念大海！」")
                add_dialogue("「我做夢也沒想到，像我這樣一個粗魯的老水手會在大船長議會上度過餘生。」")
                remove_answer("擱淺")
            elseif answer == "Seth" then
                add_dialogue("「Seth 也走了。只是哥布林抓住了他。把他放進了他們那口大燉鍋裡，他們就這麼幹了。」 「我問你，這個世界到底怎麼了？如果不是那些邪惡的怪物，那就是大自然本身轉而與我們作對。」")
                remove_answer("Seth")
            elseif answer == "大自然本身" then
                add_dialogue("「很明顯你不是水手…雨是大自然的眼淚。而風，那是大自然的呼吸。每當有猛烈的風暴，那就是大自然的憤怒。」 「我敢打賭她現在一定非常生氣。」")
                remove_answer("大自然本身")
            elseif answer == "大船長議會" then
                add_dialogue("「是的。大船長( Great Captains )們在貿易和艦隊運作方面向 Yelinda 夫人提供建議。有些人覺得女人對這些事情沒有興趣。」 「大船長( Great Captains )就是我、Garth 和 Voldin。」")
                remove_answer("大船長議會")
            elseif answer == "Yelinda 夫人" then
                add_dialogue("「她是幼鹿城( Fawn )的統治者。是 Yelinda 夫人負責接見和歡迎所有想和幼鹿城( Fawn )做生意的人。而且 Yelinda 夫人是頒布官方政令和法律等等的人。當然，這是在她與我們商議之後。哈。」")
                remove_answer("Yelinda 夫人")
            elseif answer == "Garth" then
                add_dialogue("「Garth 不過是個對女人充滿熱情的毛頭小子。就我所知，他從沒出過海。這算什麼大船長。」 「但他的家族有錢，而且有很多做生意的頭腦。我想，作為一個議會成員，他還算可以。他們大可以把可憐的醉漢 Olon 放在那個位子上。哈。」")
                remove_answer("Garth")
            else
                break
            end
        end
        end_conversation()
    end
end
