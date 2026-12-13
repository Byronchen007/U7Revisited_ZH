--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=72, Lydia)
function npc_lydia_0072(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(72)
        start_conversation()
        add_dialogue("「所以！你發現我了！」")
        add_dialogue("「是的，我下毒害你，但我不會說是誰指示我這麼做的！」")
        add_dialogue("「沒有解藥，所以你可以期待一個漫長而痛苦的死亡！」")
        add_answer({"叛徒", "職業", "藝術家", "傳統", "母親", "月影城", "術士", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "叛徒" then
                add_dialogue("「儘管 Luther 令人討厭，但也許他說得有道理。 Krayg 確實會在樹林裡走很長的路，非常奇怪…」")
                add_dialogue("「然而如果他告訴過你有一個哥布林的集會地點，那麼你應該去檢查那個地方。那裡可能會有能將叛徒定罪的證據，不管他是誰。」")
                add_dialogue("「但我們不能僅憑奇怪的習慣就給一個人定罪！我們必須有證據…」")
                remove_answer("叛徒")
            elseif answer == "職業" then
                add_dialogue("「看看四周！你看到那些針、墨水瓶和素描了嗎！」")
                add_dialogue("「靠近一點看。你看到裝飾在我身上的圖案和彩色的漩渦了嗎？每一個都有它的意義…」")
                add_dialogue("「我是創作刺青的藝術家。」")
                add_dialogue("「你是這座城市的新面孔，不然你早就聽過我了。我的藝術是使用針和墨水來創造和諧的圖案。」")
                remove_answer("職業")
            elseif answer == "藝術家" then
                add_dialogue("「我從我父親那裡學到了這門手藝。算上我自己，我們家已經有十二代刺青師了。」")
                add_dialogue("「身為刺青師，我有特權為任何完成騎士考驗的戰士刺上第一個刺青。」")
                add_dialogue("「 Marsten 領主有時候會授權我給予額外的刺青，但只有當接受者透過勇氣或英勇獲得它們時。」")
                remove_answer("藝術家")
            elseif answer == "傳統" then
                add_dialogue("「藝術天分是與生俱來的——它無法被學習或模仿。既然我生來就有這種天賦，我就不能拒絕我的職責。」")
                add_dialogue("「如你所見，我在自己身上練習過很多次。身為刺青師，我可以擁有我想要的任何刺青…」")
                add_dialogue("「我全身都是刺青！我母親幫我刺了背部和一些我勾不到的地方。」")
                remove_answer("傳統")
            elseif answer == "母親" then
                add_dialogue("「她是一位勇敢的騎士！我非常想念她…」")
                add_dialogue("「其他人會告訴你我母親死於與強盜的戰鬥，但我很清楚。她早就失去了求生的意志！」")
                add_dialogue("「她的心碎了，自從那個來自月影城( Moonshade )的術士偷走她的大女兒之後！」")
                remove_answer("母親")
            elseif answer == "月影城" then
                add_dialogue("「那就是法師之城，在彼岸島( Isle of Beyond )東方。這是一個墮落、放縱、毫無紀律的地方。」")
                add_dialogue("「沒有一個戰士能在這樣的環境下感到自在。他們一點也不在乎責任和勇氣——只在乎享樂！」")
                remove_answer("月影城")
            elseif answer == "術士" then
                add_dialogue("「我不知道他的名字。那個邪惡的巫師在巨蛇之島到處旅行，尋找孩童偷去魔法學校。」")
                add_dialogue("「任何有潛力的嬰兒都會在夜深人靜時被帶走，並在原地留下一顆白石。」")
                remove_answer("術士")
            else
                break
            end
        end
        end_conversation()
    end
end
