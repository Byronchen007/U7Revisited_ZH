
-- Variables
local v_0, v_1, v_2, v_3, v_4, v_10, v_11, v_12, v_13, v_14, v_15, v_16, v_17, v_18, v_19
answers = {}
answer = nil

function erethian(eventid, objectref)
    if answer then
        goto lbl_0389
    end

    ::lbl_01CB::
    if eventid == 0 then
        v_0 = get_flag(336)
        v_1 = get_flag(338)
        v_2 = get_flag(997)
        if v_0 or v_1 or v_2 then
            v_3 = math.random(100)
            if v_3 >= 60 then
                add_dialogue("「該死的蠟燭！」") -- Was strings[0x0000]
                return
            elseif v_3 <= 40 then
                add_dialogue("「An Ailem！」") -- Was strings[0x0010]
                return
            end
        end

        if get_flag(873) then
            add_dialogue("「我餓壞了！」") -- Was strings[0x001B]
                return
        end

        v_10 = get_flag(432)
        v_11 = get_flag(433)
        if not (v_10 or v_11) then
            if v_10 then
                add_dialogue("「終於找到我的門了。」") -- Was strings[0x002B]
                -- TODO: calle 01B0H (door interaction)
            end
            if v_11 then
                add_dialogue("「終於找到我的門了。」") -- Was strings[0x003F]
            end
            return
        end

        v_12 = false -- TODO: callis 0035 (position check)
        if not v_12 then
            v_15 = 0
            while true do
                v_15 = v_15 + 1
                if false then -- TODO: Frame and position check
                    add_dialogue("「啊，一堵牆。」") -- Was strings[0x0053]
                    -- TODO: callis 0002 (wall-following)
                    break
                else
                    add_dialogue("「我在哪裡？」") -- Was strings[0x0073]
                end
            end
        end
        return
    end

    if eventid == 1 then
        -- TODO: Implement event 1 (animation/state setup)
        goto lbl_0220
    end

    if eventid == 2 then
        v_13 = get_player_name() or "聖者"
        print("get_player_name returned: ", v_13)
        if get_flag(0x030E) then
            add_dialogue("「我不會再與你交談了，聖者！」他不再理會你。*") -- Was strings[0x0081]
            answers = {}
            print("Answers set to: ", table.concat(answers, ", "))
            return
        end
        if not get_flag(0x0310) then
            add_dialogue("見你走近，老人挺直身子，直視著你說道：「幸會， " .. v_13 .. "。吾名 Erethian。雖然你不認識我，但我對你卻瞭若指掌。") -- Was strings[0x00B8] .. v_13 .. strings[0x0113]
            add_dialogue("我曾見你摧毀 Mondain 的力量，擊敗那位誤入歧途的法師；我曾見你戰勝女巫 Minax；我也曾見識過你如何以一種極為獨特的方式，將地獄孽種 Exodus 打倒在地。」") -- Was strings[0x015D]
            add_dialogue("他在此刻陷入沉默，而你注意到老人的雙眼呈乳白色。") -- Was strings[0x022E]
            set_flag(0x0310, true)
            answers = {
                "告辭", -- Was strings[0x027B]
                "Exodus", -- Was strings[0x027F]
                "Minax", -- Was strings[0x0286]
                "Mondain", -- Was strings[0x028C]
                "職業", -- Was strings[0x0294]
                "姓名", -- Was strings[0x0298]
            }
        else
            if get_flag(0x032A) or get_flag(0x032B) then
                add_dialogue("「這樣下去我什麼正事都別想做成了！你找我有何貴幹？」此時 Erethian 顯得有些慍怒。") -- Was strings[0x0305]
            else
                add_dialogue("「再次向你致意， " .. v_13 .. "。我能為你效勞些什麼？」失明的老人毫不偏頗地望向你的方向。") -- Was strings[0x029D] .. v_13 .. strings[0x02B5]
            end
            answers = {
                "告辭", -- Was strings[0x0375]
                "職業", -- Was strings[0x0379]
                "姓名", -- Was strings[0x037D]
            }
            if get_flag(0x0330) and not get_flag(0x0337) and not get_flag(0x0338) then
                add_answer( "黑劍") -- Was strings[0x0382]
            end
            if get_flag(0x0311) and get_flag(0x0312) and not get_flag(0x0337) then
                add_answer( "強大神器") -- Was strings[0x038E]
            end
            if not get_flag(0x0313) then
                if get_flag(0x032F) then
                    add_answer( "惡魔之鏡") -- Was strings[0x03A0]
                elseif get_flag(0x0330) and not get_flag(0x0338) then
                    add_answer( "惡魔寶石") -- Was strings[0x03AE]
                elseif get_flag(0x0339) then
                    add_answer( "惡魔之刃") -- Was strings[0x03B9]
                end
            elseif get_flag(0x032F) and get_flag(0x0330) and get_flag(0x0339) then
                add_answer( "惡魔之刃") -- Was strings[0x03C6]
            end
            if get_flag(0x0318) then
                add_answer( "靈魂歸來") -- Was strings[0x03D3]
            end
            if get_flag(0x0327) then
                add_answer( "巨大邪惡") -- Was strings[0x03E6]
            end
            if get_flag(0x0341) then
                add_answer( "無限護符") -- Was strings[0x03F1]
            end
        end
        print("Answers set to: ", table.concat(answers, ", "))
        v_14 = false
        v_15 = false
        v_16 = false
        v_17 = false
        goto lbl_0929
    end

    ::lbl_0220::
    ::lbl_0389::
    if answer == "靈魂歸來" then -- Was strings[0x0406]
        add_dialogue("「這難道是真的嗎？」Erethian 失明的雙眼閃爍著毫不掩飾的狂喜。「這對我而言真是千載難逢的好機會。」") -- Was strings[0x0419]
        add_dialogue("他再次注意到了你的存在。「現在，別讓任何毀滅的怪念頭進到你腦子裡，聖者。我絕不允許你剝奪我體驗這世間真正奇蹟的機會。快走吧……難道別處就沒有什麼『對的事』等著你去『做錯』嗎？」") -- Was strings[0x048F]
        table.remove(answers, table.find(answers, "the Psyche returns")) -- Was strings[0x0599]
    elseif answer == "巨大邪惡" then -- Was strings[0x05AC]
        add_dialogue("年邁的法師皺起眉頭。「我並未感應到什麼巨大邪惡，不過話說回來，我從來也沒真正掌握過所謂『宇宙覺知』的竅門。無論如何，別太過憂慮了。這種事情總會自己解決的。」你感覺自己彷彿剛被摸了摸頭，然後被打發到別處去玩耍一樣。") -- Was strings[0x05B7]
        table.remove(answers, table.find(answers, "great evil")) -- Was strings[0x06D1]
    elseif answer == "無限護符" then -- Was strings[0x06DC]
        if not get_flag(0x030F) then
            set_flag(0x030F, true)
            add_dialogue("「啊，沒錯。我曾經有一卷記載著那個名字的護符的卷軸。只可惜我想不起來放在哪裡了。請問你身上是否剛好帶著那份名為《無盡卷軸》的羊皮紙？」") -- Was strings[0x06F1]
            if false then -- TODO: hasobject_(123) for Scroll of Infinity
                add_dialogue("「若是你沒有這卷軸，此事我便愛莫能助了。」") -- Was strings[0x07AC]
            else
                add_dialogue("「就是這份了。那麼……看來這上面是用某種奇特的格式書寫的。甚至可以說是一種密碼……我明白了！顯然，那枚護符目前正處於大虛空之中，那是個與我們世界相隔頗遠的位面。若你想進入那片虛空，便得製作兩片透鏡：一片凹透鏡，另一片凸透鏡。光線透過施以妥善附魔的透鏡聚焦後，便會在我們的世界與虛空之間開啟一條通道。我想這篇論述中提到了三枚原則護符，它們能向無盡護符發出呼喚並將其引來此處。一旦它來到這裡，其唯一的目的似乎就是將一股強大的力量逼入虛空之中。」一個念頭如雷電擊中大樹般閃過法師的腦海。「噢，不，聖者……你休想再從我這裡得到任何幫助。我雖雙目失明，卻看穿了你的偽裝。我絕不會幫你把核心送入虛空。」Erethian 陷入了沉默，看來他是不會再開口了。") -- Was strings[0x07F3]
                add_dialogue("Arcadion 的聲音如靜水微瀾般在你耳畔低語：「不必擔心，我的主人。對這些事，我略知一二。」*") -- Was strings[0x0B94]
                set_flag(0x030E, true)
                answers = {}
                print("Answers set to: ", table.concat(answers, ", "))
                return
            end
        else
            add_dialogue("「你的隨身物品之中，可帶著《無盡卷軸》？」") -- Was strings[0x0C57]
            if false then -- TODO: hasobject_(123)
                add_dialogue("「我必須親手觸摸那卷軸才能領會其中含義，否則此事我實在無能為力。」") -- Was strings[0x0C98]
            else
                add_dialogue("「就是這份了。那麼……看來這上面是用某種奇特的格式書寫的。甚至可以說是一種密碼……我明白了！顯然，那枚護符目前正處於大虛空之中，那是個與我們世界相隔頗遠的位面。若你想進入那片虛空，便得製作兩片透鏡：一片凹透鏡，另一片凸透鏡。光線透過施以妥善附魔的透鏡聚焦後，便會在我們的世界與虛空之間開啟一條通道。我想這篇論述中提到了三枚原則護符，它們能向無盡護符發出呼喚並將其引來此處。一旦它來到這裡，其唯一的目的似乎就是將一股強大的力量逼入虛空之中。」一個念頭如雷電擊中大樹般閃過法師的腦海。「噢，不，聖者……你休想再從我這裡得到任何幫助。我雖雙目失明，卻看穿了你的偽裝。我絕不會幫你把核心送入虛空。」Erethian 陷入了沉默，看來他是不會再開口了。") -- Was strings[0x0D01]
                add_dialogue("Arcadion 的聲音如靜水微瀾般在你耳畔低語：「不必擔心，我的主人。對這些事，我略知一二。」*") -- Was strings[0x10A2]
                set_flag(0x030E, true)
                answers = {}
                print("Answers set to: ", table.concat(answers, ", "))
                return
            end
        end
        table.remove(answers, table.find(answers, "Talisman of Infinity")) -- Was strings[0x117C]
    elseif answer == "強大神器" then -- Was strings[0x1191]
        add_dialogue("「我曾試圖鑄造一把蘊含強大力量的劍。」Erethian 眉頭深鎖地思索片刻，接著說道：「你若想繼續完成我的心血，就需要幾件鍛造器具……還得有個地方擺放它們……我正好知道一處絕佳所在。跟我來吧，我看看能幫上你什麼忙。」*") -- Was strings[0x11A3]
        v_15 = true
    elseif answer == "黑劍" then -- Was strings[0x12D3]
        add_dialogue("當你向 Erethian 訴說這把黑劍帶來的困擾時，他點了點頭。「沒錯，我能明白這把劍在戰鬥中揮舞起來何以如此笨重。不過，若是你能將一股魔法力量的源泉束縛進劍柄之中，或許就能抵銷這把劍難以駕馭的特性。」") -- Was strings[0x12DF]
        if false then -- TODO: GetContainerItems
            add_dialogue("談話轉到此處，那顆小寶石閃爍起光芒。「以我目前的形態，我相信自己完全能充當這把劍的穩定之力。說實話，這也能讓我將自身更為驚人的力量借予你使用。」這隻惡魔對這個前景顯得相當興奮，或許是有點太過興奮了。") -- Was strings[0x140F]
            add_dialogue("Erethian 壓低聲音說道：「在將 Arcadion 束縛進劍中之前，務必三思。誠然，他確實能夠解決這把劍的平衡難題，但他是否也能解決他自身的問題呢？」") -- Was strings[0x154E]
            add_answer( "問題") -- Was strings[0x1635]
        else
            add_dialogue("你心想 Arcadion 或許能對此事給出些許頭緒，而彷彿看穿了你的心思一般，Erethian 開口道：「提防那隻惡魔。他的目的與你我都不同。若他主動提出要幫你，那必然是為了幫他自己。這一點你大可確信無疑。」") -- Was strings[0x163E]
        end
        set_flag(0x0338, true)
        table.remove(answers, table.find(answers, "daemon gem")) -- Was strings[0x174A]
        table.remove(answers, table.find(answers, "black sword")) -- Was strings[0x1755]
    elseif answer == "問題" then -- Was strings[0x1761]
        add_dialogue("「這是你自己的選擇。顯然你急需讓這把劍發揮作用，但若那隻惡魔是你唯一的指望，我著實為你感到惋惜。因為正如 Arcadion 必將被束縛於劍中一樣，你也將被束縛而不得不持有此劍。我能告訴你的就只有這麼多了。」") -- Was strings[0x176A]
        table.remove(answers, table.find(answers, "problems")) -- Was strings[0x1869]
    elseif answer == "姓名" then -- Was strings[0x1872]
        add_dialogue("法師對你露出一抹淡笑：「看來你的記性不太好啊， " .. (v_13 or "聖者") .. "。正如我所說，我的名字是 Erethian。」") -- Was strings[0x1877] .. (v_13 or "Avatar") .. strings[0x18C8]
        table.remove(answers, table.find(answers, "name")) -- Was strings[0x18F0]
    elseif answer == "職業" then -- Was strings[0x18F5]
        add_dialogue("「我是真理原則的追隨者。但與 Lyceaum 的那些人不同，我更寧願主動去追尋知識，而非坐等知識自己找上門來。") -- Was strings[0x18F9]
        add_dialogue("正是這份好奇心將我帶到了這座島嶼——Mondain 與 Minax 的後裔 Exodus 曾企圖從這裡統治世界。") -- Was strings[0x1998]
        add_dialogue("這裡的書籍與卷軸教會了我許多關於不列顛尼亞的歷史，以及其他……頗為有趣的課題。」") -- Was strings[0x1A1E]
        add_dialogue("他那雙渾濁的眼眸中閃耀著智慧的光芒。但你不禁納悶，書籍與卷軸對於一位雙目失明之人究竟能有何用處。") -- Was strings[0x1A88]
        table.remove(answers, table.find(answers, "job")) -- Was strings[0x1B19]
        add_answer( "失明") -- Was strings[0x1B1D]
        add_answer( "課題") -- Was strings[0x1B27]
        add_answer( "Exodus") -- Was strings[0x1B30]
        add_answer( "Minax") -- Was strings[0x1B37]
        add_answer( "Mondain") -- Was strings[0x1B3D]
    elseif answer == "課題" then -- Was strings[0x1B45]
        add_dialogue("「你若有興趣，大可隨意翻閱。這裡可不是什麼圖書館。」他彷彿有些後悔方才的慷慨之舉，又補上一句：「不過，我相信對那些年代較久遠的典籍，你定會格外愛惜。」他停了下來，似乎欲言又止。") -- Was strings[0x1B4E]
        table.remove(answers, table.find(answers, "subjects")) -- Was strings[0x1C36]
    elseif answer == "失明" then -- Was strings[0x1C3F]
        if not get_flag(0x032B) then
            v_14 = true
        else
            add_dialogue("「你這孩子真是煩人。別來打擾我！」他不再理會你。*") -- Was strings[0x1C49]
            answers = {}
            print("Answers set to: ", table.concat(answers, ", "))
            return
        end
    elseif answer == "Mondain" then -- Was strings[0x1C8E]
        add_dialogue("Erethian 皺起眉頭：「那可真是位法力高強的巫師。心智雖有些扭曲，不過話說回來，當凡人的心靈承受了他所掌握的那般力量時，誰又知道會變成什麼模樣呢。") -- Was strings[0x1C96]
        add_dialogue("甚至有人說，單憑他的頭骨就擁有毀滅敵人的力量……他必定在上面封鎖了某種魔法矩陣，我得好好研究一下才行。」他點了點頭，似乎在心中記下了這件事，隨後蒼老的臉龐上浮現一抹追憶的神情，繼續說道：") -- Was strings[0x1D35]
        add_dialogue("「我真希望能研究一下那顆迷人的永生寶石，但唉，我生得太晚了。」") -- Was strings[0x1E2E]
        add_answer( "頭骨") -- Was strings[0x1E9A]
        add_answer( "永生寶石") -- Was strings[0x1EA0]
        table.remove(answers, table.find(answers, "Mondain")) -- Was strings[0x1EB3]
    elseif answer == "Minax" then -- Was strings[0x1EBB]
        add_dialogue("巫師臉上浮現一抹既悲傷又帶著溫情的微笑：「她曾經是個相當標緻的姑娘，有著一顆永不停歇、探求真理的心。」他的神色沉了下來：「然而後來 Mondain 卻將她所有的良知與理智都強行奪走了。") -- Was strings[0x1EC1]
        add_dialogue("假以時日，她自己也成了一股強大的勢力。我並不認為她完全比得上她昔日的導師 Mondain，但儘管如此，她依然是不容小覷的強者。") -- Was strings[0x1F8A]
        add_dialogue("而且你確實辦到了，帶著那把快劍 Enilno。這般壯舉多半會讓人傳唱一整個紀元。」他壓低聲音補了一句：「哪怕只有 Iolo 一個人會唱。」") -- Was strings[0x2028]
        if false then -- TODO: callis 000E(40, 465, objectref)
            add_dialogue("Iolo 露出一臉憤慨說道：「失禮了，閣下。但請你明白，頌揚聖者的歌謠至今仍迴盪在不列顛尼亞每一間最上等的酒館裡。」") -- Was strings[0x20E6]
            add_dialogue("「這可真是個令人生疑的殊榮啊。」法師的嘴角微微揚起一抹淡笑。") -- Was strings[0x2195]
            add_dialogue("老法師舉起雙手示意和解，讓 Iolo 嘴邊怒氣沖沖的反駁頓時咽了回去。") -- Was strings[0x21FC]
            add_dialogue("「請原諒我的冒犯。你該知道，我幾乎親眼見證過聖者在逆境中所展現的勇氣。") -- Was strings[0x225B]
            add_dialogue("對於黑暗時代的終結者與啟蒙時代的先驅，我心中唯有最崇高的敬意。") -- Was strings[0x22ED]
        end
        add_answer( "Enilno") -- Was strings[0x2367]
        table.remove(answers, table.find(answers, "Minax")) -- Was strings[0x236E]
    elseif answer == "Exodus" then -- Was strings[0x2374]
        add_dialogue("「近來那位存在成了我傾心鑽研的對象。」他興奮得幾乎容光煥發。「沒錯，正是為了此事我才來到這裡。當我在 Lyceaum 時，無意間在一份手稿中讀到一段文字，裡頭提到了火之島。") -- Was strings[0x237B]
        add_dialogue("經過一番深入研究後，我發現名為 Exodus 的存在並未真正被毀滅。它那兩部分與世間相連的介面，只是被切斷了而已。」") -- Was strings[0x245B]
        add_answer( "介面") -- Was strings[0x24FA]
        add_answer( "兩部分") -- Was strings[0x2504]
        table.remove(answers, table.find(answers, "Exodus")) -- Was strings[0x250E]
    elseif answer == "兩部分" then -- Was strings[0x2515]
        add_dialogue("「其中一部分——姑且稱之為牠的心智——被居住在我們腳下、世界另一端國度裡的石像鬼帶走了。他們的文化著實迷人，不過我離題了……」你不禁開始懷疑，這老人家究竟與世隔絕了多久。") -- Was strings[0x251F]
        add_dialogue("他繼續說道：「另一部分則在我這兒。我稱之為黑暗核心，因為少了心智，它幾乎毫無生氣。」他的神情彷彿年輕了幾歲，讓你覺得自己像是在聽一個孩童描述他的新玩具……又或者，是寵物。") -- Was strings[0x2624]
        add_dialogue("「我相信，正是因為心智從核心中抽離，才導致這座島嶼沉入波濤之下。」") -- Was strings[0x270E]
        add_answer( "石像鬼") -- Was strings[0x277B]
        if not v_16 then
            add_answer( "心智") -- Was strings[0x2785]
        end
        if not v_17 then
            add_answer( "黑暗核心") -- Was strings[0x278C]
        end
        table.remove(answers, table.find(answers, "two parts")) -- Was strings[0x2796]
    elseif answer == "介面" then -- Was strings[0x27A0]
        add_dialogue("他神情莫測：「你當年摧毀的那台機器，正是 Exodus 與世間溝通及掌控世界的媒介。") -- Was strings[0x27AA]
        add_dialogue("當機器被毀時，牠的心智便再也無法維繫對黑暗核心的掌控。") -- Was strings[0x282B]
        add_dialogue("我常在想，若是再建構另一個介面，那心智是否會回歸，抑或可能就此再生……」") -- Was strings[0x287F]
        add_dialogue("眼看自己的漫談逐漸導向頗具危險性的結論，他猛地閉上嘴，發出啪的一聲。") -- Was strings[0x28F3]
        if not v_16 then
            add_answer( "心智") -- Was strings[0x2959]
        end
        if not v_17 then
            add_answer( "黑暗核心") -- Was strings[0x2960]
        end
        table.remove(answers, table.find(answers, "interface")) -- Was strings[0x296A]
    elseif answer == "石像鬼" then -- Was strings[0x2974]
        add_dialogue("「真是群有趣的生靈，你或許會稱他們為巴洛魔，但他們絕非史書裡所描繪的那種野獸。") -- Was strings[0x297E]
        add_dialogue("體型較大、生有雙翼的個體天性聰穎且擅長魔法，至於體型較小、無翼的個體，看來則是該族裡的勞工。」") -- Was strings[0x29F2]
        add_dialogue("他轉頭望向你的方向，眼中帶著困惑的神色：「我有種再奇特不過的感覺，彷彿這些話你以前全聽過似的……」Erethian 陷入沉默。") -- Was strings[0x2A80]
        table.remove(answers, table.find(answers, "gargoyles")) -- Was strings[0x2B29]
    elseif answer == "心智" then -- Was strings[0x2B33]
        add_dialogue("「總有一天，我會把研究轉向那個存在。石像鬼已將它安置在一座雕像之中，供奉於他們獻給『勤勉』準則的神殿裡。") -- Was strings[0x2B3A]
        v_16 = true
        table.remove(answers, table.find(answers, "psyche")) -- Was strings[0x2BD8]
    elseif answer == "黑暗核心" then -- Was strings[0x2BDF]
        if false then -- TODO: callis 000E(7, 990)
            add_dialogue("「沒錯，就在這裡。便是置於那座基座上的圓柱體。」他朝黑暗核心的方向示意。") -- Was strings[0x2BE9]
        end
        add_dialogue("「我發現裡頭簡直是蘊藏無數有用知識的寶庫。它唯一的用途似乎就是儲存資訊。") -- Was strings[0x2C58]
        add_dialogue("其中有許多資訊瑣碎得緊，譬如詳盡記述了億萬年前某一天天空的色澤，") -- Was strings[0x2CD0]
        add_dialogue("然而另一些片段，卻記載了操控世界的法門。") -- Was strings[0x2D4B]
        add_dialogue("我甚至從中找到了將我們腳下這座島嶼升起並維持至今的學問。這真是一件非同凡響的神器。」") -- Was strings[0x2D91]
        add_dialogue("他思索片刻，隨即神色緊張地望向你這邊：「在它附近還請務必小心。神器只要到了你身邊，似乎總有個傾向……該怎麼說呢，不翼而飛。」") -- Was strings[0x2E0A]
        v_17 = true
        table.remove(answers, table.find(answers, "Dark Core")) -- Was strings[0x2EB8]
    elseif answer == "Enilno" then -- Was strings[0x2EC2]
        add_dialogue("「啊，這可問到點子上了。自黑暗時代落幕以來，我便未曾聽聞過它的下落。要是我知道它在哪裡就好了。") -- Was strings[0x2EC9]
        add_dialogue("據傳那是一件威力強大的魔法寶物。你當時也覺得如此嗎？」他發問時微微歪過了頭。") -- Was strings[0x2F4B]
        v_18 = false -- TODO: call 090AH
        if v_18 then
            add_dialogue("「是啊，遺失如此一件古老遺物實屬可惜。或許假以時日它會再度現世。這類物件總會在最出人意料的時刻浮出水面。」") -- Was strings[0x2FC2]
        else
            add_dialogue("「沒有嗎？當初用它來收拾女巫 Minax 時，看來倒是順手得很呢。不過我想，也只有拙劣的吟遊詩人才會怪罪自己的樂器。」他朝你的方向狡黠地眨了眨眼。") -- Was strings[0x305E]
        end
        table.remove(answers, table.find(answers, "Enilno")) -- Was strings[0x311D]
    elseif answer == "永生寶石" then -- Was strings[0x3124]
        add_dialogue("那雙乳白色的眼眸如兩顆彈珠般朝你閃爍著微光：「啊，沒錯。不過你對那件小玩意兒可是再清楚不過了。") -- Was strings[0x3137]
        add_dialogue("畢竟，正是你將它擊碎成片，才會在 Blackthorn 領主攝政期間給你添了那麼多麻煩。") -- Was strings[0x31A9]
        add_dialogue("它的力量如此強大，即使在碎裂的狀態下，魔力依然不斷流淌。失去如此神器真是可惜。」他彷彿突然想起自己正在跟誰說話，隨即改口道：「不過，我想這總比讓 Mondain 到處惹是生非好得多。」") -- Was strings[0x3228]
        table.remove(answers, table.find(answers, "Gem of Immortality")) -- Was strings[0x3323]
    elseif answer == "頭骨" then -- Was strings[0x3336]
        add_dialogue("「似乎有某個人，」他戲劇性地停頓了一下，「不小心讓那東西掉進火山裡了……」他臉上的苦笑拆穿了他故作隨意的語氣。") -- Was strings[0x333C]
        table.remove(answers, table.find(answers, "skull")) -- Was strings[0x33BB]
    elseif answer == "惡魔之鏡" then -- Was strings[0x33C1]
        add_dialogue("「啊，原來你已經見過那個愛吹牛的老傢伙了。說真的，我覺得擺脫那頭累贅的怪物對我更有好處，不過他有時倒也派得上用場。要不是他整天抱怨連連，也許我和他還能相處得更融洽些。」") -- Was strings[0x33CF]
        add_answer( "釋放") -- Was strings[0x34B4]
        add_answer( "抱怨") -- Was strings[0x34B9]
        table.remove(answers, table.find(answers, "daemon mirror")) -- Was strings[0x34C1]
    elseif answer == "抱怨" then -- Was strings[0x34D7]
        add_dialogue("「這可是他最愛的消遣。他又是哀求、又是懇求、又是威脅，要我把他從那面愚蠢的鏡子裡放出來。相信我，要是能做得到，我早就這麼做了。」Erethian 佈滿皺紋的臉上流露出懊惱之色。") -- Was strings[0x34D7]
        table.remove(answers, table.find(answers, "whining")) -- Was strings[0x359B]
    elseif answer == "釋放" then -- Was strings[0x35A3]
        add_dialogue("「他想要那件特別的小玩意兒。我曾經擁有他夢寐以求的那顆寶石，但我看他一旦拿到手，恐怕也不會太開心。我試過告訴他，那只會把他關進一個更方便移動的牢籠裡，可惜啊，他的腦袋簡直像石頭一樣頑固。」") -- Was strings[0x35A8]
        add_answer( "牢籠") -- Was strings[0x3696]
        table.remove(answers, table.find(answers, "free")) -- Was strings[0x369B]
    elseif answer == "牢籠" then -- Was strings[0x36A0]
        add_dialogue("「正是如此。Arcadion 企圖統治不列顛尼亞，並深信那顆寶石能賦予他在這裡施展力量的能力。然而事實上，乙太寶石的作用恰恰相反——持有寶石之人，反倒能掌控他的力量。」") -- Was strings[0x36A5]
        add_answer( "乙太寶石") -- Was strings[0x379B]
        table.remove(answers, table.find(answers, "jail")) -- Was strings[0x37A5]
    elseif answer == "乙太寶石" then -- Was strings[0x37B4]
        add_dialogue("「那顆寶石被一頭脾氣暴躁的母龍從我這兒偷走了。她一路轟開城牆闖進這座城堡，伏擊了守護原則神殿的魔像，接著在前往勇氣試煉的途中，還毀了一扇好端端的密門。我真想親眼看看她是怎麼硬擠過自己撞出來的那個洞——那洞口對她那樣龐大的身軀來說，簡直小得可憐。」老法師那雙乳白色的眼眸裡閃爍著強忍的笑意。") -- Was strings[0x37B4]
        add_answer( "勇氣試煉") -- Was strings[0x393F]
        add_answer( "原則神殿") -- Was strings[0x394F]
        add_answer( "魔像") -- Was strings[0x3963]
        table.remove(answers, table.find(answers, "Ether Gem")) -- Was strings[0x396A]
    elseif answer == "魔像" then -- Was strings[0x397B]
        add_dialogue("「嗯……是的。那對人形的魔法造物原本負責守衛原則神殿，但唉，當巨龍襲擊城堡時，其中一尊不幸被落石擊毀。另一尊便抱起他的……呃，姑且稱之為兄弟吧，帶著他穿過傳送門前往仁愛試煉了。」") -- Was strings[0x397B]
        add_answer( "仁愛試煉") -- Was strings[0x3AA9]
        table.remove(answers, table.find(answers, "golems")) -- Was strings[0x3AB6]
    elseif answer == "原則神殿" then -- Was strings[0x3AD1]
        add_dialogue("「神殿就在大廳後方門後。你在那裡會見到三尊雕像，各自供奉著不列顛王在啟蒙時代之初所立下的一項原則。」他壓低聲音神秘兮兮地補上一句：「是有點古板無趣，不過拿來掛斗篷倒是挺好用的。」") -- Was strings[0x3AD1]
        table.remove(answers, table.find(answers, "Shrine of Principle")) -- Was strings[0x3BEA]
    elseif answer == "仁愛試煉" then -- Was strings[0x3C0B]
        add_dialogue("「我還沒機會好好察看那件稀奇玩意兒，不過你大可隨意仔細端詳。」他笑得就像一位正要送禮物給孫兒的老爺爺。") -- Was strings[0x3C0B]
        table.remove(answers, table.find(answers, "Test of Love")) -- Was strings[0x3CAF]
    elseif answer == "勇氣試煉" then -- Was strings[0x3CBC]
        if false then -- TODO: is_player_female()
            v_19 = "女英雄的" -- Was strings[0x3CCC]
        else
            v_19 = "英雄的" -- Was strings[0x3CD6]
        end
        add_dialogue("「我想這是不列顛王當年設下的機關，為的是考驗……」他朝你的方向比了比，「一位美德兼備的 " .. v_19 .. " 戰鬥能力與勇氣。不過，城堡後方的雕像能為你詳述這些試煉。」Erethian 神秘地微笑著。") -- Was strings[0x3CDD] .. v_19 .. strings[0x3D4D]
        table.remove(answers, table.find(answers, "Test of Courage")) -- Was strings[0x3DDD]
    elseif answer == "惡魔寶石" then -- Was strings[0x3DF8]
        add_dialogue("「這麼說……你把 Arcadion 收作僕從了。能擺脫他沒完沒了的抱怨真是太好了。但願你會覺得他像我當初一樣『派得上用場』。」你不太確定，但他的話聽起來簡直像句詛咒。") -- Was strings[0x3DF8]
        if false then -- TODO: GetContainerItems
            add_dialogue("寶石的光芒變得更加耀眼，「總算不用再見到你這老頭子，我也高興得很。也許在來世，我會成為你的主人，而你將淪為奴隸。」惡魔發出一陣令人毛骨悚然的低笑。") -- Was strings[0x3ECB]
            add_dialogue("Erethian 聽到惡魔的聲音時似乎微震了一下，但隨即恢復了鎮定。「我看未必吧，惡魔。我可不確定真有什麼辦法能讓你從那顆小寶石裡出來。」年邁法師的神情令人捉摸不透。*") -- Was strings[0x3F88]
        end
        table.remove(answers, table.find(answers, "daemon gem")) -- Was strings[0x407F]
    elseif answer == "惡魔之刃" then -- Was strings[0x4097]
        add_dialogue("「看來你並沒有聽進我的警告。唉，我將永遠為你感到惋惜。那麼，闇影之刃的主人兼奴隸啊，你找我有何貴幹？」") -- Was strings[0x4097]
        set_flag(0x0339, true)
        table.remove(answers, table.find(answers, "daemon blade")) -- Was strings[0x4137]
    elseif answer == "告辭" then -- Was strings[0x4144]
        if not get_flag(0x0338) then
            add_dialogue("「再會了，祝你好運……你會需要它的。」老法師壓低聲音竊笑，彷彿正在暗自取樂，而那笑柄十有八九正是你。*") -- Was strings[0x4148]
        else
            add_dialogue("「再會了，祝你好運……」Erethian 的語氣聽起來充滿真摯的同情。") -- Was strings[0x41DC]
        end
        answers = {}
        print("Answers set to: ", table.concat(answers, ", "))
        return
    end
    print("Answers after answer handling: ", table.concat(answers, ", "))
    answer = nil

    ::lbl_0929::
    if v_14 then
        -- TODO: calle 0696H (blindness annoyance)
    end
    if v_15 then
        -- TODO: calle 069AH (black sword follow-up)
    end

    ::lbl_093E::
    return
end