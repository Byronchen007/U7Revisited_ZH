--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=148, Yenani)
function npc_yenani_0148(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(148)
        start_conversation()
        add_dialogue("「又是你！」")
        add_dialogue("「你一定是 Gwenno 說的那個人！」")
        add_answer({"護身符在這裡。", "姓名", "歷史", "Myauri", "Kapyundi", "Neyobi", "救 Neyobi", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "護身符在這裡。" then
                add_dialogue("「非常感謝你把這個還回來，聖者。」")
                add_dialogue("「這是獎勵你善舉的東西。」")
                remove_answer("護身符在這裡。")
            elseif answer == "姓名" then
                add_dialogue("「我是 Yenani ， Myauri 的伴侶， Neyobi 和 Kapyundi 的母親，猿怪一族的領袖，也是猿怪歷史的講述者。」")
                remove_answer("姓名")
            elseif answer == "歷史" then
                add_dialogue("「許多年前，猿怪帶著猿怪的神聖號角( Great Horn of the Gwani )統治這片冰原。那是一個強大的平衡工具，能讓冰層舞動。但當一個陌生人在夜裡偷走它時，我們失去了猿怪的神聖號角。他把號角帶到了一個被人類稱為碎脊者( Skullcrusher )的地方。從那以後我們發現，我們猿怪不需要它也能與宇宙保持平衡。願它能交給任何有幸找到它的人。」")
                remove_answer("歷史")
            elseif answer == "Myauri" then
                add_dialogue("「長期以來，猿怪一直由我的智慧和伴侶 Myauri 的狩獵技巧所領導。我們是猿怪一族的心臟與靈魂。」")
                remove_answer("Myauri")
            elseif answer == "Kapyundi" then
                add_dialogue("「他是個驕傲且技術高超的獵人。」")
                remove_answer("Kapyundi")
            elseif answer == "Neyobi" then
                add_dialogue("「我女兒發高燒。她快死了，只有你能救她！」")
                add_dialogue("「我感謝你帶來了唯一能救我女兒的東西。」")
                add_dialogue("「為了獎勵你，我可以告訴你一個有價值的秘密( valuable secret )。」")
                add_dialogue("「記住，猿怪一族欠你的人情。也許有一天我們能報答你。」")
                remove_answer("Neyobi")
            elseif answer == "救 Neyobi" then
                add_dialogue("「去跟我們一族的治療師 Baiyanda 談談。她知道該怎麼辦。」")
                remove_answer("救 Neyobi")
            else
                break
            end
        end
        end_conversation()
    end
end
