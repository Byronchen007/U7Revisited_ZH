--- Best guess: Manages Lasher's dialogue, a unicorn in a dungeon who detects virgins, sharing his cursed history and reluctance to aid virginity tests, especially for Cosmo's quest.
function npc_lasher_0254(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 0 then
        return
    end
    switch_talk_to(254)
    var_0000 = get_lord_or_lady()
    start_conversation()
    if not get_flag(717) then
        add_dialogue("你看見一頭體型與外觀皆似馬的生物。牠的額頭伸出一根筆直的獨角，正以閃爍著智慧光芒的雙眼注視著你。")
        set_flag(717, true)
    else
        add_dialogue("「我再次向你致意，聖者。」獨角獸 Lasher 說道。")
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("那頭生物開口說道：「我的名字是 Lasher。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("Lasher 看著你眨了眨眼。「別鬧了，聖者！我可不活在人類社會的那些規矩之下。論身分，我是一頭獨角獸。")
            add_dialogue("至於我的職責，那又是截然不同的另一回事了。」")
            add_answer({"職責", "獨角獸"})
        elseif answer == "獨角獸" then
            add_dialogue("Lasher 目瞪口呆地盯著你。「告訴我，你知道什麼是獨角獸嗎？」")
            var_0001 = ask_yes_no()
            if not var_0001 then
                add_dialogue("Lasher 茫然地望著你，張口結舌。「好吧。那我就來告訴你什麼是獨角獸。」")
            else
                add_dialogue("Lasher 無奈地搖了搖頭。「不，你只是自以為知道罷了，讓我來告訴你真相吧。」")
            end
            add_dialogue("「獨角獸屬於自然精靈一族，在許許多多年前，曾被一位極其強大的巫師召喚前去效勞。」")
            remove_answer("獨角獸")
            add_answer("巫師")
        elseif answer == "職責" then
            add_dialogue("「喔，別跟我裝傻了，聖者。你心裡再清楚不過獨角獸的職責是什麼。")
            add_dialogue("我們可是萬無一失的處女探測器！」")
            remove_answer("職責")
            add_answer("處女探測器")
        elseif answer == "巫師" then
            add_dialogue("「事隔多年，我已不記得那名巫師的名字了，總之他就是個十足的混帳。不管怎樣，出於某種原因，我們部族的酋長，")
            add_dialogue("當時是個名叫 Sharp-Hoof 的蠢蛋，他決定不理會那名巫師正當且合乎儀軌的召喚儀式，")
            add_dialogue("而是打算帶著整群夥伴去追逐一群姿色極佳的小母馬。」")
            remove_answer("巫師")
            add_answer("Sharp-Hoof")
        elseif answer == "Sharp-Hoof" then
            add_dialogue("「我講到哪了？喔，對，Sharp-Hoof！隔天早上，在我們和那些小母馬盡情快活完之後，那名巫師又召喚了我們。這回 Sharp-Hoof 意識到我們最好還是應召前去，")
            add_dialogue("但我們可真是悔不當初啊！那巫師簡直氣炸了！而且，唉，我只能說我們和那種人訂下的契約可是具有極強約束力的。」")
            remove_answer("Sharp-Hoof")
            add_answer("約束力")
        elseif answer == "約束力" then
            add_dialogue("「我們不僅被迫為那名巫師效勞一千年，他還對我們施下了可怕的詛咒。」")
            remove_answer("約束力")
            add_answer({"詛咒", "效勞"})
        elseif answer == "效勞" then
            add_dialogue("「結果到頭來，我們其實並不用真的服侍那巫師一千年。他在我們身上下完那個詛咒後，把期限縮減了幾個星期。」Lasher 諷刺地哼了一聲，「我還真是傷心欲絕呢。」")
            remove_answer("效勞")
        elseif answer == "詛咒" then
            add_dialogue("「我們自然精靈過去一向以好色聞名，而這名巫師當初召喚我們，就是為了幫他誘惑某位少女。結果我們放了他鴿子……唉，")
            add_dialogue("這麼說吧，那位魔法師當時正苦於沒法讓自己的魔杖發揮作用呢。總而言之，")
            add_dialogue("為了挽回自己受創的男子氣概，他可悲地使出了一記威力強大到離譜的『貞潔詛咒』，就此毀了我們。」")
            remove_answer("詛咒")
            add_answer("貞潔")
        elseif answer == "貞潔" then
            add_dialogue("「那是個極其惡毒的詛咒。首先，它驅使我們殺光了族裡所有的雌性成員。接著，它又讓我們染上了那種使我們聞名於世的特殊敏感體質。」")
            remove_answer("貞潔")
        elseif answer == "處女探測器" then
            add_dialogue("「正是如此。我的種族對任何形式的情慾氣息都極度敏感，以至於我們只能容忍與尚未有過這類繁衍經驗的人進行身體接觸——")
            add_dialogue("或者你喜歡稱之為消遣也行。」")
            remove_answer("處女探測器")
            add_answer("敏感")
        elseif answer == "敏感" then
            add_dialogue("「沒錯，與任何非處子之身的人發生實際身體接觸，都會令我感到極度不適，因此只要有可能，我都會盡力避開。」")
            remove_answer("敏感")
            add_answer({"不適", "避開"})
        elseif answer == "避開" then
            add_dialogue("「嗯，好吧，我本不想問得這麼私密，但如果你不介意的話……你還是處子之身嗎？」")
            var_0002 = ask_yes_no()
            if not var_0002 then
                if not get_flag(669) or not get_flag(668) or not get_flag(670) then
                    add_dialogue("「我就猜是這樣！」Lasher 緊張地開始來回踱步。「如果你不介意往後退一點，我會非常感激的。」")
                else
                    add_dialogue("Lasher 緩緩搖了搖頭。「真的，你不必為了讓我刮目相看而吹牛，也不用擔心會遭到什麼言語上的責難。順帶一提，我兩片肩胛骨之間正好有些發癢。")
                    add_dialogue("能麻煩你幫我抓一下嗎？」Lasher 朝你伸展過身子。「真是太感謝你了。」")
                    var_0003 = is_player_female()
                    var_0004 = npc_id_in_party(1)
                    var_0005 = npc_id_in_party(3)
                    var_0006 = npc_id_in_party(4)
                    if not var_0003 then
                        if var_0004 then
                            second_speaker(1, 0, "「這沒什麼好羞恥的，大人。」Iolo 一本正經地說道。")
                        end
                        if var_0005 then
                            second_speaker(3, 0, "「是啊，這完全可以理解。你近來實在太忙碌了。」Shamino 說道。你感覺到他正拚命憋著笑意，努力維持嚴肅的表情。")
                        end
                        if var_0006 then
                            second_speaker(4, 0, "「你何不過去撫摸一下這匹乖馬兒呢？我們倒是很樂意效勞，不過我想牠顯然更偏愛你。」話音剛落，便傳來一陣哄堂噗哧的竊笑聲。")
                        end
                        add_answer("童貞")
                    end
                end
            else
                if not get_flag(669) or not get_flag(668) or not get_flag(670) then
                    add_dialogue("「恕我直言，或許你該去一趟 Lycaeum，找人替你查查看『童貞』這個詞的定義。麻煩請你往後退一點好嗎？！你讓我非常緊張。」")
                else
                    add_dialogue("「是的，早在你開口之前，我就已經看出答案了。那你守身如玉，是出於自願還是環境所迫呢？」")
                    add_answer({"環境所迫", "自願"})
                end
            end
            remove_answer("避開")
        elseif answer == "童貞" then
            add_dialogue("「聖者，你肯定知道每次回到不列顛尼亞時，你都會奇蹟般地重獲童貞之身吧！自那之後，你至今仍是童貞，究竟是出於自願還是環境所迫呢？」")
            remove_answer("童貞")
            add_answer({"環境所迫", "自願"})
        elseif answer == "自願" then
            add_dialogue("「唔，我相信總有一天你會遇見對的人。」")
            remove_answer({"環境所迫", "自願"})
        elseif answer == "環境所迫" then
            add_dialogue("「那真是太遺憾了，我深感抱歉。我也很希望能幫得上你，但這已經不再是我的職責了。」")
            remove_answer({"自願", "環境所迫"})
            add_answer("幫忙")
        elseif answer == "幫忙" then
            add_dialogue("「喔，這我可就不知道了。我已經好久沒有親自涉足這類風月之事了。你所追尋的是真愛，還是情慾呢？」")
            add_answer({"情慾", "真愛"})
            remove_answer("幫忙")
        elseif answer == "真愛" then
            add_dialogue("「唔，真愛向來是極難捉摸的獵物。我想你可以去 Cove 城碰碰運氣。據說那是一座戀人之城，至少我聽說是如此。」")
            remove_answer({"情慾", "真愛"})
        elseif answer == "情慾" then
            add_dialogue("「若你只在乎宣洩情慾，那麼在 Buccaneer's Den 的浴場應該就能讓你心滿意足。不過務必記得多帶點錢。」")
            remove_answer({"情慾", "真愛"})
        elseif answer == "不適" then
            add_dialogue("「老實說，身為處女探測器最讓我忍無可忍的，就是每當有哪個自以為聰明的法師、吟遊詩人或英雄，想讓未婚妻來試著碰我以驗明正身時，我就得隨傳隨到地配合演出。」")
            remove_answer("不適")
            add_answer("妻子")
        elseif answer == "妻子" then
            add_dialogue("「這簡直是一場悲劇。那些男人總是心神不寧，接著便在婚約上開出新娘必須是處女的條件。他們找我來考驗她，")
            add_dialogue("好讓那個男人的單身漢生涯得以苟延殘喘。我毀掉的婚約恐怕比黑死病還要多。」")
            remove_answer("妻子")
            if not get_flag(721) then
                add_answer("單身漢")
            end
        elseif answer == "單身漢" then
            add_dialogue("「我敢打賭，就跟地下那些為了同樣理由四處找我的蠢貨一個樣。哼，他們大可打消這個念頭了。我喜歡女人，")
            add_dialogue("我是發自內心喜歡她們，而且老實說，我已經受夠了自己一再被當作羞辱她們的工具。」")
            remove_answer("婚姻")
            if get_flag(736) then
                add_answer("男性貞操檢驗")
            else
                add_answer("蠢貨")
            end
            remove_answer("單身漢")
        elseif answer == "蠢貨" then
            add_dialogue("「我可是魔法生物。只要我想，我在這地底就能一直躲著他們。他們老死之前都休想抓到我。")
            add_dialogue("我絕不幫他們找藉口推託毀約的責任。如果你撞見他們，大可直接這麼轉告。」")
            set_flag(720, true)
            remove_answer("蠢貨")
        elseif answer == "男性貞操檢驗" then
            add_dialogue("「他們竟然要對一個準備結婚的男人進行貞操檢驗？！」Lasher 發出一陣驚訝的長笑。「在我的有生之年，還從沒聽過這麼荒唐的事！」")
            remove_answer("男性貞操檢驗")
            add_answer("結婚")
        elseif answer == "結婚" then
            add_dialogue("「喔，既然他願意冒著生命危險深入這地底來證明自己的清白，那位姑娘必定是個絕代佳人了。」")
            remove_answer("結婚")
            add_answer("絕代佳人")
        elseif answer == "絕代佳人" then
            add_dialogue("「這小夥子肯定對那位姑娘迷戀到了極點。看來我應該去好好查探一番。如果他真像你說的那麼誠懇，那或許我會幫這可憐的小子一把吧。」")
            remove_answer("絕代佳人")
            set_flag(721, true)
        elseif answer == "告辭" then
            add_dialogue("「一路順風，聖者。」")
            break
        end
    end
    return
end