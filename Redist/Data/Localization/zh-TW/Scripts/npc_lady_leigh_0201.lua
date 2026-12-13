--- Best guess: Manages Lady Leigh's dialogue in Serpent's Hold, a healer who examines statue fragments to identify gargoyle blood.
function npc_lady_leigh_0201(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(201)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_type(get_npc_name(201))
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(601) or get_flag(634) then
            add_answer("檢驗石屑")
        end
        if not get_flag(626) then
            add_dialogue("這位迷人的女子對你投以讚許的目光。")
            set_flag(626, true)
        else
            add_dialogue("「你好，\" .. var_0000 .. \"。」Leigh 對你微笑。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("她臉紅了。「我是 Leigh 女爵。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是 Serpent's Hold 的治療師。」")
                add_answer({"治療", "Serpent's Hold"})
                set_flag(634, true)
                if not get_flag(601) then
                    add_answer("檢驗石屑")
                end
            elseif answer == "治療" then
                if var_0001 == 7 then
                    utility_healer_services_dialogue_0940(385, 8, 25)
                else
                    add_dialogue("「抱歉，我現在手頭上還有太多其他病患，實在無暇幫你。等我下次開診時再來吧。」")
                end
                remove_answer("治療")
            elseif answer == "Serpent's Hold" then
                add_dialogue("「Jean-Paul 領主負責維持這裡的秩序，不過 Denton 爵士會是打聽 Serpent's Hold 消息的更佳人選。」")
                add_answer({"Denton", "John-Paul"})
                remove_answer("Serpent's Hold")
            elseif answer == "John-Paul" then
                add_dialogue("「他很好找，因為 Horffe 爵士幾乎寸步不離他的左右。留意那名高大健壯的石像鬼就行了。」")
                if not get_flag(606) then
                    add_dialogue("「事實上，」她望向遠方說道，「我想他或許正想找你談談。你真該去見他一面。」")
                end
                add_dialogue("「如果你在鎮上有事要辦卻找不到 John-Paul，不妨去找 Richter 爵士談談。」")
                remove_answer("John-Paul")
                add_answer({"Richter", "Horffe"})
            elseif answer == "Horffe" then
                add_dialogue("「他年幼時被人發現，看來是被父親遺棄了。有對好心人收留了他，將他視如己出地撫養長大。只要見過他一面你就會知道，他是個非常高尚的人，也是位英勇的戰士。」")
                remove_answer("Horffe")
            elseif answer == "Richter" then
                add_dialogue("「他是這裡的護甲匠，他的店就在堡壘後方。」")
                remove_answer("Richter")
            elseif answer == "Denton" then
                add_dialogue("「他是神聖碼頭酒館的老闆，就在堡壘大門內側。他非常擅長牢記並談論各種重要情報。」")
                remove_answer("Denton")
            elseif answer == "檢驗石屑" then
                var_0002 = utility_party_has_items_1073(4, 359, 815, 1, 357)
                if var_0002 then
                    if get_flag(616) then
                        add_dialogue("她困惑地看著你。「我不是已經檢驗過了嗎？」")
                    else
                        add_dialogue("她接過你的碎石片並仔細檢視。她拿出好幾瓶奇特罕見的試劑來化驗那些血跡。過了安靜的幾分鐘後，她終於抬起頭，露出會心的微笑。")
                        add_dialogue("「我已經判定出這血跡的成分了。這絕非人類的血液。事實上，」她低頭再次看著樣本並挑起一側眉毛，「這是石像鬼的血。」")
                        add_answer("石像鬼之血")
                        set_flag(607, true)
                    end
                else
                    add_dialogue("「恐怕我得親眼見到那些碎石才能檢驗。」")
                end
                remove_answer("檢驗石屑")
            elseif answer == "石像鬼之血" then
                add_dialogue("她看起來若有所思。")
                add_dialogue("「奇怪的是，\" .. var_0000 .. \"，整個 Serpent's Hold 就只有一位石像鬼。但我實在無法想像 Horffe 爵士會跟這起肆意破壞的事件有任何牽連。」")
                remove_answer("石像鬼之血")
            elseif answer == "告辭" then
                add_dialogue("「珍重再見，\" .. var_0000 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(201)
    end
    return
end