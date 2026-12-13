--- Best guess: Manages Owen's dialogue, a boastful shipwright in Minoc, discussing his career, Fellowship-inspired voices, and a monument in his honor, with flag-based transactions for ships, sextants, and books, and a dramatic death scene after learning of ship failures.
function npc_owen_0090(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(90)
        end
        if not get_flag(247) then
            add_dialogue("「已經厭倦蒙受我的光彩庇蔭了嗎？罷了。我希望很快能再見到你！」")
        else
            add_dialogue("「那便請便吧。光陰似箭，名聲亦然。」")
        end
        return
    end

    start_conversation()
    switch_talk_to(90)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(90))
    var_0002 = get_lord_or_lady()
    var_0003 = false
    var_0004 = is_player_wearing_fellowship_medallion()
    -- why is this called again?? var_0000 = get_schedule(90)
    if var_0000 == 7 and var_0001 ~= 15 then
        var_0005 = utility_distance_under_20_1020(81, 90)
        if var_0005 then
            add_dialogue("Owen 不願中斷友誼會的集會來與你交談。")
            return
        end
        add_dialogue("「我參加友誼會的集會要遲到了！我現在無暇與你說話！」")
        return
    end
    var_0002 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(64) and get_flag(291) then
        add_answer({"Hook", "Crown Jewel"})
        var_0003 = true
    end
    if get_flag(251) then
        add_answer("船隻")
    end
    if get_flag(247) then
        add_answer("雕像取消了")
    end
    if not get_flag(277) then
        add_dialogue("你看見一名身穿昂貴長袍的年輕男子，神情極為嚴肅。")
        set_flag(277, true)
        set_schedule_type(90, 11)
    else
        add_dialogue("Owen 看了你一眼，輕哼一聲。「看來你又想與我說話了。」")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我的名字， " .. var_0002 .. "，正是 Owen。我想你將來還會更常聽到這個名字。」")
            set_flag(291, true)
            remove_answer("姓名")
        elseif (answer == "雕像取消了" or answer == "職業") then
            if not get_flag(287) then
                if not get_flag(247) then
                    add_dialogue("他直視你的雙眼，語氣中沒有絲毫謙遜。「我乃是，」他說道，「Minoc 歷史上最偉大的造船師。我是有史以來最偉大的造船師！」")
                    add_answer({"買賣", "Minoc", "最偉大"})
                    if not get_flag(64) and not var_0003 then
                        add_answer({"Hook", "Crown Jewel"})
                    end
                else
                    add_dialogue("「這麼多年來我鞠躬盡瘁，想讓這座不知感恩的小鎮有所成就，如今我徹底放棄了。我發誓只要我還活著，就絕不再造一艘船。這下他們就知道厲害了！無論他們如何苦苦哀求，我都不會答應的。」")
                    add_answer("不知感恩")
                end
                remove_answer("雕像取消了")
            else
                add_dialogue("「罷了，我知道能見到我定讓你深感榮幸，因此我自當寬恕你的無禮；不過你必須知道，剛剛有人在鋸木廠發現了兩具遭謀殺的遺體！」")
                set_flag(287, true)
                add_answer("謀殺案")
            end
        elseif answer == "最偉大" then
            add_dialogue("「你可知道我是如何走到這一步的嗎？我這就告訴你！我開始在腦海中聽見一個聲音！喔，我知道你一定會以為我瘋了……」")
            remove_answer("最偉大")
            add_answer({"那些聲音", "瘋了"})
        elseif answer == "那些聲音" then
            add_dialogue("「這些聲音不屬於我認識的任何人。然而，這些聲音卻對我產生了深遠的影響……」")
            remove_answer("那些聲音")
        elseif answer == "瘋了" then
            add_dialogue("「在我苦苦追尋這道聲音的意義之際——這實屬不易，畢竟你該如何向別人，尤其是陌生人，坦承自己腦海裡有個聲音呢——我遇見了友誼會。他們教導了我這道聲音究竟為何物。」")
            remove_answer("瘋了")
            add_answer({"友誼會", "聲音"})
        elseif answer == "聲音" then
            add_dialogue("「這正是我內心深處的理性之聲，企圖指引我的人生走向正途。友誼會教會我如何信任這道聲音並聆聽它的教誨。而你在我的人生中便能親眼見證這份成果！我不僅精通了自己的手藝，更透過我所研發的方法，大幅推進了造船技術。」")
            remove_answer("聲音")
            add_answer("方法")
        elseif answer == "買賣" then
            if var_0001 == 7 then
                if not get_flag(247) then
                    add_dialogue("Owen 望著你，神情突然顯得有些慌亂。「呃，我目前手頭上沒有現成的船隻可賣，我近來一直在改良幾項設計。不過你若有意，可以委託我為你打造一艘。我所造船隻的船契要價 1000 枚金幣。你想購買一張嗎？」")
                    var_0006 = ask_yes_no()
                    if var_0006 then
                        var_0007 = remove_party_items(1000, 644, -359, -359)
                        if var_0007 then
                            set_flag(251, true)
                            add_dialogue("「這錢花得絕對值得，你很快就會明白！我這就立刻動工，並採用我最新的幾項設計來建造。我會先把船契交給你」")
                            var_0008 = add_party_items(false, 2, 16, 797, 1)
                            if var_0008 then
                                add_dialogue("「這艘船將命名為 Excellencia。」")
                            else
                                add_dialogue("「我本想將船契交給你，但你身上攜帶的物品實在太重了。」")
                                var_0009 = add_party_items(true, 359, 359, 644, 1000)
                                if var_0009 then
                                    add_dialogue("「把你的金幣拿回去！於心有愧之下，我不能收這筆錢！」")
                                else
                                    add_dialogue("「我本想把金幣退還給你，但我似乎忘了把它放在哪裡了。」")
                                end
                            end
                        else
                            add_dialogue("「實在萬分抱歉，」他輕哼一聲，「但你身上的金幣不夠。」")
                        end
                    else
                        add_dialogue("「你確定嗎？全不列顛尼亞再也找不到比這更好的船了！好吧，那就算了！」")
                    end
                    add_dialogue("「不知你是否有興趣買一具精良的六分儀？我手頭正好有一具，願意以極其優惠的價格割愛。售價只需 150 金幣。你有興趣嗎？」")
                    if ask_yes_no() then
                        add_dialogue("「太好了！我就知道你一定懂得欣賞能擁有造船師 Owen 的六分儀是何等殊榮。你是個有眼光的人，懂得辨識這些值得多花些金幣的精品。」")
                        var_000A = remove_party_items(150, 644, -359, -359)
                        if not var_000A then
                            add_dialogue("「你這無賴！竟讓我空歡喜一場，再殘忍地令我失望。你根本沒有足夠的金幣買下我的珍寶。等你帶了更多錢幣回來，我『或許』會考慮再讓你出價。」")
                        else
                            var_000B = add_party_items(true, 359, 359, 650, 1)
                            if not var_000B then
                                add_dialogue("「你的氣力不足以將我的珍寶收入行囊。你得先丟棄一些毫無價值的破銅爛鐵，才能騰出空間容納這件美物。我會在此等候你回來以這般實惠的低價買下這具六分儀。」")
                                var_000C = add_party_items(true, 359, 359, 644, 150)
                            end
                        end
                    else
                        add_dialogue("「哼。也罷，世人將會知曉你錯失了買下大名鼎鼎的造船師 Owen 六分儀的大好良機，而你這無賴兼蠢材的名聲也將傳遍四方。」")
                    end
                else
                    add_dialogue("「本店目前尚未營業，此時恕不談論生意。」")
                end
            else
                add_dialogue("「本店目前尚未營業，此時恕不談論生意。」")
            end
            remove_answer("買賣")
        elseif answer == "方法" then
            add_dialogue("「我甚至還撰寫了一本專書，詳述我在造船技術上所達成的革新。內容雖然十分深奧，但我已盡力寫得讓門外漢也能讀懂。你有興趣買一本嗎？」")
            var_000D = ask_yes_no()
            if var_000D then
                add_dialogue("「是啊，你當然會想買的。」")
                var_000E = remove_party_items(30, 644, -359, -359)
                if var_000E then
                    var_000F = add_party_items(false, 359, 59, 642, 1)
                    if var_000F then
                        add_dialogue("「拿去吧。」")
                    else
                        add_dialogue("「你身上的負重太重，拿不動這本書。」")
                        var_0010 = add_party_items(true, 359, 359, 644, 30)
                        if var_0010 then
                            add_dialogue("「我會將錢退還給你。」")
                        else
                            add_dialogue("「我本想把金幣還給你，但你身上卻拿不動。」")
                        end
                    end
                else
                    add_dialogue("「你身上的錢不夠！」")
                end
            else
                add_dialogue("「哼！反正我猜以你的資質也看不懂。」")
            end
            remove_answer("方法")
        elseif answer == "船隻" then
            if not get_flag(247) then
                add_dialogue("「我完全能理解你的急切之心，但我才剛開始動工。等我造好自然會通知你。在此之前，若你能別浪費我寶貴的時間，我將感激不盡。」")
                return
            elseif not get_flag(252) then
                add_dialogue("「我無法為你造船，想來我們彼此都心知肚明。」")
                if get_flag(251) then
                    add_dialogue("「我也不能收你的造船定金。拿去，這就退還給你。」")
                    var_0011 = add_party_items(true, 359, 359, 644, 1000)
                    if var_0011 then
                        set_flag(252, true)
                    else
                        add_dialogue("「哎呀，你身上負重太重了，連這 1000 枚金幣都拿不回去！等你的雙手騰出空來再回來吧！」")
                    end
                end
            else
                add_dialogue("「這件事我愛莫能助。」")
            end
            remove_answer("船隻")
        elseif answer == "Minoc" then
            add_dialogue("「儘管發生了這些謀殺案的風波，我仍得承認我深愛這裡。這是我出生的地方，鎮民們都愛戴著我。他們正打算在這裡為我立一座紀念碑以彰顯我的榮耀。雖說我自認當之無愧，但還是難免感到有些受寵若驚。」")
            add_answer({"紀念碑", "謀殺案"})
            remove_answer("Minoc")
        elseif answer == "不知感恩" then
            add_dialogue("「顯然，造出史上最偉大的船隻、以及我為 Minoc 立下的種種功績，如今都已經不夠看啦！沒錯！多虧了那位自大蠢笨的市長，我應得且早經實績證明的表揚竟被硬生生剝奪。設計缺陷，呸！Burnside 市長在他那可悲又渺小的一生中又曾造過幾艘船？！」")
            add_answer("有人喪命了")
            remove_answer("不知感恩")
        elseif answer == "謀殺案" then
            if not get_flag(290) then
                add_dialogue("「正是如此。鋸木廠就在鎮子的東南方，鎮上幾乎所有人都聚在那裡。你若想打聽更多消息，大可過去看看。我最痛恨暴力了。」")
            else
                add_dialogue("他緩緩搖了搖頭。「不久之後，他們就要為我的紀念碑舉行揭幕儀式了。你覺得這些事件的消息會讓人們不敢來參加典禮嗎？那可真是一場悲劇！」")
            end
            remove_answer("謀殺案")
        elseif answer == "有人喪命了" then
            add_dialogue("你向他訴說了許多無辜平民在他所造的船上喪命的慘劇。Owen 緩緩搖了搖頭。「我不知道。我完全想不通怎麼會發生這種事。如此眾多生命的逝去給這世間帶來的傷痛，實在令人難以想像。但我在造那些船時確實已竭盡全力，我絕不希望那些人送命。你一定要相信我。」")
            add_dialogue("Owen 顯得神情痛苦。「獻給我的表揚，如今已淪為一塊墓碑罷了。」")
            remove_answer("有人喪命了")
            add_answer("表揚")
        elseif answer == "友誼會" then
            if not get_flag(247) then
                utility_ship_1049()
                add_dialogue("「它為我私生活帶來的轉變，著實令我受益良多。」")
                add_answer("私生活")
            else
                add_dialogue("「你大可去向 Elynor 打聽這件事，除非她也同樣不願理你。或許你私生活的瑣事比我的更能逗她開心吧。」")
                add_answer("私生活")
            end
            remove_answer("友誼會")
        elseif answer == "理念" then
            utility_ship_1050()
            remove_answer("理念")
        elseif answer == "私生活" then
            if not get_flag(247) then
                add_dialogue("「我的朋友，曾經有一段時間，我以為我的人生已經走到了盡頭。我感覺自己彷彿被吞噬進一個冰冷、深不見底的黑暗深淵之中。」")
                add_answer("黑暗")
            end
            remove_answer("私生活")
        elseif answer == "黑暗" then
            if not get_flag(247) then
                add_dialogue("「我的整個靈魂彷彿沉淪到一個毫無光亮得以透入的絕境……不久之後，我便接觸了友誼會。它為我人生帶來的改變簡直如同奇蹟。」")
            else
                add_dialogue("「近來我一直很難與 Elynor 說上話。她似乎總是沒空理我。想當初我在籌備紀念碑的時候，她還總是順道過來與我交談呢。」")
            end
            remove_answer("黑暗")
        elseif answer == "紀念碑" then
            add_dialogue("「喔，這事你問鎮上任何人都知道，大家全都一清二楚。」")
            remove_answer("紀念碑")
        elseif answer == "表揚" then
            add_dialogue("「我明白了！我的作品將會成為我真正的紀念碑！即使世間所有雕像都已風化為塵土，我的名字仍將長存不朽！人們會記住『我』的，我向你保證！」")
            add_dialogue("說時遲那時快，Owen 帶著戲劇化的架勢抽出一把匕首。還沒等你來得及阻止，他便將匕首刺入自己胸膛。他劇烈咳嗽著，鮮血從口中噴湧而出，將他精緻的亞麻長袍染成酒紅色的罪愆。片刻過後，一切歸於沉寂。Owen，這位有史以來最偉大的造船師，就此殞命。")
            kill_npc(get_npc_name(90))
            utility_set_party_quest_prop8_1041(100)
            return
        elseif answer == "Crown Jewel" then
            if not get_flag(249) then
                add_dialogue("「Crown Jewel 曾停泊於鎮上，但今天一大早便已啟航，預定駛往 Paws。」")
                set_flag(249, true)
            else
                add_dialogue("「自從我們上次談及 Crown Jewel 之後，我便沒再聽聞它的任何消息了， " .. var_0002 .. ".\"")
            end
            remove_answer("Crown Jewel")
        elseif answer == "Hook" then
            if not get_flag(250) then
                add_dialogue("「我昨晚看見一個單手裝著鐵鉤的男人在鎮上四處遊蕩。」")
                set_flag(250, true)
            else
                add_dialogue("「自從我們上次談及那名喚作 Hook 的男子之後，我便沒再聽聞他的任何消息了， " .. var_0002 .. ".\"")
            end
            remove_answer("Hook")
        elseif answer == "告辭" then
            break
        end
    end
    return
end