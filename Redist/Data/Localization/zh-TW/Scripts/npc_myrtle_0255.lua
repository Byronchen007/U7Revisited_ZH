--- Best guess: Manages Myrtle's (Mama's) dialogue in Bee Cave, living with Murray (Papa), with a secret past revealed by Papa, reacting to the player and Spark's presence.
function npc_myrtle_0255(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 0 then
        return
    end
    switch_talk_to(255)
    var_0000 = npc_id_in_party(241)
    var_0001 = npc_id_in_party(2)
    var_0002 = npc_id_in_party(1)
    var_0003 = npc_id_in_party(4)
    var_0004 = false
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(704) then
        add_dialogue("你看見一名容貌秀麗、全身赤裸的女子。她對自己沒穿衣服這件事絲毫不以為意。")
        if var_0001 and var_0002 then
            second_speaker(2, 0, "Spark 瞪大了雙眼，下巴都掉了下來。")
            second_speaker(1, 0, "「閉上你的嘴，小傢伙，小心蟲子飛進去。還有把眼珠收回去，掛在眼眶外面可不好看。」")
        end
        add_dialogue("「我，媽媽！」這名女子驕傲地喊道。")
        if not get_flag(724) then
            if var_0000 then
                second_speaker(241, 0, "「別裝了，Myrtle。把戲被拆穿了，他們什麼都知道了。」")
                add_dialogue("「Murray！是你把我們供出來的嗎？你怎麼能這樣做！既然有人知道了真相，這一切就不再那麼有趣了！」")
                second_speaker(241, 0, "「抱歉啦，親愛的。」")
                var_0004 = true
            else
                add_dialogue("你把 Papa 關於他們過去生活的說法告訴這名女子。")
                add_dialogue("「真是該死！他幹嘛說出我們的秘密？我永遠不會原諒他！真是個無賴！」")
                var_0004 = true
            end
        end
        set_flag(704, true)
    else
        add_dialogue("「嗯？」Mama 問道。")
        if not get_flag(724) then
            var_0004 = true
        end
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            if not var_0004 then
                add_dialogue("「我，媽媽！」這名女子又喊了一次。")
            else
                add_dialogue("「好吧，我的名字是 Myrtle，不過我喜歡別人叫我 Mama。」")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            if not var_0004 then
                add_dialogue("「我跟爸爸，住這，洞穴裡！」")
            else
                add_dialogue("「嗯，我不算有什麼工作，我只是和 Papa 一起住在 Bee Cave 裡。」")
            end
            add_answer({"洞穴", "Papa", "生活"})
        elseif answer == "生活" then
            if not var_0004 then
                add_dialogue("Mama 解釋道：「吃。睡。愛。」")
                if var_0003 then
                    second_speaker(4, 0, "「還有什麼比這更重要的呢？」")
                end
            else
                add_dialogue("「我們在這裡遠離塵囂，盡情地吃飯、睡覺，並彼此相愛。」")
            end
            remove_answer("生活")
        elseif answer == "Papa" then
            if not var_0004 then
                add_dialogue("「嗯～～～爸爸！媽媽愛爸爸！」")
            else
                add_dialogue("「他多半時候是個懶鬼，但我還是愛他。」")
            end
            remove_answer("Papa")
        elseif answer == "洞穴" then
            if not var_0004 then
                add_dialogue("「洞穴，好。溫暖。安全。」")
            else
                add_dialogue("「這裡對我們很好。它讓我們感到溫暖，我們也能找到食物。我一點也不想念過去的生活。」")
            end
            remove_answer("洞穴")
        elseif answer == "告辭" then
            add_dialogue("「再見！」")
            break
        end
    end
    return
end