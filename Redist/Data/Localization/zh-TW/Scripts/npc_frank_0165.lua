--- Best guess: Manages Frank's dialogue, a fox critiquing the player's hygiene and companions, likely for humorous interaction.
function npc_frank_0165(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(165)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(519) then
            add_dialogue("「吾以為汝之問題實屬過多。」")
            var_0002 = true
        else
            add_dialogue("汝見一隻以後腿直立的狐狸，正目不轉睛地盯著汝看。")
            set_flag(519, true)
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾名為 Frank，乃誠實之道的虔誠追隨者。」牠微微鞠了一躬。")
                remove_answer("姓名")
                if not var_0002 then
                    add_dialogue("「那麼，汝又為何人？」")
                    add_answer({"不願透露", var_0000})
                end
            elseif answer == var_0000 then
                add_dialogue("「汝能如實相告實乃佳事。人與人相交，自當以誠相待。順帶一提，汝之嗓音實在太過沙啞刺耳了。」")
                remove_answer({var_0000, "不願透露"})
            elseif answer == "不願透露" then
                add_dialogue("「吾甚遺憾汝竟連姓名都不願坦誠相告。」牠聳了聳肩。「順帶一提，汝之嗓音實在太過沙啞刺耳了。」")
                remove_answer({var_0000, "不願透露"})
            elseif answer == "職業" then
                add_dialogue("「吾，」牠說道，「正踏上一場探索之旅。一場追尋誠實的旅程。」牠嗅了嗅空氣，隨後轉向汝。「順帶一提，若汝能勤加沐浴，或許會多結交些朋友。」")
                add_answer({"朋友", "沐浴"})
            elseif answer == "沐浴" then
                add_dialogue("「正是，意即『去洗個澡』。吾必須直言相告，汝身上實在臭氣沖天！」")
                remove_answer("沐浴")
            elseif answer == "朋友" then
                add_dialogue("「說起汝之友人，吾曾聽聞汝之同伴 Dupre 是個嗜酒如命的醉鬼。」")
                var_0003 = npc_id_in_party(4)
                if var_0003 then
                    second_speaker(4, 0, "「喂，吾可不認為——」")
                end
                add_dialogue("「不錯，據吾所聞，那位 Dupre 一見到裝滿……隨便什麼酒的酒杯，便毫無自制力可言。」「老實說，汝挑選同伴的眼光整體而言著實堪憂。」")
                add_answer("同伴")
                remove_answer("朋友")
            elseif answer == "同伴" then
                add_dialogue("「吾甚欣慰汝有此一問， " .. var_0001 .. "。汝之友人 Iolo 販售弓箭的要價實在太過昂貴。或許汝該找他好好談談。」")
                var_0004 = npc_id_in_party(1)
                if var_0004 then
                    second_speaker(1, 0, "「太貴？汝此言何意，什麼太——」")
                end
                add_dialogue("「他的弓與弩，品質根本配不上他所索取的金幣。」牠退後了一步。「天哪！汝之口氣簡直能燻暈一頭牛。汝真該好好照料自己的牙齒，否則同伴遲早會離汝而去。」")
                add_answer("牙齒")
                remove_answer("同伴")
            elseif answer == "牙齒" then
                add_dialogue("「那便是汝口氣如此薰人的緣由。自從上次汝之同伴 Shamino 臨陣怯戰逃跑以來，吾便未曾見過這般蠟黃之色。」")
                var_0005 = npc_id_in_party(3)
                if var_0005 then
                    second_speaker(3, 0, "「汝定是瘋了！」Shamino 轉向汝。「這無賴非得好好教訓一頓不可。」")
                    add_dialogue("「還有汝之友人 Shamino， " .. var_0000 .. "，性情實在相當暴戾好戰。」")
                    add_answer("好戰")
                end
                add_dialogue("「還有，」牠頓了頓，湊近仔細端詳汝的臉龐，「吾從未察覺汝之鼻頭竟如此碩大。空氣竟夠汝呼吸，實乃奇事一樁。」")
                add_answer("鼻子")
                remove_answer("牙齒")
            elseif answer == "好戰" then
                add_dialogue("「正是，好戰、好鬥、易怒之意。若汝連這都不懂，吾想汝實應多加充實詞彙。汝未免太過孤陋寡聞了。」")
                add_answer("孤陋寡聞")
                remove_answer("好戰")
            elseif answer == "孤陋寡聞" then
                add_dialogue("「相信吾， " .. var_0001 .. "，汝實在過於無知，尚不足與吾爭辯。」")
                if var_0003 then
                    second_speaker(4, 0, "「噢，這實在太過分了！」")
                end
                remove_answer("孤陋寡聞")
            elseif answer == "鼻子" then
                add_dialogue("「實乃碩大無比，且毫無美感可言。」")
                remove_answer("鼻子")
            elseif answer == "告辭" then
                add_dialogue("「汝簡直粗魯如豬彘。如此唐突中斷談話，實非禮數。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end