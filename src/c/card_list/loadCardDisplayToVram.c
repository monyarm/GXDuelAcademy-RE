#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_frame.h"
#include "game/list_card_picture.h"

extern const u16 card_thumb_palettes[][32], card_thumb_bitmaps[][512];

/* the small picture of a card */
void LoadCardDisplayToVram(u16 card) {
    u8 unused[0x400];
    u32 frame;

    CardListScreen.card = card;
    if (card > card_total_number || card == 0) return;
    switch (CARD_STATS_RACE(card_stats[card])) {
        EACH_TYPE_FRAME(SET_FRAME_OF_TYPE)
        default:
            frame = CARD_STATS_CATEGORY(card_stats[card]);
            break;
    }
    LOAD_LIST_CARD_PICTURE(frame, , card_thumb_bitmaps, card_thumb_palettes, card)
}
