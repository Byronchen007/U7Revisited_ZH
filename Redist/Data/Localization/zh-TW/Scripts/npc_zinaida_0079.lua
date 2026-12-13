--- Best guess: Manages Zinaida's dialogue, the owner of The Emerald in Cove, discussing her tavern, her love for De Maria, and the polluted Lock Lake, with flag-based food and drink transactions.
function npc_zinaida_0079(eventid, objectref)
    local var_0000

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(79)
        end
        add_dialogue("「歡迎很快再來光臨！」")
        return
    end

    start_conversation()
    switch_talk_to(79)
    var_0000 = get_schedule_type(get_npc_name(79))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(228) and get_flag(241) then
        add_answer("De Maria")
    end
    if not get_flag(236) then
        add_dialogue("這位年約四十、氣質質樸而迷人的女子朝你露出了友善的微笑。")
        set_flag(236, true)
    else
        add_dialogue("「你好，」Zinaida 說道。")
    end
    if get_flag(228) then
        add_answer("De Maria")
    end
    set_flag(241, true)
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我是 Zinaida，」她行了一個屈膝禮說道。")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是翡翠酒館的老闆兼掌櫃。」")
            if var_0000 == 23 then
                add_dialogue("「若需要我為你效勞，提供美酒佳餚，請儘管開口。我這裡從來沒有過不滿意的客人。」")
                add_answer({"買賣", "食物", "飲料"})
            else
                add_dialogue("「請在酒館營業時光臨，我很樂意為你服務！」")
            end
        elseif answer == "食物" then
            add_dialogue("「翡翠酒館很榮幸為你獻上 Britain 這一帶最頂級的佳餚。你不妨嚐嚐我們的招牌菜——銀葉。」")
            add_answer("銀葉")
        elseif answer == "銀葉" then
            add_dialogue("她對你眨了眨眼。「有人說那可是效力強大的催情藥……但無論如何，它確實美味無比。那是取自生長在不列顛尼亞某處的一種奇異樹木的根部。」")
            remove_answer("銀葉")
        elseif answer == "飲料" then
            add_dialogue("「翡翠酒館只供應最上乘的葡萄酒與麥酒。不過，我可不推薦喝這裡的水。這全都要拜 Lock Lake 所賜。」")
            add_answer("Lock Lake")
        elseif answer == "買賣" then
            utility_tavern_item_purchase_1105()
        elseif answer == "De Maria" then
            add_dialogue("「他是我生命中的一道光。世上再也找不到比他更優秀的男人了。」她眉開眼笑地說道。")
            remove_answer("De Maria")
        elseif answer == "Lock Lake" then
            add_dialogue("「那股惡臭讓我們的水喝起來簡直難以下嚥。那家採礦公司必須立刻停止將污水排入這座曾經清澈美好的湖泊！」")
            remove_answer("Lock Lake")
        elseif answer == "告辭" then
            break
        end
    end
    return
end