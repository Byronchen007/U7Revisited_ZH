--- Best guess: Manages Forbrak's dialogue in Terfin, a gargoyle tavernkeeper aware of local residents and conflicts between shrines and The Fellowship.
function npc_forbrak_0189(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        switch_talk_to(189)
        var_0000 = false
        var_0001 = false
        var_0002 = npc_id_in_party(4)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if var_0002 then
            add_dialogue("「向你問候，人類，」這隻石像鬼對 Dupre 說道。「詢問你的研究進展得如何？」")
            switch_talk_to(4)
            add_dialogue("「喔，進展相當順利呢，我的朋友 Forbrak。」")
            var_0003 = npc_id_in_party(3)
            if var_0003 and not get_flag(590) then
                hide_npc(189)
                switch_talk_to(3)
                add_dialogue("「『什麼』研究？」")
                switch_talk_to(4)
                add_dialogue("「這還用說嗎，呃，你肯定聽過為 Brommer 編纂的著名指南吧！」")
                switch_talk_to(3)
                add_dialogue("「沒錯，我聽過。但要說裡面有詳細介紹各家酒館的指南，那我可真是聞所未聞！」")
                switch_talk_to(4)
                add_dialogue("「嗯，是的，呃，這算是、啊，新企劃。好了，來喝一杯如何！」")
                switch_talk_to(3)
                add_dialogue("「新企劃？我看跟我的屁股一樣老掉牙吧……」Shamino 低聲嘀咕著。")
                hide_npc(3)
            end
            hide_npc(4)
            switch_talk_to(189)
        end
        if not get_flag(590) then
            add_dialogue("在吧檯服務的石像鬼朝你舉起一個大酒杯。")
            set_flag(590, true)
        else
            add_dialogue("「詢問是什麼風把你吹來這間上等酒館的？」Forbrak 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾名 Forbrak。」")
                remove_answer("姓名")
                add_answer("Forbrak")
            elseif answer == "Forbrak" then
                add_dialogue("「在石像鬼的語言中，意指『強壯的手臂』。」")
                add_answer("石像鬼")
                remove_answer("Forbrak")
            elseif answer == "職業" then
                add_dialogue("他張開手掌朝房間四周比劃了一下。")
                add_dialogue("「在暢飲大廳供應美酒與佳餚。」")
                add_answer("買賣")
            elseif answer == "買賣" then
                var_0004 = get_schedule_type(get_npc_name(189))
                if var_0004 == 7 then
                    utility_provisions_purchase_0905()
                else
                    add_dialogue("「懇請你在本店營業時再光臨。」")
                end
            elseif answer == "石像鬼" then
                add_dialogue("「知曉鎮上許多居民的事，也了解一些近來的紛擾。」")
                add_answer({"紛擾", "居民"})
                remove_answer("石像鬼")
            elseif answer == "紛擾" then
                add_dialogue("「只知道兩件事。目睹了神殿與友誼會之間的衝突，也明白無翼者們面臨的掙扎。」")
                add_answer({"無翼與有翼之爭", "神殿與友誼會之爭"})
                remove_answer("紛擾")
            elseif answer == "神殿與友誼會之爭" then
                add_dialogue("「認為這是舊哲學與新思想之間的分歧。料想不會演變成暴力衝突，但建議你去尋訪訓練師與治療師。知道他們觀察敏銳，或許目睹了什麼線索。亦建議你與友誼會的成員談談。」")
                set_flag(572, true)
                remove_answer("神殿與友誼會之爭")
                if not var_0001 then
                    add_answer("訓練師")
                end
                if not var_0000 then
                    add_answer("治療師")
                end
                add_answer("成員")
                set_flag(580, true)
            elseif answer == "成員" then
                add_dialogue("「建議你去和他們的領袖與書記官談談。」")
                add_answer({"書記官", "領袖"})
                remove_answer("成員")
            elseif answer == "無翼與有翼之爭" then
                add_dialogue("「看著無翼的朋友們對自己的處境心懷不滿。心中納悶原因，卻從未過問。去和治療師與訓練師談談吧。如果真有什麼證據，料想他們應該都看在眼裡。」")
                remove_answer("無翼與有翼之爭")
                if not var_0000 then
                    add_answer("治療師")
                end
                if not var_0001 then
                    add_answer("訓練師")
                end
                set_flag(580, true)
            elseif answer == "居民" then
                add_dialogue("「認識許多石像鬼。你想打聽其中幾位的消息嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    add_dialogue("「確信你已經認識我們的領袖了。不知你是否見過 Teregus，或是研習中心的負責人。」")
                    add_dialogue("「若談實際一點的，你或許會需要雜貨商。」他點了點頭。")
                    add_answer({"雜貨商", "Teregus", "研習中心"})
                else
                    add_dialogue("「若你願意，待會再向你介紹他們。」")
                end
                remove_answer("居民")
            elseif answer == "訓練師" then
                add_dialogue("「名為 Inforlem。體格非常強壯。」")
                var_0001 = true
                remove_answer("訓練師")
            elseif answer == "治療師" then
                add_dialogue("「名為 Inmanilem。」")
                var_0000 = true
                remove_answer("治療師")
            elseif answer == "領袖" then
                add_dialogue("「非常友善。名叫 Quan。」")
                remove_answer("領袖")
            elseif answer == "書記官" then
                add_dialogue("「極度嗜血殘暴。」他搖了搖頭。「名為 Runeb，意指『血紅迷霧』。意即他在戰鬥過後只會讓敵人化作那般模樣。」")
                remove_answer("書記官")
                var_0006 = is_dead(get_npc_name(184))
                if var_0006 then
                    add_dialogue("「不過，他現在已經死了。」")
                end
            elseif answer == "研習中心" then
                add_dialogue("「是個汲取知識與鍛鍊體魄的好地方。由一位名叫 Quaeven 的石像鬼管理。這位 Quaeven 學識淵博。此外，他也是無翼者，就跟 Silamo 一樣。」")
                remove_answer("研習中心")
                add_answer("Silamo")
            elseif answer == "雜貨商" then
                add_dialogue("「名為 Betra。是這裡兩位店主之一。另一位則是 Sarpling。」")
                remove_answer("雜貨商")
                add_answer("Sarpling")
            elseif answer == "Teregus" then
                add_dialogue("「是一位賢者。和 Quaeven 一樣學識淵博。在這裡居住了很長一段時間。」")
                remove_answer("Teregus")
            elseif answer == "Silamo" then
                add_dialogue("「是住在群山東側的園丁。」")
                remove_answer("Silamo")
            elseif answer == "Sarpling" then
                add_dialogue("「對他所知甚少，也從未踏入他的店鋪，因此無法告訴你他賣些什麼。只知道他的名字意指『蛇信』。」")
                remove_answer("Sarpling")
            elseif answer == "告辭" then
                add_dialogue("「祝你順遂，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(189)
    end
    return
end