#include "global.h"
#include "game/card.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"
#include "structs/CardStats.h"

extern const u8 icon_deck_marks_effect_pal[][32];
extern const u8 icon_deck_marks_effect[][128];
s32 IsEffectMonster(u16 card);
s32 GetToonClass(u16 card);
s32 IsUnionMonster(u16 card);
s32 IsSpiritMonster(u16 card);

/* draws the mark of a monster's kind (effect, Toon, Union, Spirit) in a row of the list; 0 for a card without one */
s32 DrawMonsterKindMark(u16 column, u16 card) {
    s32 mark = -1;
    u32 stats = card_stats[card];
    s32 i;

    if (CARD_STATS_IS_MONSTER(stats)) {
        switch ((s32)CARD_STATS_CATEGORY(stats)) {
            case CATEGORY_FUSION:
            case CATEGORY_RITUAL:
                if (IsEffectMonster(card)) mark = 0;
                break;
            case CATEGORY_EFFECT:
                if (GetToonClass(card)) mark = 1;
                else if (IsUnionMonster(card)) mark = 2;
                else if (IsSpiritMonster(card)) mark = 3;
                break;
        }
        if (mark >= 0) {
            LoadDataInWordChuncks((u8 *)&PLTT + 0x100, icon_deck_marks_effect_pal[mark], 32);
            LoadDataInWordChuncks((u8 *)&VRAM + 0x92C0, icon_deck_marks_effect[mark], 128);
            for (i = 0; i < 2; i++) {
                CardListScreen.bg_maps[1][0][column + i] = (i + 150) | 0x8000;
                CardListScreen.bg_maps[1][0][column + 32 + i] = (i + 152) | 0x8000;
            }
            return 1;
        }
    }
    return 0;
}
