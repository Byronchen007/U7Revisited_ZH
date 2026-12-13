--- Best guess: Manages Catherine's dialogue in Vesper, a young girl who idolizes the Avatar and has secret interactions with a gargoyle, For-Lem.
function npc_catherine_0213(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(213)
        var_0000 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        var_0001 = npc_id_in_party(214)
        if var_0001 then
            add_answer("石像鬼")
            remove_answer("石像鬼")
            add_answer("For-Lem")
        elseif not get_flag(645) then
            add_answer("石像鬼")
        end
        if not get_flag(658) then
            add_dialogue("你看見眼前站著一名神情無憂無慮的小女孩。當她注意到你時，雙眼頓時睜大，驚呼道：「您就是 For……就是我那本故事書裡的人物！您就是聖者！」")
            set_flag(658, true)
        else
            add_dialogue("「您好，\" .. var_0000 .. \" 聖者？」她行了個屈膝禮。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Catherine，\" .. var_0000 .. \" 聖者。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我沒有工作，\" .. var_0000 .. \" 聖者。我與父親和母親一起住在 Vesper。」")
                add_answer({"Vesper", "母親", "父親"})
            elseif answer == "父親" then
                add_dialogue("「他是礦坑的監工，\" .. var_0000 .. \" 聖者。」")
                var_0002 = is_dead(get_npc_name(203))
                if var_0002 then
                    add_dialogue("「當然，他現在已經不在了……」她低頭看著自己的腳尖。")
                end
                remove_answer("父親")
            elseif answer == "母親" then
                add_dialogue("「是的，\" .. var_0000 .. \" 聖者。她現在就在那裡。」她用手指著，看來是在指她的家。")
                remove_answer("母親")
            elseif answer == "Vesper" then
                add_dialogue("「那就是我們城鎮的名字，\" .. var_0000 .. \" 聖者。若您迷了路，不妨去向鎮上的書記官問問。」")
                remove_answer("Vesper")
            elseif answer == "石像鬼" then
                add_dialogue("「對不起，\" .. var_0000 .. \" 聖者，媽媽告訴過我絕不能和陌生人說話。」她連忙轉過身去。")
                return
            elseif answer == "For-Lem" then
                add_dialogue("一滴淚珠在她臉頰上閃爍著緩緩滑落。「他已經不在了。我……我父親因為他跟我說話而殺了他，這……這全都是你的錯！」她轉過身去，低聲啜泣起來。")
                return
            elseif answer == "告辭" then
                add_dialogue("「再見了，\" .. var_0000 .. \" 聖者。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end