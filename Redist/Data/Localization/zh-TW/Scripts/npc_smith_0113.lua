--- Best guess: Handles dialogue with Smith, a talking horse in Yew, who humorously discusses his lack of a job, interior decorating skills, and provides a cryptic clue about gargoyles and Rasputin in exchange for being left alone.
function npc_smith_0113(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(113)
        var_0000 = get_player_name()
        var_0001 = npc_id_in_party(1) --- Guess: Checks player status
        var_0002 = false
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(331) then
            add_dialogue("你看到一匹馬。「不然你以為會看到什麼？」")
            set_flag(331, true)
        else
            add_dialogue("「現在又怎麼了， " .. var_0000 .. "？」 Smith 問道。")
        end
        while true do
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「沒錯，我是有個名字。」")
                remove_answer("姓名")
                if var_0001 then
                    second_speaker(1, 0, "「無禮之徒！別人問你大名時，應當有禮貌地如實稟報！聖者方才問的是『你的』名字。」")
                    add_dialogue("「我的名字？你想怎麼叫我都行，但我只認 Smith 這個名字。」")
                    add_answer("Smith")
                else
                    add_answer("你的名字")
                end
            elseif var_0003 == "你的名字" then
                add_dialogue("「我的名字？你想怎麼叫我都行，但我只認 Smith 這個名字。」")
                add_answer("Smith")
                remove_answer("你的名字")
            elseif var_0003 == "職業" then
                add_dialogue("「職業？『職業』？我是匹馬，能有什麼職業？」牠望向遠方。「我已經能想像那個畫面了：Smith——非凡烘焙大師。」")
                add_dialogue("「話說回來，我現在在室內裝潢這方面可是越來越拿手了。瞧瞧我怎麼佈置我的住處？你很喜歡吧，對不對？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「很好，那我就准許你繼續跟我說話吧！我的客廳和臥室，你比較喜歡哪一間？」")
                    save_answers()
                    add_answer({"臥室", "客廳"})
                else
                    add_dialogue("「真巧，我對你也有同樣的感覺！」")
                    abort()
                end
            elseif var_0003 == "臥室" or var_0003 == "客廳" then
                add_dialogue("「你的品味向來都很糟糕！」")
                remove_answer({"臥室", "客廳"})
                restore_answers()
            elseif var_0003 == "Smith" then
                if not var_0002 then
                    var_0004 = "還是想要"
                else
                    var_0004 = "想要"
                end
                add_dialogue("「沒錯，我就是叫你這麼稱呼我的。喔，我懂了！你 " .. var_0004 .. " 從我這兒得到點什麼，對吧？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「我就知道。你向來就是這麼自私。說吧，你要什麼？讓我想想……金錢？忠告？幸福？不對，你平常總是想要某種線索，對吧。當然，過去這 200 年來你說不定也變得無私了呢……」")
                    add_dialogue("「我知道了！你想拯救不列顛尼亞！」")
                    add_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
                else
                    add_dialogue("「那你還跟我廢話什麼？」")
                    abort()
                end
                remove_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
            elseif var_0003 == "金錢" then
                add_dialogue("「向一匹馬要錢？少來了！說得好像我有錢能給你似的。」")
                remove_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
            elseif var_0003 == "忠告" then
                add_dialogue("「別跟馬說話！」")
                abort()
            elseif var_0003 == "幸福" then
                add_dialogue("「誰不想要呢？」")
                remove_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
            elseif var_0003 == "拯救不列顛尼亞" then
                add_dialogue("「你該不會真指望我相信這種鬼話吧？你來這趟分明就是為了錢。」")
                remove_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
            elseif var_0003 == "線索" then
                add_dialogue("「這下終於切入正題了。好吧，我可以給你一個線索，但我能得到什麼好處？讓我猜猜。金錢？愛情？不，以我對你的了解，大概什麼都沒有。但願走運一點的話，你會趕緊滾蛋別再煩我。」")
                remove_answer({"拯救不列顛尼亞", "幸福", "線索", "忠告", "金錢"})
                add_answer({"不會把你做成膠水", "再看看", "愛情", "金錢"})
            elseif var_0003 == "再看看" then
                add_dialogue("「那玩意兒我早就有了！」")
                abort()
            elseif var_0003 == "金錢" then
                add_dialogue("「好喔！講得好像我用得著一樣！」")
                abort()
            elseif var_0003 == "愛情" then
                add_dialogue("「抱歉，我對那沒興趣。」")
                abort()
            elseif var_0003 == "不會把你做成膠水" then
                add_dialogue("「居然威脅我，哼？那你希望我怎麼回應？畢恭畢敬地張開四蹄歡迎你嗎？」")
                add_dialogue("「這樣吧：你滾遠點別再煩我，我就告訴你一個線索。公不公平？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「這才像話嘛！一言為定，聽好了。」牠環顧四周，確定沒別人在偷聽。「石像鬼，」牠停頓了一下，「並不是邪惡的。」")
                    add_dialogue("「還有 Rasputin 是個壞心的火星人。好了，就這樣！快滾！」")
                    abort()
                else
                    add_dialogue("「行啊，反正我本來也不想跟你說話！」")
                    abort()
                end
                remove_answer("不會把你做成膠水")
            elseif var_0003 == "告辭" then
                add_dialogue("「那再好不過，反正我也嫌你煩了。」")
                if var_0001 then
                    second_speaker(1, 0, "「豈有此理，Smith，你竟敢用這種態度對聖者說話！」")
                    add_dialogue("「那你又是哪位？我的主人嗎？」")
                    second_speaker(1, 0, "「哎呀，說起來其實……」")
                    add_dialogue("「行啦，隨便你。」")
                    add_dialogue("*")
                    abort()
                end
                break
            end
        end
    elseif eventid == 0 then
        abort()
    end
end