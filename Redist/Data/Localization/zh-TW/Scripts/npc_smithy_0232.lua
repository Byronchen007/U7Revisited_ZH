--- Best guess: Manages Smithy's dialogue in Buccaneer's Den, explaining the rules of games at the House of Games and warning against cheating.
function npc_smithy_0232(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(232)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(232))
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(693) then
            add_dialogue("你看見一名衣著體面、頭髮抹了油的海盜。")
            set_flag(693, true)
        else
            add_dialogue("「有何貴幹？」Smithy 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Smithy。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在博弈之屋掌管賭局。」")
                if var_0002 == 10 then
                    add_dialogue("「我可以為你講解規則與玩法，同時也確保無人出千。」")
                    add_answer({"出千", "賭局"})
                else
                    add_dialogue("「等本場開張營業時，務必前來試試手氣。」")
                end
            elseif answer == "出千" then
                add_dialogue("「倘若作弊被抓，你將遭到逮捕。我們絕不輕饒，定必依法究辦！」")
                remove_answer("出千")
            elseif answer == "賭局" then
                add_dialogue("「這兒有三種賭戲可玩。第一種是美德輪盤，第二種是賽鼠，第三種是三連骰。你想聽聽規則嗎？」")
                if ask_yes_no() then
                    add_dialogue("「你想聽哪一種賭戲的規則？」")
                    var_0003 = utility_select_option_string_1035({"三連骰", "賽鼠", "美德輪盤", "再看看"})
                    if var_0003 == "再看看" then
                        add_dialogue("「沒關係。」")
                        break
                    elseif var_0003 == "美德輪盤" then
                        add_dialogue("「只需將你想下注的金幣押在一個或多個顏色上，再轉動輪盤，若押中便能贏得彩金。」")
                    elseif var_0003 == "賽鼠" then
                        add_dialogue("「將你的賭注押在跑道末端的綠點上，對應你所選老鼠奔跑的那條賽槽即可。」")
                    elseif var_0003 == "三連骰" then
                        add_dialogue("「你可以押『三同』，也就是三個 1、三個 2 或三個 3，這種賠率最高。『1、2、3』的賠率略低。總和為『4』、『5』、『7』或『8』的賠率最低。切勿把錢押在數字之間的縫隙，尤其是『4』與『5』之間。除了三個 2 之外，任何其他組合湊成的『6』皆算輸。下好注後，轉動輪盤即可。」")
                    end
                else
                    add_dialogue("「那好吧，你就自己摸索囉。」")
                end
            elseif answer == "告辭" then
                add_dialogue("「後會有期， " .. var_0000 .. ".\"")
                break
            end
        end
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(232))
        var_0004 = random2(4, 1)
        if var_0002 == 10 then
            if var_0004 == 1 then
                var_0005 = "「請下注。」"
            elseif var_0004 == 2 then
                var_0005 = "「買定離手。」"
            elseif var_0004 == 3 then
                var_0005 = "「贏家通吃。」"
            elseif var_0004 == 4 then
                var_0005 = "「莊家通殺。」"
            end
            bark(232, var_0005)
        else
            utility_npc_random_bark_1070(232)
        end
    end
    return
end