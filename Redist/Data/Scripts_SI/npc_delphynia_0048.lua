--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=48, Delphynia)
function npc_delphynia_0048(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(48)
        start_conversation()
        add_dialogue("「離開！我不想讓人看見我和你在一起！你與罪犯和褻瀆者為伍。」")
        add_dialogue("「我是黛爾菲妮亞( Delphynia )，園藝師兼治療師。說明來意，否則請離開。我不與蠢蛋和無賴打交道。」")
        add_dialogue("「我是黛爾菲妮亞( Delphynia )，園藝師兼治療師。歡迎，高貴的長槍兵( Pikeman )。你的到來讓我感到榮幸。」")
        add_answer({"哥布林", "治療師", "Seth", "Jorvin", "Pomdirgun", "風暴", "先兆", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "哥布林" then
                add_dialogue("「我再也不想聽到那些可怕的生物了！就是因為他們，我現在成了幼鹿城( Fawn )的治療師，儘管我並沒有受過正規的訓練。」 「Pomdirgun 的陰影已經籠罩了整片大地！」")
                remove_answer("哥布林")
            elseif answer == "治療師" then
                add_dialogue("「我本職是園藝師。我對藥草的一點認識讓我承擔了一份我並不想要的責任。我詛咒 Seth 拒絕守衛護送他去採藥的那一天！」")
                add_dialogue("「你需要治療嗎？」")
                add_dialogue("「我很遺憾這樣說，但我鬆了一口氣！」")
                remove_answer("治療師")
            elseif answer == "Seth" then
                add_dialogue("「Seth 比天際還要年長兩歲，而且固執己見，這是肯定的。但他是個出色的治療師。他拒絕讓守衛護送他去採藥。他告訴 Jorvin 那是因為守衛踩壞了他想採的植物。」")
                add_dialogue("「但我認為他只是想暫時逃離，獨處一段時間。你根本不知道，當你必須隨叫隨到，應付每個有些想象中的病痛的人時，你能有多少閒暇時間！」")
                remove_answer("Seth")
            elseif answer == "Jorvin" then
                add_dialogue("「Jorvin 是護衛隊長。就是他，在那個老人天黑後仍未返回城裡時，在黃昏時分出去尋找 Seth 的。」 「Jorvin 發現了哥布林帶走 Seth 的跡象，並率人追擊。但已經太晚了。等守衛追上那些惡臭的怪物時，Seth 已經成了他們下一頓飯的食材！」")
                remove_answer("Jorvin")
            elseif answer == "Pomdirgun" then
                add_dialogue("「啊啊啊！那個名字就能讓我脊背發涼！Pomdirgun 已經將所有哥布林鍛造成他的武器。他絕不會停止，直到將我們全部趕出這片土地…或者將我們全部吃光為止。」 「他是一個被召喚的惡魔，要來摧毀我們的美！！」")
                remove_answer("Pomdirgun")
            elseif answer == "風暴" then
                add_dialogue("「我唯一的希望是，現在 Kylista 和 Voldin 的陰謀已被揭露，籠罩在這片土地上的詛咒也許能夠被解除。」")
                add_dialogue("「一個建立在純粹美( Pure Beauty )理念上的城市，難道能永遠受到詛咒嗎？我希望不會…」")
                add_dialogue("「這片大地上發生了多麼骯髒的事！我接待了一個預示幼鹿城( Fawn )厄運的先兆，這玷污了我的『美』！就連蒼天都在怒吼，要燒盡我心中藏匿的醜陋真相！」")
                remove_answer("風暴")
            elseif answer == "先兆" then
                add_dialogue("「當那些水手——那些假先知——第一次登上我們的海岸時，他們之中有兩人前來找我。其中一個是某種法師，前來尋找我培植的藥草。」")
                add_dialogue("「另一個…正如你所知道的，是 Ruggs。」")
                add_dialogue("「另一個…他是個小偷，長著一張無人能愛的臉。他偷走了我的心！」")
                remove_answer("先兆")
            else
                break
            end
        end
        end_conversation()
    end
end
