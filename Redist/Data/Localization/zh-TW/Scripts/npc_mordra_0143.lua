--- Best guess: Manages Mordra's dialogue, a ghostly healer and mage in Skara Brae, providing instructions to destroy Horance the Liche using a Soul Cage, with flag-based interactions about ingredients, the Well of Souls, and town history.
function npc_mordra_0143(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
        return
    end

    start_conversation()
    switch_talk_to(143)
    var_0000 = get_lord_or_lady()
    var_0001 = get_player_name()
    var_0002 = false
    var_0003 = false
    var_0004 = false
    var_0005 = false
    var_0006 = get_schedule_time() -- part of the day (0-7)
    var_0007 = false
    var_0008 = false
    var_0009 = get_schedule_type(143)
    if not get_flag(439) then
        add_dialogue("這名年邁且宛如幽魂的老婦人哼著古老的民謠曲調，朝你露出微笑。她那模樣讓人不由得想起每個人記憶中的祖母。~~顯然，她對你的存在並非毫無察覺。然而當你開口向她說話時，你的話語卻彷彿石沉大海。她困惑地愣了片刻，接著雙臂擺出施法的手勢。你認出那些咒文正是某種 Seance 法術的變體。")
        set_flag(439, true)
    end
    if not get_flag(426) and (var_0006 == 0 or var_0006 == 1) then
        if var_0009 == 14 then
            add_dialogue("這名年邁如幽魂般的婦人看起來十分怪異。她雙眼睜著，卻似乎並未清醒，至少對周遭環境毫無意識。")
            return
        elseif var_0009 ~= 16 then
            add_dialogue("「很抱歉， " .. var_0000 .. "。請別見怪，但在我們繼續交談前，我必須先歇息一會。感謝你的耐心，年輕人。」她轉過身去，顯得十分疲憊。")
            return
        end
    end
    if not get_flag(464) and get_flag(448) then
        add_answer("材料")
    end
    var_000A = get_party_members()
    if get_item_flag(get_npc_name(144), 6) then
        npc_mordra_rowena_dialogue_0961()
    end
    if get_item_flag(get_npc_name(147), 6) then
        npc_mordra_mayor_argument_0962()
    end
    if get_flag(408) then
        add_answer("犧牲")
    end
    var_000B = false
    var_000C = false
    if not get_flag(456) then
        add_dialogue("「你好， " .. var_0000 .. "。你可以稱我為 Mordra 夫人。」她仔細端詳著你。~~「而你必定就是 " .. var_0001 .. "，也就是聖者了。」她徹底打量了你一番。")
        set_flag(456, true)
    else
        add_dialogue("「再次向你問好， " .. var_0001 .. ".\"")
        var_0008 = true
    end
    var_000D = get_avatar_ref()
    var_000E = find_nearest(25, 400, var_000D)
    if var_000E == 0 then
        var_000E = find_nearest(25, 414, var_000D)
    end
    if var_000E ~= 0 then
        var_000F = 0
        var_000F = var_000E
        utility_resurrect_1055(var_000E, var_000F)
        var_0002 = true
    end
    for var_0010 in ipairs(var_000A) do
        clear_item_flag(var_0010, 8)
        utility_compare_str_mana_0959(var_0010)
    end
    add_dialogue("她舉起雙臂，你看見她手中握著一枚生命十字。她雙唇流瀉出你依稀認得的詞句，生命十字隨即綻放出明亮的光芒。她停止吟唱後，生命十字也隨之暗淡下來。在探查完你的狀況後，她說道：「啊，很高興看到世間對你尚算寬厚。請問我能如何為你效勞，有德之人啊？」")
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(424) and not get_flag(426) then
        add_answer("製作牢籠")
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
            add_dialogue("她對你微笑道：「你還真是健忘呢， " .. var_0001 .. "。正如我曾告訴過你的，我的名字是 Mordra。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「在那場摧毀鎮民生活的大火發生前，我是這座城鎮的治療師。我也曾涉獵過一段時間的秘傳魔法技藝。」她狡黠地對你眨了眨眼。")
            add_answer({"魔法技藝", "大火", "生活"})
        elseif answer == "材料" then
            add_dialogue("「如果我告訴你，你務必得記準確。否則，當初我告訴那個該死的鎮長後所發生的慘劇將會重演。雖然我們這些 Skara Brae 的居民已經沒有性命可輸了，但你的命可是相當寶貴的！~~「用來溶解巫妖的藥劑所需材料為：一瓶隱形藥水、一劑治療藥水，以及一小瓶曼陀羅精華——我在家裡的某處有預留了一瓶。記住，只能加——一瓶——曼陀羅精華！」")
            remove_answer("材料")
        elseif answer == "製作牢籠" then
            remove_answer("製作牢籠")
            add_dialogue("「靈魂牢籠必須以亡靈之力加以賦能。達成此事的方法，是前往黑暗高塔的後方，找到靈魂之井。你必須將牢籠降入井中，受困於此的靈魂便會獻出一小部分自身之力，為其灌注所需的能量。~~「我知道這聽起來有些殘酷，但若想讓他們重獲自由，這便是必要之惡。」她銳利地看著你。~~「下一步是等待至午夜時分，然後將牢籠罩在仰臥著的巫妖身上。那是他在黑暗儀式中吸取鎮民靈魂的時刻。」~~過了片刻，她繼續說道：「最後，你必須將一種魔法配方傾倒在牢籠內的巫妖身上。這份配方正是當初摧毀這座城鎮的同一種物質。~~「在向鍊金術士 Caine 取得它時，務必格外小心。」")
            add_answer({"黑暗儀式", "靈魂之井", "黑暗高塔"})
            if not get_flag(448) then
                add_answer("魔法配方")
            end
            var_0004 = true
        elseif answer == "魔法配方" then
            add_dialogue("「你必須借助 Caine 的協助來調製魔法配方，但我可以告訴你所需的材料。」")
            set_flag(448, true)
            remove_answer("魔法配方")
            add_answer("材料")
        elseif answer == "黑暗高塔" then
            add_dialogue("「黑暗高塔位於 Skara Brae 的西北角。它的構造有些古怪，因為我發現自己的魔法感知極難穿透它。~~在塔內，」她說道，「你將會找到靈魂之井。」")
            remove_answer("黑暗高塔")
            if not var_0007 then
                add_answer("靈魂之井")
            end
            var_0013 = true
        elseif answer == "靈魂之井" then
            var_0007 = true
            add_dialogue("「靈魂之井是一件強大的神器，就位於黑暗高塔之下，巫妖正是從那裡汲取力量。死者的靈魂被囚禁於此，註定要承受 Horance 那貪得無厭的嗜慾所帶來的折磨。」她的臉上流露出痛苦的神情。")
            remove_answer("靈魂之井")
            var_0007 = true
        elseif answer == "黑暗儀式" then
            if not get_flag(426) then
                add_dialogue("Mordra 憤怒地說道：「每當午夜鐘響之際，Skara Brae 的亡靈便會前往黑暗高塔，被用來為 Horance 灌注力量，以延續他那黑暗的存在。其他人在這件事發生時毫無知覺，但我卻能清晰感受到，卻又無力阻止自己。」")
                if not var_0013 then
                    add_answer("黑暗高塔")
                end
            else
                add_dialogue("「即使巫妖已經消逝，我們依然會被牽引至他舉行黑暗儀式的場所。他必定是以某種魔咒誓約束縛了我們，並將其與靈魂之井的力量連結在一起。喔，他真是個狡詐的惡徒。」Mordra 的神情中交織著對這名高明法師的無奈敬意與厭惡。")
                if not var_0007 then
                    add_answer("靈魂之井")
                end
            end
            remove_answer("黑暗儀式")
        elseif answer == "生活" then
            add_dialogue("「你想打聽關於 Skara Brae 鎮民的事嗎？」")
            if var_0008 then
                add_dialogue("「我或許有些關於其他鎮民的新消息能對你有所幫助，」她微笑著補充道。")
            end
            var_0014 = ask_yes_no()
            if var_0014 then
                add_dialogue("「很好， " .. var_0000 .. "。你想了解什麼呢？」")
            else
                npc_mordra_dialogue_0960()
            end
            remove_answer("生活")
        elseif answer == "大火" then
            add_dialogue("「那場火災正是這座城鎮的末日，不過我並不怪罪鍊金術士 Caine。因為當初正是我把這個秘方告訴他的，我確信這秘方定能幫我們除去巫妖 Horance。」")
            remove_answer("大火")
            if not var_0005 then
                add_answer("Caine")
            end
            add_answer("秘方")
            var_000B = true
            var_000C = true
        elseif answer == "秘方" then
            add_dialogue("「那不過是幾樣材料的簡單混合罷了，理應奏效才對。」她的雙眼微微瞇起。~~「我料定是我們那位鎮長 Forsythe 把事情給搞砸了！」")
            remove_answer("秘方")
            if not var_0003 then
                add_answer("鎮長")
            end
        elseif answer == "鎮長" then
            add_dialogue("「那傢伙根本是個笨手笨腳的蠢材。這座島會被毀滅全都是他的錯。我給了他魔法配方中各種藥材的精確份量，結果他卻擅自改口轉述給鍊金術士 Caine。從那場大火的規模來看，我敢肯定他把曼陀羅根的份量報錯了十倍之多。該死的蠢貨！」~~她的眉頭深鎖，看得出這是個她不願多談的話題。")
            var_0003 = true
            remove_answer("鎮長")
            if not var_0005 then
                add_answer("Caine")
            end
        elseif answer == "Caine" then
            add_dialogue("「如今棲息在這裡的人都稱他為『受苦者』。那是因為他正承受著無盡的痛苦，彷彿有灼熱的烈焰不斷舔舐著他的血肉。~~這份痛苦雖出於幻想，但對他而言，卻和你我一樣真實……或者至少，和你一樣真實！」")
            var_0005 = true
            remove_answer("Caine")
        elseif answer == "魔法技藝" then
            add_dialogue("她的雙眼閃爍著調皮的光芒。「如果我把它們全告訴你了，那它們不就不再是秘密了嗎，對吧？」")
            remove_answer("魔法技藝")
        elseif answer == "犧牲" then
            if not get_flag(416) then
                add_dialogue("她起初微笑著，隨即轉為嚴肅。「我已將自己的靈魂與超脫凡塵之境的力量繫在一起。倘若我踏入靈魂之井，整座島嶼乃至大陸的大片疆土都會在魔力迸發中毀於一旦。你難道想讓 Skara Brae 這座城鎮永遠消失嗎？」")
                set_flag(416, true)
            else
                add_dialogue("「你心裡再清楚不過，我辦不到。若你想目睹生靈塗炭的毀滅景象，就只好自己去動手了。」以她這把年紀來說，她轉身離去的動作倒是俐落得很。")
                return
            end
            remove_answer("犧牲")
        elseif answer == "告辭" then
            add_dialogue("「再會了，年輕的 " .. var_0001 .. "。請多保重，但倘若遭遇不測或染上病痛，希望你會回到這裡讓我為你療傷。」當你離去時，她慈祥地微笑著。")
            return
        end
    end
end