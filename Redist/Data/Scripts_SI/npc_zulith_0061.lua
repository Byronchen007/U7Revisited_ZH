--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=61, Zulith)
function npc_zulith_0061(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(61)
        start_conversation()
        add_dialogue("「我知道你是什麼樣的人，陌生人！而且我會在審判中作證。」")
        add_dialogue("「啊，蒙利多城的一位女長槍兵( Pikemen )。我是 Zulith ，幼鹿城( Fawn )的總理( Chancellor )。為你服務是我的榮幸與職責。」")
        add_dialogue("「很高興見到一位著名的蒙利多城騎士！我是 Zulith ，幼鹿城的總理。我能如何協助你，")
        add_answer({"你在跟蹤我嗎？", "風暴", "換個話題", "大船長", "職責", "Voldin", "歷史", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "你在跟蹤我嗎？" then
                add_dialogue("「我是個大忙人，")
                add_dialogue("。如果你的事剛好跟我的路徑一樣，那算我的錯嗎？」")
                add_dialogue("「再說，你做了什麼虧心事，讓你擔心我可能會跟蹤你？」")
                remove_answer("你在跟蹤我嗎？")
            elseif answer == "風暴" then
                add_dialogue("「相當具有破壞性…它們已經讓我們的捕魚船隊全毀了。」")
                add_dialogue("「要是這些可怕的風暴能結束就好了！」")
                add_dialogue("「Garth 大船長( Great Captain Garth )已經制定了重建船隻的計畫。但在這些風暴平息之前是不安全的。」")
                add_dialogue("「Joth 大船長負責尋找維持城市運作的方法，直到這種異常天氣放晴為止。」")
                remove_answer("風暴")
            elseif answer == "換個話題" then
                add_dialogue("「當然。你想知道什麼？」")
                remove_answer("換個話題")
            elseif answer == "大船長" then
                add_dialogue("「大船長們是幼鹿城統治者 Yelinda 夫人的顧問。他們有三位：Garth、Joth 和 Voldin。」")
                remove_answer("大船長")
            elseif answer == "職責" then
                add_dialogue("「監督艦隊和所有貿易事務是他們的榮幸。」")
                add_dialogue("「他們都是因為專業知識而受命於該職位的海員。」")
                remove_answer("職責")
            elseif answer == "Voldin" then
                add_dialogue("「Voldin 曾經為幼鹿城服役過。他被其他船長一致提名為議會成員。」")
                add_dialogue("「Voldin 與護衛隊長( Captain of the Guard )合作以確保幼鹿城的安全。他是議會中的資深成員。」")
                remove_answer("Voldin")
            elseif answer == "歷史" then
                add_dialogue("「Voldin 年輕時曾作為城市護衛隊的一員為幼鹿城服役。在成為議會成員之前，他是一位捕魚船長。」")
                remove_answer("歷史")
            else
                break
            end
        end
        end_conversation()
    end
end
