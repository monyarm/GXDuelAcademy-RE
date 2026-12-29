#include "global.h"
#include "card_frames.h"
#include "game/card.h"
#include "game/gfx.h"

extern const u16 card_total_number;
extern const u16 card_thumb_palettes[][32];
extern const u16 card_thumb_bitmaps[][512];

/* loads a card's small picture with its frame's palette as OBJ `slot`, three palettes each */
void LoadSmallCardObj(u16 card, u16 slot) {
    u32 race;
    enum CardFrame frame;
    u32 palette;
    const u16 *src;
    u16 *dst;
    s32 y;
    u32 x;

    if (card > card_total_number) return;
    if (card == 0) return;
    race = CARD_STATS_RACE(card_stats[card]);
    if (race == TYPE_TRAP) goto trap;
    if (race == TYPE_SPELL) {
        frame = CARD_FRAME_SPELL;
    } else if (0) {
    trap:
        frame = CARD_FRAME_TRAP;
    } else {
        frame = CARD_STATS_CATEGORY(card_stats[card]);
    }
    LoadDataInWordChuncks(OBJ_PALETTE(slot * 3 + 1), SMALL_FRAME_PALETTES[frame], 32);
    palette = (u16)(slot * 3 + 2);
    LoadDataInWordChuncks(OBJ_PALETTE(palette), card_thumb_palettes[card], 64);
    dst = (u16 *)OBJ_TILE_ADDRESS(0x100 + slot * 128);
    src = card_thumb_bitmaps[card];
    for (y = 0; y < 4; y++) {
        for (x = 0; x < 128; x++) *dst++ = *src++ + ((palette << 12) + palette * 16);
        dst += 0x180;
    }
}
