--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=147, Neyobi)
function npc_neyobi_0147(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(147)
        start_conversation()
        add_dialogue("「你是聖者！你真好！」")
        add_answer({"姓名", "你在做什麼？", "母親", "Baiyanda", "功課", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「母親說你找到了讓我好起來的藥。謝謝你！我的名字是 Neyobi ！你知道那是什麼意思嗎？」")
                add_dialogue("「那你很聰明！」")
                add_dialogue("「它的意思是『小露珠』，也是我的名字。 Neyobi ！就是我！」")
                remove_answer("姓名")
            elseif answer == "你在做什麼？" then
                add_dialogue("「今天早上我在玩！我喜歡看雲！有一天我看到一朵長得像企鵝！晚點，母親和 Baiyanda 會教我功課。」")
                remove_answer("你在做什麼？")
            elseif answer == "母親" then
                add_dialogue("「 Yenani ，笨蛋！她是我們部落的酋長。她告訴我總有一天，等我長大後，我也會成為酋長。」")
                remove_answer("母親")
            elseif answer == "Baiyanda" then
                add_dialogue("「我好久沒看到她了！我好想她。」")
                add_dialogue("「她是治療師，而且是全世界最聰明的人！」")
                remove_answer("Baiyanda")
            elseif answer == "功課" then
                add_dialogue("「母親會說以前的故事給我聽。她也教我人類的語言。她說猿怪很擅長學習語言。尤其是小孩子。」")
                add_dialogue("「 Baiyanda 教我關於植物和各種事物。」")
                remove_answer("功課")
            else
                break
            end
        end
        end_conversation()
    end
end
