#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

/* LoadPackListSprites loads them */
enum
{
    TILE_COMPLETE = 632,
    TILE_DIGITS = 652,
    TILE_PERCENT = 662,
    TILE_NEW = 699,
};

/* how much of the pack's cards the player has, and "new" beside those not yet in the trunk */
void DrawPackListInfo(void) {
    struct CardListHalf *list = CardListData.lists;
    s32 group = CardListData.lists[0].group;
    s32 top = CardListScreen.scroll[CardListData.active_list].top;
    s32 shown = 5;
    s32 i;

    if (PackOpening.pack < PACK_DOROTHYS_GIFT) {
        u16 percent = PackOpening.percent_collected[PackOpening.pack];

        if (percent > 99) {
            AddOamEntry(POSITION(16, 96), OBJ_32x16, OBJ_TILE(TILE_COMPLETE, 2, 3));
            AddOamEntry(POSITION(48, 96), OBJ_8x16, OBJ_TILE(TILE_COMPLETE + 4, 2, 3));
            percent = 100;
        }
        for (i = 0; i < 3; i++) {
            u16 digit = percent % 10;

            AddOamEntry(POSITION(220 - i * 7, 4), OBJ_8x8, OBJ_TILE(digit + TILE_DIGITS, 2, 7));
            percent /= 10;
            if (percent == 0) break;
        }
        AddOamEntry(POSITION(229, 4), OBJ_16x8, OBJ_TILE(TILE_PERCENT, 2, 7));
    }
    if ((SysState.vblank_count / 16 & 1) == 0) {
        if (CardListScreen.scroll[0].drawing_names) shown = CardListScreen.scroll[0].names_drawn;
        if (top + shown > CardListData.lists[0].group_counts[CardListData.lists[0].group])
            shown = (u16)(CardListData.lists[0].group_counts[CardListData.lists[0].group] - top);
        for (i = 0; i < shown; i++) {
            u16 place = list->groups[group][top + i];

            if (place < list->count) {
                struct CardListEntry *entry = &list->entries[place];

                if (LOW_BYTE(SaveData.cards[entry->card - 1].count) == 0)
                    AddOamEntry(POSITION(64, i * 16 + 32), OBJ_16x8, OBJ_TILE(TILE_NEW, 2, 3));
            }
        }
    }
}
