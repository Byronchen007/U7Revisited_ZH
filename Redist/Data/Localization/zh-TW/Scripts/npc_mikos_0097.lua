--- Best guess: Handles dialogue with Mikos, the foreman of the Minoc mine, discussing the mine's operations, machinery, miners (Owings, Malloy, and Fodus), and reacting defensively to mentions of the “silver fluid” Fodus referenced.
function npc_mikos_0097(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(97)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    if var_0000 == 7 then
        var_0001 = utility_distance_under_20_1020(81, 97) --- Guess: Checks NPC time interaction
        if var_0001 then
            add_dialogue("Mikos 正沉浸在友誼會聚會的冥想中，沒有聽見你的呼喚。")
        else
            add_dialogue("「我得趕去參加友誼會的聚會了！我們改日再談！」")
        end
        abort()
    end
    var_0002 = get_lord_or_lady()
    if not get_flag(284) then
        add_dialogue("一名面帶冷笑的男子看著你走近，他的雙眼充滿猜疑地來回掃視。")
        set_flag(284, true)
    else
        add_dialogue("Mikos 聳了聳肩，嘆了口氣。「這次你又想怎樣？」")
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(263) then
        add_answer("銀色液體")
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            add_dialogue("「我叫 Mikos。」")
            remove_answer("姓名")
        elseif var_0003 == "職業" then
            add_dialogue("「我是 Minoc 礦坑的工頭。」")
            add_answer({"礦坑", "Minoc"})
        elseif var_0003 == "Minoc" then
            add_dialogue("他往地上吐了口唾沫。「見鬼去吧！待在這底下，我總算能清靜些，不用聽他們整天爭吵。照這樣下去，他們遲早會自相殘殺。」")
            remove_answer("Minoc")
        elseif var_0003 == "礦坑" then
            add_dialogue("「這座礦坑由不列顛尼亞礦業公司經營，位於昔日的 Covetous 地城之中。他們雇用訓練有素的礦工，並使用特殊的採礦機械來開採鐵礦、鉛礦和其他礦物。」")
            remove_answer("礦坑")
            add_answer({"機械", "礦工"})
        elseif var_0003 == "礦工" then
            add_dialogue("「由於機械正在維修，目前大多數礦工都暫時離開了。現在只有兩名工程師，Owings 與 Malloy，在主坑道的分支裡作業。別去打擾他們，他們正在進行一項特殊計畫。另外還有一名石像鬼 Fodus，幫忙維持礦坑平時的運作模樣。」")
            remove_answer("礦工")
            add_answer("Owings 與 Malloy")
        elseif var_0003 == "機械" then
            add_dialogue("「這地方到處都是機械，如果你不知道自己在做什麼，那可是非常危險的。你不會想親眼目睹人靠得太近時，那些挖掘裝置會對他造成什麼慘狀的！」")
            remove_answer("機械")
        elseif var_0003 == "Owings 與 Malloy" then
            add_dialogue("Mikos 緩緩搖了搖頭。「我也不清楚不列顛尼亞礦業公司是從哪裡找來他們的。」")
            remove_answer("Owings 與 Malloy")
        elseif var_0003 == "銀色液體" then
            add_dialogue("你向 Mikos 複述了從 Fodus 那裡聽來的話。Mikos 露出一臉震驚的神情。「我完全不知道他在胡說些什麼，不過這倒是很符合石像鬼的作風，無非就是想逃避工作罷了。喂，如果你整天只想著妨礙礦坑的作業，你最好立刻離開這裡！」")
            abort()
        elseif var_0003 == "告辭" then
            break
        end
    end
    add_dialogue("「別在這底下四處遊蕩， " .. var_0002 .. "。你最好馬上離開。」")
end