--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=49, Garth)
function npc_garth_0049(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(49)
        start_conversation()
        add_dialogue("「哎呀，你是那被指控的褻瀆者的心腹！我不能讓人看見我和你說話…」")
        add_dialogue("「啊，一位甜美的救星！再沒有哪個戰士擁有比這更美麗的面容了。」")
        add_dialogue("「歡迎來到幼鹿城( Fawn )，親愛的")
        add_answer({"風暴", "生計", "Yelinda 夫人", "Zulith", "Joth", "受傷", "燈塔", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "風暴" then
                add_dialogue("「毫無疑問，這些風暴是不尋常的。如果它們不快點平息，幼鹿城( Fawn )就會滅亡！」 「我們的生計已經被奪走了。」 「女人們為失去那些曾航行在我們艦隊上的人而哭泣。我們根本不知道他們發生了什麼事。」")
                remove_answer("風暴")
            elseif answer == "生計" then
                add_dialogue("「如你所見，幼鹿城( Fawn )是建在水上的。我們…或者說曾經…是以捕魚為生。」")
                add_dialogue("「我們就是這樣養活我們的人民，以及和其他城鎮進行貿易的。」")
                add_dialogue("「但我們是堅韌的一群。」 「我們將挺過這些惡劣的風暴，並重建被摧毀的一切。」")
                add_dialogue("「也許我會再次和 Yelinda 夫人談談。如果要拯救這座城鎮，她肯定需要我的建議…」")
                remove_answer("生計")
            elseif answer == "Yelinda 夫人" then
                add_dialogue("「Yelinda 夫人統治著幼鹿城( Fawn )，由 Joth、Voldin 和我輔佐。」 「許多人說她是城裡最美麗的女人。」 「其他人，像 Zulith，則說 Kylista 更美麗。」")
                add_dialogue("「但在我看到妳之後，我覺得他們都錯了。」 「妳是我見過最奇妙的美人。」")
                add_dialogue("「Yelinda 夫人至少名義上是幼鹿城( Fawn )的統治者。」 「Zulith 跑腿替她辦事，讓她覺得自己很重要。」 「但事實上，幼鹿城( Fawn )真正的權力掌握在 Joth、Voldin 和 Kylista 手中。」")
                remove_answer("Yelinda 夫人")
            elseif answer == "Zulith" then
                add_dialogue("「他是大船長們和 Yelinda 夫人之間的信差。」 「如果你足夠奉承他，他接受命令倒是挺爽快的。」 「但如果你看不起他，那就當心點！」 「他可是能同時向 Yelinda 和 Kylista 吹耳邊風的。」")
                remove_answer("Zulith")
            elseif answer == "Joth" then
                add_dialogue("「Joth 在受傷前是個優秀的水手。但他對陸地上的政治沒什麼用處。」 「他盡力代表艦隊的利益。但很明顯，他的心仍在海上。」")
                add_dialogue("「如果沒有他在議會上的支持，我就無法對抗 Voldin，只能屈服於他的資歷。」 「如果 Joth 能認清現實，幼鹿城( Fawn )的情況會好得多。」")
                remove_answer("Joth")
            elseif answer == "受傷" then
                add_dialogue("「在其中一場反常的風暴來襲之前，城鎮附近有一座漂亮的燈塔，可以在夜間引導艦隊回家。」 「在一次非常猛烈的風暴中，燈塔熄滅了，水手們看不見返回碼頭的路。」")
                add_dialogue("「Joth 下令他的船停在淺灘附近，並點燃船帆，讓艦隊其他船只能找到回來的路。」 「那天晚上所有的船都安全停靠了，除了他的船。」")
                add_dialogue("「一陣反常的風將他的船吹擱淺了，他被困在索具裡。」")
                add_dialogue("「治療師說他的背永遠無法恢復了。他再也不能出海了。」")
                remove_answer("受傷")
            elseif answer == "燈塔" then
                add_dialogue("「當風暴把我們的燈塔換成一座鬧鬼的建築時，水手們的心似乎都死了。」 「他們認為這是不祥之兆…」 「他們說對了。」")
                remove_answer("燈塔")
            else
                break
            end
        end
        end_conversation()
    end
end
