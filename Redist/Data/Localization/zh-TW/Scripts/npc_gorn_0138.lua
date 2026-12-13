--- Best guess: Manages Gorn's dialogue, a warrior from Balema in a cave searching for Brom, guided by a voice in his head, with flag-based interactions involving Iriale and Fellowship-like philosophy, potentially ending in distrust.
function npc_gorn_0138(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(138)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    var_0002 = npc_id_in_party(1)
    var_0003 = npc_id_in_party(3)
    var_0004 = npc_id_in_party(4)
    var_0005 = is_player_wearing_fellowship_medallion()
    if not get_flag(715) then
        add_answer("Iriale")
    end
    if not get_flag(699) then
        add_dialogue("你看見一張熟悉的面孔——一位蓄著鬍鬚、神情嚴肅的戰士，正是你過去幾次踏上不列顛尼亞旅途時曾遇見過的人物。")
        set_flag(699, true)
    else
        add_dialogue("「哈，聖者！」Gorn 說道。「你想跟我說話嗎？」")
    end
    if get_flag(722) then
        add_dialogue("「Brom 的聲音告訴我不要信任你，聖者，」Gorn 說道。「我原本以為我們是朋友，也不想傷害你。但我警告你，別再跟我說話了！」")
        return
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("戰士瞇起雙眼。「我就是 Gorn，說得好像你不記得了似的！真高興再見到你。」他大笑著拍了拍你的肩膀。")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我的工作就是永無止境的壯闊冒險征途。打從我小時候被帶離故鄉 Balema 起，我這輩子就一直在尋找能立下的英雄事蹟。」")
            add_answer({"英雄事蹟", "Balema"})
        elseif answer == "Balema" then
            add_dialogue("「是啊，Balema 是我出生的地方，我童年都在那裡度過。那是個白雪覆蓋群山、幽暗森林綿延的奇異之地。那裡的生活並不容易，但正是那片土地把年少男孩磨練成強壯的英雄漢子。那都是我來到不列顛尼亞很久以前的事了。」")
            remove_answer("Balema")
            add_answer("不列顛尼亞")
        elseif answer == "不列顛尼亞" then
            add_dialogue("「沒錯！我跟你一樣，是穿過其中一座月之門來到不列顛尼亞的。那是很多、很多年前的事了。」")
            remove_answer("不列顛尼亞")
        elseif answer == "英雄事蹟" then
            add_dialogue("「我立下英雄事蹟是為了榮耀 Brom。我所做的一切都是為了侍奉他。」")
            remove_answer("英雄事蹟")
            add_answer("Brom")
        elseif answer == "Brom" then
            add_dialogue("「他是我的主人，也是所有 Balema 人民的主人。Brom 無所不能，只要我夠強壯，他就會幫助我。有時候我會在腦海裡聽見 Brom 的聲音。」")
            remove_answer("Brom")
            add_answer({"聲音", "主人"})
        elseif answer == "主人" then
            add_dialogue("「是啊！Brom 就是我的主人。如果他要我做什麼，我就必須去做！如果他不准我做什麼，我就絕對不能做！」")
            remove_answer("主人")
        elseif answer == "聲音" then
            add_dialogue("「沒錯！直到最近我才開始在腦海裡聽見他的聲音。他的聲音會告訴我該怎麼做！當我走近這座洞穴時，Brom 的聲音變得越來越清晰了。」")
            remove_answer("聲音")
            add_answer({"越來越清晰", "洞穴", "該怎麼做"})
        elseif answer == "該怎麼做" then
            add_dialogue("「當我第一次聽見 Brom 的聲音時，他叫我跟隨他。可是，當一個看不見的人的聲音是從你腦子裡傳出來時，你到底該怎麼跟隨啊？」")
            remove_answer("該怎麼做")
            add_answer("跟隨")
        elseif answer == "跟隨" then
            add_dialogue("「這對我來說真的非常、非常困難，但過了一陣子我總算想通該怎麼做了。當我走近這座洞穴周圍的營地時，那聲音就會變大；當我走遠時，聲音就會變小。」")
            remove_answer("跟隨")
            add_answer("營地")
        elseif answer == "營地" then
            add_dialogue("「對我這樣訓練有素的戰士來說，潛入囚禁 Brom 的那夥人的營地簡直輕而易舉。他們根本毫無威脅可言。所以這就代表真正的危險一定潛伏在這底下，但我卻找不到！」")
            if var_0005 then
                add_dialogue("「我看你身上戴著那枚徽章，就知道你也是偽裝成他們的一份子潛進這裡的。真聰明啊，聖者！」")
            end
            if var_0002 then
                second_speaker(1, 0, "Iolo 在你耳邊低聲說道：「這傢伙還真是敏銳啊，不是嗎？」")
            end
            remove_answer("營地")
            add_answer("危險")
        elseif answer == "危險" then
            add_dialogue("「目前為止我在這底下遇見的唯一危險，就是一個女戰士。她長得真漂亮。我走過去想跟她說話，她卻拿劍朝我頭上猛敲了一下。等我醒來時她已經不見了。我敢打賭她一定以為自己殺了我，但我的腦袋可比那硬多了，連點皮外傷都沒有。」")
            if var_0003 then
                second_speaker(3, 0, "Shamino 湊過來低聲對你說：「幸好 Gorn 被打中的地方正好是他全身唯一毫無知覺的部位——他的腦袋！」")
                add_dialogue("「喂，你們兩個在那邊竊竊私語什麼呢？」")
                second_speaker(3, 0, "「哦，沒什麼。什麼都沒有。」")
            end
            remove_answer("危險")
        elseif answer == "洞穴" then
            add_dialogue("「我知道 Brom 就在這座洞穴底下的某處，在找到他之前，我絕不會離開這裡！」")
            remove_answer("洞穴")
            add_answer("尋找 Brom")
        elseif answer == "越來越清晰" then
            add_dialogue("「我越靠近這座洞穴，聽見 Brom 聲音的次數就越多。但最近他對我說的話卻變得非常、非常古怪！」")
            remove_answer("越來越清晰")
            add_answer("古怪")
        elseif answer == "古怪" then
            add_dialogue("「他對我說的第一件怪事是『追求團結』。我想，沒錯，這正是我立下英雄事蹟的原因。接著 Brom 又說了另一件怪事。」")
            remove_answer("古怪")
            add_answer("另一件怪事")
        elseif answer == "另一件怪事" then
            add_dialogue("「接著 Brom 的聲音對我說『信任我的兄弟』。這可奇怪了，因為我所有的兄弟都留在 Balema，而且無論如何我都絕不會信任他們。他們個頭都比我大，老是揍我。不過就連這句話，也沒有下一件怪事來得奇怪。」")
            remove_answer("另一件怪事")
            add_answer("下一件怪事")
        elseif answer == "下一件怪事" then
            add_dialogue("「Brom 的聲音告訴我『世俗可得獎賞』。這句話我想了老半天，到現在還是沒想透。不過在找到 Brom 之前，我是不會放棄的。」")
            if var_0004 then
                second_speaker(4, 0, "「腦海裡響起神祕的聲音，宣揚著友誼會的理念。這聽起來是不是很耳熟啊， " .. var_0000 .. "?\"")
            end
            remove_answer("下一件怪事")
            add_answer("尋找 Brom")
        elseif answer == "尋找 Brom" then
            add_dialogue("「你願意幫我一起找 Brom 嗎？」")
            var_0006 = ask_yes_no()
            if var_0006 then
                add_dialogue("Gorn 忽然分神了片刻，他把手放在耳邊，彷彿正在傾聽著什麼。接著他轉頭看向你，臉上滿是震驚的神色。「我剛剛聽見 Brom 的聲音，他叫我不要信任你！離我遠一點，聖者！我原本以為你是我的朋友！我再也不想跟你說話了！」")
                set_flag(722, true)
                return
            else
                add_dialogue("Gorn 臉上露出困惑的表情。「你為什麼不肯幫我找 Brom？難道你覺得這一切都是某種騙局，還是我應該自己一個人繼續找 Brom？」")
                add_answer({"這是騙局", "繼續找 Brom"})
            end
            remove_answer("尋找 Brom")
        elseif answer == "繼續找 Brom" then
            add_dialogue("「既然你執意如此，那我就隻身一人繼續尋找 Brom 好了。祝你在你的冒險旅途中一切順利，聖者。後會有期！」")
            set_schedule_type(138, 12)
            return
        elseif answer == "這是騙局" then
            add_dialogue("Gorn 忽然分神了片刻，他把手湊到耳邊，彷彿正在傾聽著什麼。接著他轉頭望向你，臉上帶著震驚的表情。「我剛剛聽見 Brom 的聲音，他說我不該信任你！我原本以為你是我的朋友，聖者！走開！我再也不想跟你說話了！」")
            set_flag(722, true)
            return
        elseif answer == "Iriale" then
            add_dialogue("「這就是一直守在這裡的那個女戰士的名字。我已經跟她交過一次手了，她是個強悍的戰士！我必須找到她，逼她告訴我 Brom 在哪裡！」")
            remove_answer("Iriale")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「後會有期了，聖者。」")
end