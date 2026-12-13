--- Best guess: Manages Finnigan's dialogue, overseeing the Trinsic murder investigation, password, and town details, with flag-based progression.
function npc_finnigan_0012(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000D
    debug_print("Starting function 040C - Finnigan")
    if eventid ~= 1 then
        if eventid == 0 then
            var_000C = get_schedule_type(get_npc_name(12))
            var_000D = random2(4, 1)
            if var_000C == 11 then
                if var_000D == 1 then
                    var_000E = "「真是折騰的一天……」"
                elseif var_000D == 2 then
                    var_000E = "「日復一日，又是一枚金幣入袋……」"
                elseif var_000D == 3 then
                    var_000E = "「我來搜查這一帶……」"
                elseif var_000D == 4 then
                    var_000E = "「我這把老骨頭可經不起這種折騰……」"
                end
                bark(12, var_000E)
            else
                utility_npc_random_bark_1070(12)
            end
        end
        add_dialogue("市長向你點了點頭，便繼續忙自己的事去了。")
        return
    end

    start_conversation()
    var_0000 = get_lord_or_lady()
    var_0001 = get_player_name()
    var_0002 = get_flag(1)
    var_0003 = is_player_female()
    if get_flag(90) and not get_flag(72) then
        if ask_yes_no("「你仔細搜查過馬廄了嗎？」") then
            if(get_flag(60)) then
                var_0005 = ask_multiple_choice({"「你發現了什麼？」", "一具屍體", "一個水桶", "再看看", "一把鑰匙"})
            else
                var_0005 = ask_multiple_choice({"「你發現了什麼？」", "一具屍體", "一個水桶", "再看看"})
            end
            if var_0005 == "一把鑰匙" then
                if not var_0002 then
                    add_dialogue("「嗯，一把鑰匙。或許你去問問 Christopher 的兒子，他可能知道這鑰匙是做什麼用的。」")
                else
                    add_dialogue("「去問問 Spark 吧，他或許知道些什麼。」")
                end
                set_flag(72, true)
            elseif var_0005 == "一具屍體" then
                add_dialogue("「那我知道！你『還』發現了什麼？聖者，你應該再去查看一次！」")
                return
            elseif var_0005 == "一個水桶" then
                add_dialogue("「是的，顯然裡面盛滿了可憐的 Christopher 自己的鮮血。但現場肯定還有其他線索能為我們指出兇手的下落——聖者，你應該再去仔細查看一番。」")
                return
            elseif var_0005 == "再看看" then
                add_dialogue("「你應該再去查看一次，『聖者』！」")
                return
            end
        else
            add_dialogue("「那就快去吧，查完再來找我說話！」")
            return
        end
    elseif get_flag(89) then
        if(ask_yes_no("「嗯。關於調查這起謀殺案的委託，你重新考慮過了嗎？」")) then
            add_dialogue("「太好了。看來你果然就是真正的聖者！」")
            set_flag(89, false)
            quest_murder_investigation_0899()
        else
            add_dialogue("「那就留給我們自己的鎮民去解決吧。」")
            if(npc_id_in_party(1)) then
                second_speaker(1, 0, "「聖者！我真為你感到羞愧！你應該再三考慮！」")
            end
            return
        end
    elseif not get_flag(76) then
        --halt_scheduled(objectref)
        --set_schedule_type(12, 11)
        add_dialogue("你看見一位中年貴族。")
        set_flag(76, true)
        var_0006 = get_flag(1)
        if not var_0006 then
            add_dialogue("「Iolo！這位陌生人是誰？」")
            second_speaker(1, 0, "「這正是聖者啊！」 Iolo 自豪地宣告。「你敢相信嗎？容我為你們介紹！這位是本鎮市長 Finnigan，而這位則是 " .. var_0001 .. "，聖者本人！」")
            if var_0003 then
                second_speaker(1, 0, "「我簡直不敢相信她真的在這裡！」")
            else
                second_speaker(1, 0, "「我簡直不敢相信他真的在這裡！」")
            end
            add_dialogue("市長上下打量著你，不確定是否該相信 Iolo 的話。他狐疑地望向 Iolo。")
            second_speaker(1, 0, "「我向你發誓，這真的是聖者！」")
        else
            add_dialogue("「我聽說你就是聖者，但我不太確定自己是否該相信這件事。")
        end
        add_dialogue("市長再次打量著你，彷彿在審視你臉上的每一個毛孔。終於，他露出了微笑。")
        add_dialogue("「歡迎來到此地，聖者。」")
        add_dialogue("然而轉瞬之間， Finnigan 的臉色變得嚴肅起來。")
        add_dialogue("「鎮上發生了一起駭人聽聞的謀殺案。若你真是聖者，或許你能幫我們偵破此案。若由你接手調查此事，我也會安心許多。")
        var_0005 = ask_yes_no("只要你能查出兇手的姓名，必當獲得豐厚的酬勞。你願意接下這樁委託嗎？」")
        if var_0005 then
            var_0007 = get_flag(11)
            if not var_0007 then
                add_dialogue("「在場的 Petre 對這整件事略知一二。」")
                second_speaker(11, 0, "那名農夫插嘴說道：「今早是我發現可憐的 Christopher 和石像鬼 Inamo 的。」")
            else
                add_dialogue("「管理馬廄的 Petre 在今天清晨發現了可憐的 Christopher 與 Inamo。」")
            end
            var_0006 = ask_yes_no("市長接著問道：「你搜查過馬廄了嗎？」")
            if var_0006 then
                if(get_flag(60)) then
                    var_000D = ask_multiple_choice({"「你發現了什麼？」", "一具屍體", "一個水桶", "再看看", "一把鑰匙"})
                else
                    var_000D = ask_multiple_choice({"「你發現了什麼？」", "一具屍體", "一個水桶", "再看看"})
                end
                if var_000D == "一把鑰匙" then
                    if not var_0002 then
                        add_dialogue("「嗯，一把鑰匙。或許你去問問 Christopher 的兒子，他可能知道這鑰匙是做什麼用的。」")
                else
                    add_dialogue("「去問問 Spark 吧，他或許知道些什麼。」")
                end
                set_flag(72, true)
                elseif var_000D == "一具屍體" then
                add_dialogue("「那我知道！你『還』發現了什麼？聖者，你應該再去查看一次！」")
                return
            elseif var_000D == "一個水桶" then
                add_dialogue("「是的，顯然裡面盛滿了可憐的 Christopher 自己的鮮血。但現場肯定還有其他線索能為我們指出兇手的下落——聖者，你應該再去仔細查看一番。」")
                return
            elseif var_000D == "再看看" then
                add_dialogue("「你應該再去查看一次，『聖者』！」")
                return
            end
                return
            else
                add_dialogue("「那就快去吧，查完再來找我說話！」")
                end
                return
        else
            add_dialogue("「哼，那你就不可能是真正的聖者！」")
            set_flag(89, true)
            return
        end
    else
        add_dialogue("「有什麼事嗎，聖者？」 Finnigan 問道。")
    end
    add_answer({"告辭", "謀殺案", "職業", "姓名"})
    if get_flag(91) then
        add_answer("報告")
    end
    if get_flag(63) then
        add_answer({"Klog", "友誼會"})
    end
    if get_flag(66) and not get_flag(61) then
        add_answer("口令")
    end
    if get_flag(69) and not get_flag(68) then
        add_answer("請現在付我酬勞")
    end
    while true do
        coroutine.yield(0)
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我的名字是 Finnigan。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是 Trinsic 的市長，打從三年前來到這裡後便一直擔任此職。」")
            add_answer("Trinsic")
        elseif answer == "Trinsic" then
            var_0008 = var_0003 and "出自一名自稱是聖者的女子之手。" or "出自一名自稱是聖者的男子之手。"
            add_dialogue(
            "「Trinsic 曾是榮譽之城。我想現在依然是。我們的榮譽符文在多年前就被取走了 " ..
            var_0008 )
            add_dialogue(
                "我想它如今安放在 Britain 的皇家博物館裡，而那座空蕩蕩的基座至今仍留在城鎮中央。")
            add_dialogue(
            "我覺得這正好象徵著這座城鎮本身。它變得相當空虛——缺乏人煙、生氣，也失去了榮譽。真是令人感傷啊。」")
            add_dialogue("「當然，接著還發生了這起謀殺案。我們已經暫時封鎖城門，進出城鎮都必須說出口令。」")
            remove_answer("Trinsic")
            add_answer("口令")
        elseif answer == "請現在付我酬勞" then
            add_dialogue("「當然， " .. var_0001 .. "。這是你的金幣。」")
            var_0009 = add_party_items(true, 359, 359, 644, 100)
            if not var_0009 then
                add_dialogue("「喔，很抱歉， " .. var_0001 .. "。你還是拿不動這筆數目。你晚點再來找我吧。」")
            else
                add_dialogue("「拿去吧。」")
                set_flag(69, false)
                set_flag(68, true)
            end
            remove_answer("請現在付我酬勞")
        elseif answer == "謀殺案" then
            if not get_flag(61) then
                add_dialogue(
                    "「像這樣的罪行在 Trinsic 從未發生過。我真不敢相信 Christopher 和 Inamo 會遭遇這種事。")
                add_dialogue(
                "請務必在鎮上四處走走看看！若你能向我匯報調查進展，我將感激不盡。記得向鎮上的每個人打聽這起謀殺案。")
                add_dialogue("與 Christopher 的兒子談過之後，接下來你或許可以去找 Gilberto 聊聊，他是昨晚在碼頭執勤的守衛。」")
                add_dialogue("市長猶豫了一下，隨即湊近身子壓低聲音說道。")
                add_dialogue("「老實說，我以前見過類似的手法。大概是在四年前的 Britain。」")
                add_answer({"報告", "Britain", "Inamo", "Christopher", "Gilberto"})
                set_flag(91, true)
                remove_answer("謀殺案")
            else
                add_dialogue("「希望你在謀殺案的調查上有所進展。」")
            end
        elseif answer == "Britain" then
            add_dialogue(
            "「那是在我來到 Trinsic 之前的事。當時發生了一起作案特徵極為相似的謀殺案，一具屍體被發現遭人殘忍肢解，手法跟可憐的 Christopher 一模一樣。")
            add_dialogue("那看起來就像是一場儀式性的殺戮。我敢打賭，當年犯下那起謀殺案的傢伙，正是這次命案背後的真兇。」")
            remove_answer("Britain")
        elseif answer == "兒子" then
            add_dialogue("「Christopher 的兒子名叫 Spark。他們的屋子就在城鎮西北區。」")
            remove_answer("兒子")
        elseif answer == "Gilberto" then
            add_dialogue(
            "「他今天清晨從背後遭到襲擊，被打得不省人事。早班守衛 Johnson 發現他時他已經昏迷了。")
            add_dialogue("他目前正在鎮西側的治療師 Chantu 家中休養。」")
            remove_answer("Gilberto")
            add_answer({"Chantu", "Johnson"})
        elseif answer == "Chantu" then
            add_dialogue("「他是我們鎮上的治療師，在這裡行醫多年了，是個好人。」")
            remove_answer("Chantu")
        elseif answer == "報告" then
            if get_flag(68) then
                add_dialogue("「我對你的報告很滿意。聖者，請繼續你的調查吧。」")
            elseif not get_flag(93) then
                var_000A = ask_yes_no("「你準備好回答一些關於調查進度的問題了嗎？」")
                if var_000A then
                    set_flag(93, true)
                    utility_finnigan_report()
                else
                    add_dialogue("「喔。那好，請繼續你的調查吧。」")
                end
            else
                var_000B = ask_yes_no("「我們要繼續你的報告嗎？」")
                if var_000B then
                    utility_finnigan_report()
                else
                    add_dialogue("「喔。那好，請繼續你的調查吧。」")
                end
            end
            remove_answer("報告")
        elseif answer == "友誼會" then
            add_dialogue("「喔，他們是一群非常熱心助人的團體。他們的分會就在我辦公室東邊。真是群極為樂觀的人。」")
            remove_answer("友誼會")
        elseif answer == "Klog" then
            add_dialogue("「他是友誼會分會的負責人，是個和善的人。」")
            remove_answer("Klog")
        elseif answer == "Johnson" then
            add_dialogue("「他現在大概就在碼頭那邊。」")
            remove_answer("Johnson")
        elseif answer == "Christopher" then
            add_dialogue(
                "「Christopher 是鎮上的鐵匠。他與兒子同住在城鎮西北角——唉，該說『曾住』在那裡。鐵匠鋪則位於西南角。")
            add_dialogue("Christopher 絕非富裕之人——他賺的錢勉強只夠養活自己和兒子。但他確實熱愛自己的工作。」")
            remove_answer("Christopher")
            add_answer("兒子")
        elseif answer == "Inamo" then
            add_dialogue(
            "「據我所知，那名石像鬼 Inamo 平時睡在馬廄裡。我記得他幾個月前才從 Terfin 移居到這裡。")
            add_dialogue("看來他只是純粹倒楣，撞見了蓄意行兇的歹徒才慘遭毒手。」")
            remove_answer("Inamo")
        elseif answer == "口令" then
            if get_flag(68) and not get_flag(61) then
                add_dialogue("「喔，你現在想知道口令了嗎？」")
                if ask_yes_no() then
                    -- The original asked copy-protection questions here; the report counts as proof.
                    add_dialogue("「太好了！我現在毫無疑問了，你正是那位貨真價實的聖者！」")
                    add_dialogue("「喔——我差點忘了！進出這座城鎮的口令是『Blackbird』！」")
                    set_flag(61, true)
                    utility_set_party_quest_prop8_1041(100)
                    return
                else
                    add_dialogue("市長聳了聳肩，像看著瘋子般盯著你。")
                    return
                end
            else
                add_dialogue("「等你向我匯報調查進展後，我再把口令告訴你。」")
                add_answer("報告")
                set_flag(66, true)
            end
            remove_answer("口令")
        elseif answer == "告辭" then
            clear_answers()
            break
        end
    end
end