.altmacro
# 1. This macro receives an already-evaluated number token
.macro _emit_pristine_string evaluated_num
    .asciz "dummy\evaluated_num"
    .balign 2
.endm
.noaltmacro

.macro dummy x y
    .set _current, \x
    .rept \x - \y + 1
        # Enable altmacro ONLY to pass the evaluated value
        .altmacro
        _emit_pristine_string %_current
        .noaltmacro
        
        .set _current, _current - 1
    .endr
.endm
japanese_duelists:
    .sjis "試験官"
    .sjis "ファラオ"
    .balign 4
    .sjis "セイコ"
    .sjis "トメ"
    .balign 4
    .sjis "鮫島校長"
    .space 2
    dummy 30 26
    .sjis "タイタン" @Titan
    .space 2
    .sjis "取り巻きB" @Entourage B
    .space 2
    .sjis "取り巻きA" @Entourage A
    .space 2
    .sjis "サイコ高寺" @Psycho Takadera (Dub: Jinzo Torrey)
    .sjis "国崎　康介" @Kousuke Kunisaki (Dub: Gerard)
    .sjis "レイ（男装）" @Rei (Male Disguise) (Dub: Blair)
    .space 2
    .sjis "レイ" @Rei (Dub: Blair)
    .space 2
    .sjis "高寺" @Takadera (Dub: Torrey)
    .space 2
    .sjis "大山　平" @Taira Taizan (Dub: Daemon)
    .space 2
    .sjis "神楽坂" @Kagurazaka (Dub: Dimitri)
    .sjis "大原　進" @Shin Ohara (Dub: Bauregard)
    .space 2
    .sjis "小原　洋司"
    .sjis "浜口　ももえ"
    .space 2
    .sjis "枕田　ジュンコ"
    .sjis "樺山先生"
    .space 2
    .sjis "鮎川　恵美"
    .sjis "大徳寺先生"
    .sjis "クロノス"
    .space 2
    .sjis "丸籐　亮"
    .space 2
    .sjis "万丈目　準"
    .sjis "天上院明日香"
    .space 2
    .sjis "三沢　大地"
    .sjis "前田　隼人"
    .sjis "丸籐　翔"
    .space 2
    .sjis "遊城　十代"
    .asciz "PC"
    .sjis "特殊召喚"
    .space 2
    .sjis "儀式召喚"
    .space 2
    .sjis "融合召喚"
    .space 2
    .sjis "直接ダメージ"
    .space 2
    .sjis "罠"
    .sjis "魔法"
    .space 2
    .sjis "戦闘"
    .space 2
    .sjis "デュエル☆テスト"
    .space 2
    .sjis "通信対戦"
    .space 2
    .sjis "ＣＰＵ対戦　　："
    .space 2
    .sjis "詰めデュエル　："
    .space 2
    .sjis "チュートリアル："
    .space 2
    .sjis "実技試験　　　："
    .space 2
    .sjis "イベントDUEL　："
    .space 2
    .asciz "EventID:"
    .space 2
    .asciz "V.S.Who:"
    .space 2
    .sjis "イベントデュエル"