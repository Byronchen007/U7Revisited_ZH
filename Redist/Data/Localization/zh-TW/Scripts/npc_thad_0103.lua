--- Best guess: Handles dialogue with Thad, a zealous warrior in Yew, who is hostile to Fellowship members, discussing his quest to destroy the Fellowship, save his enchanted sister Millie, and his knowledge of Yew's hunters.
function npc_thad_0103(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(103)
        var_0000 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        if var_0000 then
            var_0001 = get_npc_name(103) --- Guess: Gets object ref
            add_dialogue("這名男子對你怒目而視。「你竟戴著那群最卑劣之徒——友誼會的徽章。受死吧！」")
            set_alignment(2, var_0001) --- Guess: Initiates combat
            set_schedule_type(0, var_0001) --- Guess: Sets object behavior
            abort()
        end
        var_0002 = get_lord_or_lady()
        var_0003 = false
        if not get_flag(321) then
            add_dialogue("眼前的男子仔細打量著你，隨即擺出充滿敵意的架式。")
            set_flag(321, true)
        else
            add_dialogue("「日安， " .. var_0002 .. "。」Thad 冷冷地說道。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("他盯著你看了片刻。「Thad 是我的名字， " .. var_0002 .. ".\"")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「職業？我可沒空去找什麼工作。我正肩負重任，要清除這片土地上的禍害！」")
                add_answer({"禍害", "重任"})
            elseif var_0004 == "重任" then
                add_dialogue("「我已將畢生奉獻給這項使命，沒有任何事物能阻擋我，就算是 Batlin 也一樣。」")
                remove_answer("重任")
                add_answer("Batlin")
            elseif var_0004 == "Batlin" then
                add_dialogue("「他就是那個受詛咒的組織——友誼會的首領！」")
                if not var_0003 then
                    add_answer("友誼會")
                end
                remove_answer("Batlin")
            elseif var_0004 == "禍害" then
                add_dialogue("「你一定聽過友誼會吧，那是一個極其邪惡骯髒的組織。它甚至已經滲透進這片美麗的 Yew 森林了！」")
                add_answer("Yew")
                if not var_0003 then
                    add_answer("友誼會")
                end
                remove_answer("禍害")
            elseif var_0004 == "友誼會" then
                add_dialogue("「我對他們的勾當所知不多，但我知道他們行事毫無道德底線。他們綁架了我心愛的妹妹 Millie，並對她施展了蠱惑法術。如今她過著與他們一樣的生活。我已立誓要破除這道邪惡的咒語，若有必要，我甚至不惜將整個組織斬草除根！」")
                add_dialogue("「我想，你應該也肩負著類似的使命吧。是嗎？」")
                var_0004 = select_option()
                if var_0004 then
                    add_dialogue("「太好了。」他握住你的手。「你果然是位可敬的戰士， " .. var_0002 .. ".\"")
                else
                    add_dialogue("「不是？」他似乎真的感到驚訝。「那麼，或許你可以考慮用你自己的方式來協助我的使命。」")
                    var_0005 = select_option()
                    if var_0005 then
                        add_dialogue("「正合我意。你真是一位值得敬重的戰士。」")
                    else
                        add_dialogue("「你算哪門子的惡徒？趁我還沒決定親手了結你這悲慘的性命之前，趕緊從我眼前滾開！」")
                        abort()
                    end
                end
                var_0003 = true
                remove_answer("友誼會")
            elseif var_0004 == "Yew" then
                add_dialogue("「我熟悉這片土地，但對這裡的人不太了解，沒什麼有用的消息能告訴你。」他沉吟了片刻。「也許我能幫上一點小忙。我知道有兩位獵人有時會在這一帶出沒。一位是手持長矛的女子，另一位則是名弓箭手。我所能告訴你的就只有這些了。」")
                remove_answer("Yew")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「願你的努力終成正果， " .. var_0002 .. ".\"")
    elseif eventid == 0 then
        abort()
    end
end