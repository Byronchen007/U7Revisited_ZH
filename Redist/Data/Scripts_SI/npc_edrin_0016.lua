--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=16, Edrin)
function npc_edrin_0016(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(16)
        start_conversation()
        add_dialogue("「我是個人！我是個人！我無法告訴你當一隻鳥有多麼悲慘。」")
        add_dialogue("「我永遠欠你這份恩情，")
        add_dialogue("。老 Edrin 能為你提供什麼幫助嗎？」")
        add_answer({"名字", "幫助", "鳥", "夢", "羊群", "船班", "依然沒有", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "名字" then
                add_dialogue("「我的名字是 Edrin 。」")
                remove_answer("名字")
            elseif answer == "幫助" then
                add_dialogue("「嗯，")
                add_dialogue("，這是我能為讓我變回人類的")
                add_dialogue("所做的最起碼的事。我只希望你永遠不會經歷當一隻鳥的痛苦！」")
                remove_answer("幫助")
            elseif answer == "鳥" then
                add_dialogue("「太可怕了，")
                add_dialogue("！嗯，我應該說，飛行其實相當令人興奮，但我永遠無法習慣吃蟲子。如果不是因為我的夢，我肯定會失去理智！但現在，多虧了你，我只想回到我的羊群身邊。")
                remove_answer("鳥")
            elseif answer == "夢" then
                add_dialogue("「那是我經歷過最不尋常的事。嗯，除了變成鳥之外。當我作夢時，我會看到這位少女——像夏日一樣美麗。她自稱 Siranush 。通常我只能從遠處看著她，在泉水中沐浴或在陽光下取暖。而有些時候，我們會在一起，游泳、園藝、散步…」")
                add_dialogue("「哦，請原諒，")
                add_dialogue("，我一時忘我了。」")
                add_dialogue("「是的，是的，")
                remove_answer("夢")
            elseif answer == "羊群" then
                add_dialogue("「沒錯，")
                add_dialogue("。我是個牧羊人，照顧羊群的。我從未體驗過另一種生活。嗯，當然，除了我當鳥的時候！但是，就像我自己的羊在野外走失一樣，我渴望找到一條回家的路。」")
                remove_answer("羊群")
            elseif answer == "船班" then
                add_dialogue("「當然，是的。找到我兄弟後，如果可能的話，我們會回家。搭船旅行會更安全。」")
                remove_answer("船班")
            elseif answer == "依然沒有" then
                add_dialogue("「是的。我兄弟說有人告訴我們這裡可以找到安全的船班。但我們只看到 Hawk 船長。」")
                remove_answer("依然沒有")
            else
                break
            end
        end
        end_conversation()
    end
end
