#include "global.h"
#include "structs/MapMenu.h"
#include "game/card.h"
#include "game/gfx.h"

extern const u16 card_total_number;
extern const u16 ui_card_info_frame_small_pal_normal[][16];
extern const u16 card_thumb_palettes[][32];
extern const u16 card_thumb_bitmaps[][512];

/* loads a card's small picture with its frame's palette as OBJ `slot`, three palettes each */
void F_080D1AD4(u16 card, u16 slot) {
    u32 frame, race;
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
        frame = 4;
    } else if (0) {
    trap:
        frame = 5;
    } else {
        frame = (card_stats[card] & 0xC0000u) >> 18;
    }
    LoadDataInWordChuncks((u16 *)&OBJ_PLTT + (slot * 3 + 1) * 16, ui_card_info_frame_small_pal_normal[frame],
                          32);
    palette = (u16)(slot * 3 + 2);
    LoadDataInWordChuncks((u16 *)&OBJ_PLTT + palette * 16, card_thumb_palettes[card], 64);
    dst = (u16 *)((u8 *)&OBJ_VRAM + 0x2000 + slot * 0x1000);
    src = card_thumb_bitmaps[card];
    for (y = 0; y < 4; y++) {
        for (x = 0; x < 128; x++) *dst++ = *src++ + ((palette << 12) + (palette << 4));
        dst += 0x180;
    }
}
