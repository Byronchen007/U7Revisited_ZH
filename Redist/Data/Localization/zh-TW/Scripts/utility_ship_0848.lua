--- Best guess: Depicts a Fellowship ceremony led by Batlin, explaining the Triad of Inner Strength and featuring NPC testimonials and party reactions.
function utility_ship_0848()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    switch_talk_to(26) --- Guess: Switches to Batlin
    var_0000 = get_player_name_context() --- Guess: Gets player name context
    var_0001 = get_lord_or_lady() --- Guess: Gets lord/lady title
    add_dialogue("「當 Batlin 站在齊聚一堂的友誼會成員面前時，儀式正式展開。大廳裡響起雷鳴般的歡呼聲，眾人以敬畏與純然崇拜交織的目光望著他。Batlin 站著沉浸在熱烈的歡迎之中片刻，臉上掛著勝利的微笑。他微微舉手示意，人群隨即安靜下來。」")
    add_dialogue("「今晚很高興能在這裡見到諸位！」Batlin 說道。「你們著實讓我為自己身為友誼會的一份子而深感自豪。」現場再度爆出一陣掌聲。")
    add_dialogue("「心懷喜悅吧，因為你們正與友誼會同行！不列顛尼亞的人民活在虛幻思緒與情緒的狂熱之中。然而今夜我眼前所見的諸位，皆是世間真善美的追尋者！你們正走在通往真正覺悟的道路上。但要如何尋得方向呢？問問任何一位友誼會成員，他們都會告訴你！通往完全覺醒的道路並不難尋，只需將內在力量三原則實踐於生命之中。")
    add_dialogue("「內在力量三原則是一組能引領心靈達到完美樂觀認知境界的三項準則。第一項準則是『團結奮進』。當世上所有人都想達成某件事時，那件事便能水到渠成。因此，只要世人朝著共同的目標努力，便沒有任何事是不可能的。試想看看！一個任何夢想皆可實現、任何善舉皆能達成的世界。然而正如你們從我們這悲哀的社會中所清楚見到的，當世人四分五裂之時，能做成任何事都堪稱奇蹟！")
    add_dialogue("「第二項準則是『信任同胞』。你必須放下恐懼、偏見與猜疑。審視自己的內心吧！在質疑任何事之前，先反躬自問！在這世上，自然的平衡每分每秒都在暗中保護著你，只是你未曾察覺！倘若你把所有時間都浪費在懷疑同胞上，在這世間還能有何作為？！他有像我一樣努力嗎？他真正的動機是什麼？當你虛耗精力胡思亂想時，他看見了你，也開始對你產生同樣的疑慮。世界便如此衰敗！")
    add_dialogue("「第三項準則是『德行先於回報』。我們之中無人沒有慾望。世間諸多苦難皆源自未能實現的慾望。但且慢！你憑什麼配得你所渴望之物？多數人今生所得，皆與其所配得的相符。若你尚不配擁有你的渴望，那麼願望落空也就不足為奇了。唯有當你變得配得上之時，你才敞開了實現願望的大門。慾望是件奇妙的事，許多人渴求著自己並非真正想要的事物。他們真正渴望的，其實是配得這份榮耀的資格本身！")
    add_dialogue("「方才我已將遵循內在力量三原則所需的一切盡數告知。這些教誨十分簡明。衡量你領悟深淺的真正標準，在於你有多徹底地將其貫徹於生活之中。如今你已掌握所需的一切智慧。你不再需要魔法這門日漸式微之術的奧秘知識，也不再需要治療師那雙遲疑之手與其有限的醫術。你唯一需要的，就是不斷追尋內在最良善的自我，並與志同道合者共同生活。唯有如此，你才是真正與友誼會同行。")
    add_dialogue("「現在我想正是聆聽各位會員心聲的好時機，聽聽他們分享友誼會如何為他們的生活帶來正面的改變。」")
    var_0002 = check_dialogue_target(-41) --- Guess: Checks if Candice is present
    if var_0002 then
        second_speaker(41, 0, "「友誼會讓我明白，過去的我一直在逃避自己，我必須敞開心胸去擁抱生命的種種體驗，」Candice 說道。")
    end
    var_0003 = check_dialogue_target(-43) --- Guess: Checks if Patterson is present
    if var_0003 then
        second_speaker(43, 0, "「友誼會幫助我對人更加坦誠，」Patterson 說道。")
        add_dialogue("「感謝你的分享，Patterson。」")
    end
    var_0004 = check_dialogue_target(-45) --- Guess: Checks if Figg is present
    if var_0004 then
        second_speaker(45, 0, "「友誼會教會了我如何更稱職地履行皇家果園管理員的職責，」Figg 說道。")
    end
    var_0005 = check_dialogue_target(-53) --- Guess: Checks if Gaye is present
    if var_0005 then
        second_speaker(53, 0, "「友誼會教導我，做人最首要的是以禮待人，」Gaye 說道。")
    end
    var_0006 = check_dialogue_target(-55) --- Guess: Checks if Grayson is present
    if var_0006 then
        second_speaker(55, 0, "「加入友誼會後，我學會了如何成為一個真正的男子漢，」Grayson 說道。")
    end
    var_0007 = check_dialogue_target(-58) --- Guess: Checks if Gordon is present
    if var_0007 then
        second_speaker(58, 0, "「友誼會正將我從個人與財務破產的深淵邊緣拉回來，」Gordon 說道。")
        add_dialogue("「說得好啊，兄弟！」")
    end
    var_0008 = check_dialogue_target(-59) --- Guess: Checks if Sean is present
    if var_0008 then
        second_speaker(59, 0, "「友誼會將我從平庸的虛幻誘惑中解放了出來，」Sean 說道。")
    end
    var_0009 = check_dialogue_target(-63) --- Guess: Checks if Millie is present
    if var_0009 then
        second_speaker(63, 0, "「在友誼會中，我領悟到自己必須將生命奉獻給一個崇高的使命，」Millie 說道。")
    end
    var_000A = check_dialogue_target(-2) --- Guess: Checks if Spark is present
    if var_000A then
        second_speaker(2, 0, "「整場儀式和這裡的每個人都讓我覺得毛骨悚然！」")
    end
    var_000B = check_dialogue_target(-1) --- Guess: Checks if Iolo is present
    if var_000B then
        second_speaker(1, 0, "「看到這麼多人在生活中無所寄託，只能盲目追隨這個居心叵測的精神領袖，真是令人感到悲哀。」")
    end
    var_000C = check_dialogue_target(-3) --- Guess: Checks if Shamino is present
    if var_000C then
        second_speaker(3, 0, "「不列顛尼亞竟墮落至此，讓友誼會這般團體乘虛而入，真是可悲。」")
    end
    var_000D = check_dialogue_target(-4) --- Guess: Checks if another NPC is present
    if var_000D then
        second_speaker(4, 0, "「這場友誼會的儀式無聊到我連眼睛都快睜不開了，這才真叫人悲哀！」")
    end
    switch_talk_to(26) --- Guess: Switches back to Batlin
    add_dialogue("「看著 Batlin 與眾人的模樣，你感覺這場友誼會的儀式將會持續到深夜。現在正是悄悄溜走、不引人注意的好時機……」")
    abort() --- Guess: Aborts script
end