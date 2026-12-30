#include "global.h"
#include "game/card_list_tiles.h"
#include "game/deck_edit_boxes.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

/* `choosing`: the keys move between the columns, the box moves in and out */
void DrawChosenColumnBox(u16 choosing) {
    u32 column = CardListData.lists[CardListData.active_list].group;
    s32 frame = COLUMN_BOX_STILL;
    u32 priority = 2;
    u16 x = deck_edit_card_columns[column] - 2;
    const struct ObjFrame *box;
    s32 i;

    if (CardListScreen.deck_list_shown) return;
    if (choosing) {
        frame = (u16)(SysState.vblank_count / 6) % 3u;
        priority = 1;
    }
    if (column == CARD_GROUP_ALL) {
        box = &deck_edit_boxes[COLUMN_BOX_FIRST + frame];
        x -= 4;
    } else box = &deck_edit_boxes[frame];
    for (i = 0; i < box->count; i++) {
        const struct ObjPiece *piece = &box->pieces[i];

        AddOamEntry(POSITION(x + piece->x, piece->y + 14), piece->shape,
                    (u16)(priority << 10 | OBJ_TILE(0, 0, 1)) |
                        (LIST_TILE_BOX_CURSOR + frame * 3 + piece->tile));
    }
}
