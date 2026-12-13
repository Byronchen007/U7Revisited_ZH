--- Best guess: Manages Cubolt's dialogue, a farmer in Moonglow concerned about his brother Tolemac's involvement with The Fellowship, discussing Morz's stutter and local residents, with a flag-based reaction to the player's Fellowship membership.
function npc_cubolt_0155(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(155)
        end
        return
    end

    start_conversation()
    switch_talk_to(155)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    var_0002 = false
    add_answer({"告辭", "職業", "姓名"})
    var_0003 = is_player_wearing_fellowship_medallion()
    if var_0003 then
        add_dialogue("\"" .. var_0001 .. "？連你也加入了那個邪惡組織？這怎麼可能？難道你看不出他們的教條根本與美德本身背道而馳嗎？難道你不覺得自己更像隻任人擺布的綿羊，而非堂堂大丈夫嗎？我真是遺憾透頂，若連不列顛尼亞最偉大的英雄之一都與這等污穢之徒同流合污，那我們偉大的家園就真的毫無希望了！」他厭惡地轉過身去。")
        return
    end
    if not get_flag(511) then
        add_dialogue("你看見一個滿臉愁容的男子。")
        set_flag(511, true)
    else
        add_dialogue("Cubolt 抬起頭來。「有什麼事嗎， " .. var_0001 .. "?\"")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我是來自 Moonglow 的 Cubolt。」")
            add_answer("Moonglow")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是個農夫， " .. var_0001 .. "。我在我弟弟 Tolemac 還有我們家世交好友 Morz 的幫忙下經營這座農場。」")
            add_answer({"Morz", "Tolemac"})
        elseif answer == "Moonglow" then
            add_dialogue("「這座城市如今佔據了整座島嶼，連 Lycaeum 也包含在內。不過多數居民依然住在南邊。我們就在 Britain 本島的正東方。」")
            add_answer("居民")
            remove_answer("Moonglow")
        elseif answer == "Morz" then
            add_dialogue("「我和弟弟幾乎這輩子都跟 Morz 相識。只要他不是太在意自己口吃的毛病，他其實非常友善。可惜的是，他太常聽信 Tolemac 的話了。」")
            add_answer("口吃")
            remove_answer("Morz")
        elseif answer == "口吃" then
            add_dialogue("Cubolt 低頭望著地面，傷心地搖搖頭。「他五歲那年就開始這樣了。當時他和我弟弟在他父母趕的馬車後斗摔角玩鬧。車子撞到坑洞，他摔了出去——一頭栽在地上。打從那時起，他就落下了口吃的毛病。」他抬起頭望向你。「奇怪的是，他和 Tolemac 都不記得那場意外了。或者至少，Tolemac 不記得。我也沒辦法勸動 Morz 提起那件事。」")
            remove_answer("口吃")
        elseif answer == "居民" then
            add_dialogue("「要打聽 Moonglow 居民的事，找 Lycaeum 的書記官 Zelda 問最合適不過了。或者去問酒保也行，雖然我不知道他的名字。我知道天文台長和 Lycaeum 院長是雙胞胎，但我兩個都沒見過。我唯一敢肯定的是，你絕不會想去跟友誼會的 Rankin 或 Balayna 打交道。他們簡直是這座昔日宜人城市的一大禍害。」")
            if not var_0002 then
                add_answer("友誼會")
            end
            remove_answer("居民")
        elseif answer == "Tolemac" then
            add_dialogue("「他是我弟弟，這還用多說嗎？不過我有點擔心他。雖然我早就習慣他叛逆的行徑，但最近他竟然加入了友誼會。這讓我很害怕。那夥人讓我感到不寒而慄。我試過讓他清醒點，但他光顧著拿讓我操心當樂子，根本聽不進去。而且他還想拉 Morz 入會。真希望我能勸他回心轉意。」")
            if not var_0002 then
                add_answer("友誼會")
            end
            add_answer("回心轉意")
            remove_answer("Tolemac")
        elseif answer == "友誼會" then
            add_dialogue("他朝地上吐了口唾沫。「友誼會根本是不列顛尼亞的毒瘤。他們有一套怪異的理念，教人忘掉自己究竟是誰、盲目追隨他們。那套做法根本毫無人性，我看與八大美德格格不入。不僅如此，他們在 Moonglow 的頭目還說服了 Tolemac 加入。」")
            var_0002 = true
            remove_answer("友誼會")
        elseif answer == "回心轉意" then
            add_dialogue("「可惜 Tolemac 不肯聽我的勸。不過，」他露出一絲抱持希望的微笑，「他說不定會聽你的話， " .. var_0001 .. "。也許你能勸他回頭。那我可就感激不盡了！順便，」他補充道，「你或許也能勸勸 Morz 別加入。」")
            set_flag(470, true)
            set_flag(471, true)
            remove_answer("回心轉意")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「保重了， " .. var_0001 .. ".\"")
end