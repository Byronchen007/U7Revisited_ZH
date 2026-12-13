--- Best guess: Manages Kallibrus's dialogue, a gargoyle warrior in a dungeon helping Cosmo find a unicorn to prove virginity, with Cairbre clarifying their friendship.
function npc_kallibrus_0252(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(252)
        var_0000 = npc_id_in_party(253)
        var_0001 = npc_id_in_party(244)
        var_0002 = false
        var_0003 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(713) then
            add_dialogue("你看見一名神色頗為內斂沉穩的石像鬼。")
            set_flag(713, true)
        else
            add_dialogue("Kallibrus 微笑著向你點頭致意。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「受稱作 Kallibrus。」")
                remove_answer("姓名")
                add_answer("Kallibrus")
            elseif answer == "Kallibrus" then
                add_dialogue("「此非吾之真名。乃 Cairbre 因無法發出吾之石像鬼語本名而賜予。」")
                remove_answer("Kallibrus")
                if not var_0002 then
                    add_answer("Cairbre")
                end
            elseif answer == "職業" then
                add_dialogue("「平素多受僱為戰士。此刻暫無差事。正助友人 Cosmo 尋覓獨角獸。」")
                set_flag(736, true)
                remove_answer("職業")
                add_answer({"獨角獸", "Cosmo"})
            elseif answer == "Cairbre" then
                add_dialogue("「結為搭檔已歷經許許多多年頭。彼此羈絆更是由來已久！」")
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(244, 0, "「他……呃，所謂的羈絆，是指我們是非常要好的朋友。」他轉向那名石像鬼。")
                    second_speaker(244, 0, "「我告訴過你說話措辭要小心。若不講清楚些，你可是會惹出許多無端謠言的。」")
                    second_speaker(244, 0, "那名石像鬼赧然點頭。")
                end
                var_0002 = true
                remove_answer("Cairbre")
            elseif answer == "Cosmo" then
                add_dialogue("「相識多年，然不及與 Cairbre 久遠。實乃摯友。」")
                remove_answer("Cosmo")
                if not var_0002 then
                    add_answer("Cairbre")
                end
            elseif answer == "獨角獸" then
                add_dialogue("「未能確知，惟猜想此事關乎女子，以及……該如何措辭……性事？」")
                remove_answer("獨角獸")
                add_answer({"性事", "女子"})
            elseif answer == "性事" then
                add_dialogue("「對此詞彙一無所知。意指近乎繁衍之事？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("「告之以石像鬼之繁衍異於人類，然吾言辭拙劣，恐難詳述。」")
                else
                    add_dialogue("「甚感困惑。」他聳了聳肩。")
                end
                remove_answer("性事")
            elseif answer == "女子" then
                add_dialogue("「知其關乎男女之別，然石像鬼並無此分。料想乃某位人類……女子……遣其至此。」")
                add_dialogue("「曾聞 Cosmo 言及『愛』，然 Cairbre 聲稱並無此物。雖未能領悟，仍願相助友人。」")
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(244, 0, "「這正是我欣賞他的地方， " .. var_0003 .. "，忠誠到底！」他拍著石像鬼的肩膀說道。")
                end
                remove_answer("女子")
            elseif answer == "告辭" then
                add_dialogue("「謹道後會有期， " .. var_0003 .. "，」他說道。")
                break
            end
        end
    elseif eventid == 0 then
        utility_random_poetic_dialogue_0933()
    end
    return
end