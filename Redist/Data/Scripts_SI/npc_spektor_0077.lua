--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=77, Spektor)
function npc_spektor_0077(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(77)
        start_conversation()
        add_dialogue("「很好，我的真面目被發現了。聽聽我的秘密吧，野獸，因為我必須在臨死前坦白一切…」")
        add_dialogue("「是的， Marsten 和我確實與哥布林共謀——但我們最終還是打算欺騙他們！然後獵豹就能統治蒙利多城。」")
        add_dialogue("「而且是我從鎮上的金庫裡偷了錢，因為我們需要錢來獲取一批強大的武器——爆炸性武器…」")
        add_answer({"職責", "稅", "入侵", "騎士", "小偷", "巨熊", "坦白說", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "職責" then
                add_dialogue("「坦白說，我做的事情很多。我是蒙利多城的財務官。 Marsten 領主可以下令做事，但我必須找到方法來支付這一切費用！」")
                add_dialogue("「我處理帳本和文書工作，我也是當地的貨幣兌換商。我還負責收稅和管理稅收。」")
                add_dialogue("「坦白說，雖然我是一名騎士，但我不是個厲害的戰士。」")
                remove_answer("職責")
            elseif answer == "稅" then
                add_dialogue("「我們的長槍兵( Pikemen )在連接蒙利多城與幼鹿城和睡牛的主要道路上巡邏，並駐守警衛塔。」")
                add_dialogue("「在較好的時期，商隊走這些路線，我們從渴望得到保護的商人那裡收取豐厚的報酬。」")
                add_dialogue("「隨著哥布林國王被殺，也許道路會再次擠滿人。但風暴也阻礙了旅行…」")
                add_dialogue("「但現在，關於哥布林正在集結入侵的謠言把旅行者從路上嚇跑了！坦白說，這簡直是胡說八道。」")
                remove_answer("稅")
            elseif answer == "入侵" then
                add_dialogue("「蒙利多城的騎士過去曾成功擊退這種哥布林的侵略，他們還會再次這麼做的。」")
                remove_answer("入侵")
            elseif answer == "騎士" then
                add_dialogue("「嗯，我在十五歲時盡責地通過了騎士考驗。但坦白說，不是每個人天生就是當騎士的料。我承認。」")
                add_dialogue("「我是個知識份子。其他騎士可能會嘲笑我，但我不在乎。在比武場上我可能是一個容易的目標，但在辯論中我可是個殺手！」")
                add_dialogue("「也許你該考慮參加騎士考驗。只要有適當的訓練，這並不難。」")
                add_dialogue("「當你是一名騎士而不是一個陌生人時，我們市民對你會好得多。我們不信任外人。」")
                remove_answer("騎士")
            elseif answer == "小偷" then
                add_dialogue("「是的，坦白說，這是真的。但我不喜歡談論它。」")
                add_dialogue("「蒙利多城裡有人是小偷。錢正從金庫裡被偷走。這是一個謎。」")
                add_dialogue("「巨熊認為是野狼負責的。當然，野狼也認為是巨熊負責的。我們獵豹正盡最大努力防止他們自相殘殺。」")
                add_dialogue("「請把這件事保密。只有少數被選中的人才知道這項罪行。坦白說，我們不希望引起恐慌。」")
                remove_answer("小偷")
            elseif answer == "巨熊" then
                add_dialogue("「我厭倦了整個系統。野狼！巨熊！獵豹！為什麼我們不能團結起來，而不是被分成幾個軍團( Commands )？」")
                add_dialogue("「我是一隻獵豹，坦白說，我們是唯一頭腦冷靜的。當像 Marsten 領主這樣的獵豹擔任蒙利多城的領主時，事情就…平衡多了。」")
                add_dialogue("「至於野狼和巨熊，他們就像孩子一樣。」")
                remove_answer("巨熊")
            elseif answer == "坦白說" then
                add_dialogue("「是的，我確實常這麼說，不是嗎？我道歉。這是一個壞習慣。坦白說…呃，說實話，我應該改掉。」")
                remove_answer("坦白說")
            else
                break
            end
        end
        end_conversation()
    end
end
