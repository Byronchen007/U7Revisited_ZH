--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=57, Kalen)
function npc_kalen_0057(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(57)
        start_conversation()
        add_dialogue("「妳這大膽的丫頭，竟然這麼公開地露出刺青。」")
        add_dialogue("「小心點，老兄，免得被誤認為是個誠實的海員。」")
        add_dialogue("「我有正事要辦。快點說。」")
        add_answer({"名字", "工作", "哥布林", "風暴", "刺客", "瘋子 Iolo", "告辭", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "名字" then
                add_dialogue("「我是二副 Kalen。」")
                remove_answer("名字")
            elseif answer == "工作" then
                add_dialogue("「我是個海員。船長要我做什麼我就做什麼。」")
                remove_answer("工作")
            elseif answer == "哥布林" then
                add_dialogue("「綠色的傢伙。很好客。你一定要接受他們的晚餐邀請。」")
                remove_answer("哥布林")
            elseif answer == "風暴" then
                add_dialogue("「怕下點雨嗎？」")
                add_dialogue("「我可以保護妳的安全，親愛的。妳應該來我的小屋…」")
                add_dialogue("「乖乖跑回鎮上吧。我相信夫人會覺得你是個有趣的寵物。」")
                remove_answer("風暴")
            elseif answer == "刺客" then
                add_dialogue("「你很難抓啊，聖者。但現在你必須死了！」")
                remove_answer("刺客")
            elseif answer == "瘋子 Iolo" then
                add_dialogue("「他現在是幼鹿城( Fawn )的主人了，聖者。趁他還覺得留你活命很有趣的時候離開，才是明智之舉。」 「如果我把你的頭帶給他，他也許會把那個漂亮的丫頭，Alyssand，賞賜給我…」")
                remove_answer("瘋子 Iolo")
            elseif answer == "告辭" then
                add_dialogue("「你能打敗我，聖者。但面對瘋子 Iolo( Iolo the Mad )的力量，你毫無希望…」")
                add_dialogue("「我的死只會延遲不可避免的結局，聖者。巴特林很快就會擁有你無法想像的力量，而我也一定會得到獎賞…」")
                remove_answer("告辭")
            else
                break
            end
        end
        end_conversation()
    end
end
