--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=22, Gustacio)
function npc_gustacio_0022(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(22)
        start_conversation()
        add_dialogue("「你沒看到我正在試著睡覺嗎！」")
        add_dialogue("「我認識你！你就是領主法師舉辦宴會招待的那個冒險者。」")
        add_dialogue("「很高興見到你，我敢肯定。但我沒有耐心閒聊。」")
        add_answer({"審判", "自由山地牢", "姓名", "惡魔之劍", "法術", "傳送", "換位", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "審判" then
                add_dialogue("「請不要把這場荒謬的審判怪罪於我！在月影城，沒有人會反駁領主法師！」")
                add_dialogue("「而且，你確實犯了罪，也就是說你進入了禁忌的臥室…」")
                add_dialogue("「喔，我多麼羨慕你！但我現在老了，只能安於我的研究。」")
                remove_answer("審判")
            elseif answer == "自由山地牢" then
                add_dialogue("「你確實是個強大的法師，")
                add_dialogue("，因為你居然能在 Filbercio 的地牢中生還。」")
                add_dialogue("「我為之前對你的粗魯態度道歉。我完全不知道你真正的實力。」")
                remove_answer("自由山地牢")
            elseif answer == "姓名" then
                add_dialogue("「我的名字是 Gustacio ，如果你非問不可的話！」")
                remove_answer("姓名")
            elseif answer == "惡魔之劍" then
                add_dialogue("「你的惡魔之劍需要重新校準它的魔法能量。如果我有我的通量分析儀，我就可以修復它。」")
                add_dialogue("「太好了！現在我們可以修復你的劍了。」 「把它放在這裡並啟動它。當機器運轉時，對著劍使用它。」")
                add_dialogue("「你找到了？那它在哪裡？」 「你還想騙我說你找到了它！」")
                add_dialogue("「不幸的是，它在幾年前被偷走了。」")
                remove_answer("惡魔之劍")
            elseif answer == "法術" then
                add_dialogue("「感謝你出色的幫助。現在我的工作已經完成，我有時間照約定教你魔法了。」")
                add_dialogue("「你答應過要幫我做實驗。為什麼你還沒有把能量球拿到平原上的塔去？」")
                add_dialogue("「如果你願意協助我進行與傳送風暴有關的實驗，我會教你魔法作為回報。你同意嗎？」")
                add_dialogue("「太棒了！首先我需要告訴你我目前對這些風暴的了解。它們似乎有三種力量：傳送、換位與變形。此外，傳送風暴的閃電似乎有幾種不同的顏色。」")
                remove_answer("法術")
            elseif answer == "傳送" then
                add_dialogue("「這是一種將物體從一個地方移動到另一個地方，而不需經過其間空間的神祕力量。」")
                remove_answer("傳送")
            elseif answer == "換位" then
                add_dialogue("「這是傳送的另一種更複雜的形式，其中兩個物體會交換位置——而且兩者都不會穿過它們之間的物理空間。太迷人了！」")
                remove_answer("換位")
            else
                break
            end
        end
        end_conversation()
    end
end
