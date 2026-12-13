--- Best guess: Makes an NPC randomly say a context-specific phrase based on their state (e.g., working, eating, playing tag), tailored to human NPCs.
function utility_npc_random_bark_1070(P0)
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = get_npc_name(P0)
    if not utility_npc_eligibility_check_1079(var_0000) then
        return
    end
    var_0001 = get_schedule_type(var_0000)
    var_0002 = ""
    var_0003 = random2(4, 1)
    if var_0001 == 11 then
        if var_0003 == 1 then
            var_0002 = "「看起來快下雨了……」"
        elseif var_0003 == 2 then
            var_0002 = "「你好。」"
        elseif var_0003 == 3 then
            var_0002 = "「哎呀，我的背好痛……」"
        elseif var_0003 == 4 then
            var_0002 = "「呼……真是無聊……」"
        end
    elseif var_0001 == 14 then
        var_0002 = "「呼嚕……呼嚕……」"
    elseif var_0001 == 23 then
        if var_0003 == 1 then
            var_0002 = "「嚐嚐這葡萄酒吧。」"
        elseif var_0003 == 2 then
            var_0002 = "「這麵包剛出爐的。」"
        elseif var_0003 == 3 then
            var_0002 = "「試試這羊肉吧。」"
        elseif var_0003 == 4 then
            var_0002 = "「我推薦這麥酒。」"
        end
    elseif var_0001 == 28 then
        if var_0003 == 1 then
            var_0002 = "「追求團結。」"
        elseif var_0003 == 2 then
            var_0002 = "「信賴弟兄。」"
        elseif var_0003 == 3 then
            var_0002 = "「德行先於獎賞。」"
        elseif var_0003 == 4 then
            var_0002 = "「加入友誼會吧！」"
        end
    elseif var_0001 == 26 then
        if var_0003 == 1 then
            var_0002 = "「唔嗯！真棒！」"
        elseif var_0003 == 2 then
            var_0002 = "「真美味！」"
        elseif var_0003 == 3 then
            var_0002 = "「這真好吃！」"
        elseif var_0003 == 4 then
            var_0002 = "「侍者！侍者！」"
        end
    elseif var_0001 == 6 then
        if var_0003 == 1 then
            var_0002 = "「呼！好燙啊！」"
        elseif var_0003 == 2 then
            var_0002 = "「哎喲！割到手了！」"
        elseif var_0003 == 3 then
            var_0002 = "「幹活……幹活……還是幹活……」"
        elseif var_0003 == 4 then
            var_0002 = "「我們需要一場雨……」"
        end
    elseif var_0001 == 25 then
        if var_0003 == 1 then
            var_0002 = "「抓到你了！換你當鬼！」"
        elseif var_0003 == 2 then
            var_0002 = "「抓不到我！」"
        elseif var_0003 == 3 then
            var_0002 = "「略略略！換你當鬼了！」"
        elseif var_0003 == 4 then
            var_0002 = "「有本事就來抓我呀！」"
        end
    end
    bark(P0, var_0002)
end