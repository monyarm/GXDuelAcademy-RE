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

/* effect, Toon, Union or Spirit, in a row of the list; 0 for a card without one */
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
            LoadDataInWordChuncks(BG_PALETTE(8), icon_deck_marks_effect_pal[mark], 32);
            LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x96), icon_deck_marks_effect[mark], 128);
            for (i = 0; i < 2; i++) {
                CardListScreen.bg_maps[1][0][column + i] = MAP_TILE(i + 150, 8);
                CardListScreen.bg_maps[1][0][column + 32 + i] = MAP_TILE(i + 152, 8);
            }
            return 1;
        }
    }
    return 0;
}
