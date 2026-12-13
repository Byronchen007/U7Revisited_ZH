--- Best guess: Manages Silamo's dialogue in Terfin, a wingless gargoyle gardener frustrated by his social status and considering The Fellowship.
function npc_silamo_0187(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(187)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(588) then
            add_dialogue("你看見一名眉頭深鎖的石像鬼。")
            set_flag(588, true)
        else
            add_dialogue("「詢問汝有何事，人類，」Silamo 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為『Silamo』。」")
                if get_flag(573) then
                    add_answer("無翼身分")
                end
                remove_answer("姓名")
                add_answer("Silamo")
            elseif answer == "Silamo" then
                add_dialogue("「若吾生有雙翼，汝早該知曉吾名。」他朝你怒目而視。")
                remove_answer("Silamo")
            elseif answer == "職業" then
                add_dialogue("「僅為一名園丁，」他聳聳肩，「僅此而已。」")
                add_dialogue("他似乎對與你交談毫無興趣。")
            elseif answer == "無翼身分" then
                add_dialogue("他凝視了你片刻。")
                add_dialogue("「所言甚是，人類。」")
                add_dialogue("「自覺因無翼而備受輕視。見 Quaeven 自加入友誼會後便受到較佳對待。吾向來虔誠奉祀歸一祭壇；然若友誼會真不計較雙翼有無，或許吾亦當改弦更張。」")
                add_answer({"Quaeven", "對待"})
                remove_answer("無翼身分")
            elseif answer == "Quaeven" then
                add_dialogue("「彼亦無雙翼，卻受人敬重猶如有翼者然。」")
                remove_answer("Quaeven")
            elseif answer == "對待" then
                add_dialogue("「見眾人邀其參與諸多集會，而吾卻遭排斥在外。亦知曉眾人更許其列席多場議事評會。」")
                remove_answer("對待")
                add_answer("眾人")
            elseif answer == "眾人" then
                add_dialogue("「加入友誼會的石像鬼。」")
                remove_answer("眾人")
            elseif answer == "告辭" then
                add_dialogue("「當回去幹活了。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end