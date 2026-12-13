--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=29, Pothos)
function npc_pothos_0029(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(29)
        start_conversation()
        add_dialogue("「是的，我記得你在宴會上的事—— Rotoluncia 想殺了你！」")
        add_dialogue("「歡迎來到藥劑店。我是店主 Pothos 。」")
        add_dialogue("「我是 Pothos ，這座城市的藥劑師。」")
        add_answer({"告訴我關於 Erstam 的事", "綁架", "宴會", "不會在那裡？", "Filbercio", "自由山脈", "石坑", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "告訴我關於 Erstam 的事" then
                add_dialogue("「我告訴你太多是不明智的。我只會讓你知道如何到達碼頭、如何呼叫你的交通工具，以及所需的密碼。」")
                remove_answer("告訴我關於 Erstam 的事")
            elseif answer == "綁架" then
                add_dialogue("「你的朋友是透過魔法手段被帶走的？這太不可思議了。你剛來到這個鎮上…」")
                add_dialogue("「遊俠(Rangers)的 Julia 可能幫得上忙，但我表示懷疑。這件事牽涉到魔法，而她只是一個凡夫俗子(Mundane)。」")
                add_dialogue("「我建議你去和 Fedabiblio 談談——他能給你很好的建議。而且他在高層有關係。」")
                remove_answer("綁架")
            elseif answer == "宴會" then
                add_dialogue("「很抱歉打擾了宴會，")
                add_dialogue("。通常，我不會在那裡。但我當時在為領主法師執行一項特殊的差事。」")
                remove_answer("宴會")
            elseif answer == "不會在那裡？" then
                add_dialogue("「雖然我確實是一名法師，但我不是高階法師(Adept)。而且 Filbercio 的規矩是只邀請高階法師參加他的宴會。」")
                remove_answer("不會在那裡？")
            elseif answer == "Filbercio" then
                add_dialogue("「Filbercio 是領主法師！當你在月影城時，最好別忘了這一點。」")
                add_dialogue("「Filbercio 是一個充滿激情的人。自由山脈( Mountains of Freedom )就是一個強而有力的理由，警告你絕對不要激怒他。」")
                remove_answer("Filbercio")
            elseif answer == "自由山脈" then
                add_dialogue("「我敢肯定，這名字是開玩笑的。因為自由山脈( Mountains of Freedom )是一座監獄，")
                add_dialogue("。一座用來關押法師和凡夫俗子(Mundane)的監獄。」")
                add_dialogue("「據說，如果你被判處進入那個可怕的石坑，而你能成功回到外面的世界，那你自由了。沒有人會因為你入獄前犯下的罪行而追捕你…」")
                add_dialogue("「唯一的問題是，從來沒有人能獲得自由。而 Filbercio 依然無人能挑戰。」")
                remove_answer("自由山脈")
            elseif answer == "石坑" then
                add_dialogue("「自由山脈( Mountains of Freedom )是一個很久以前就被關閉的礦坑，當時挖掘出來的礦石品質已經無利可圖了。」")
                add_dialogue("「Filbercio 為它設計了新用途，把它變成了一座監獄。現在它的價值不再於能從礦坑裡挖出什麼，而在於能把什麼放進去。」")
                remove_answer("石坑")
            else
                break
            end
        end
        end_conversation()
    end
end
